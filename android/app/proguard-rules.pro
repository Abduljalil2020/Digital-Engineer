# ============================================================
#  قواعد R8 لنسخة الـ release
#  سبب الملف: كراش عند فتح نسخة 2.1.1+6 من Play:
#  "Failed to create an instance of androidx.work.impl.WorkDatabase"
#  R8 كان بيشيل الـ constructor بتاع WorkDatabase_Impl (كلاس Room
#  بيتعمل بالـ reflection)، وWorkManager جاي مع google_mobile_ads.
# ============================================================

# WorkManager (بيستخدمه play-services-ads)
-keep class androidx.work.** { *; }
-dontwarn androidx.work.**

# Room: أي قاعدة بيانات وكلاس _Impl بتاعها لازم يفضلوا بالـ constructor
-keep class * extends androidx.room.RoomDatabase { *; }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
-dontwarn androidx.room.paging.**
