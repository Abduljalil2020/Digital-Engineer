import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// بيانات مفتاح التوقيع بتتقري من android/key.properties (الملف ده مش في git).
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

// AdMob App ID:
// - release (الملف اللي بيترفع على Play): الـ App ID الحقيقي.
// - debug/profile: الـ Test App ID الرسمي من جوجل.
val admobAppIdReal = "ca-app-pub-4208050862412763~4111927794"
val admobAppIdTest = "ca-app-pub-3940256099942544~3347511713"

android {
    namespace = "eng.civil.digital"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "eng.civil.digital"
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        // versionCode/versionName بييجوا من pubspec.yaml (version: 2.1.2+7)
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["admobAppId"] = admobAppIdTest
    }

    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = keystoreProperties.getProperty("storeFile")?.let { file(it) }
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        debug {
            // نسخة التجربة بتتسطّب جنب نسخة Play من غير ما تمسحها
            applicationIdSuffix = ".debug"
        }
        release {
            manifestPlaceholders["admobAppId"] = admobAppIdReal
            // قواعد R8: بتمنع شيل WorkDatabase_Impl (سبب كراش نسخة 2.1.1+6)
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    // نسخة WorkManager حديثة (بتجيب معاها Room حديث) متوافقة مع R8.
    // google_mobile_ads بيجيب نسخة أقدم، ودي بتغطي عليها.
    implementation("androidx.work:work-runtime-ktx:2.10.0")
}
