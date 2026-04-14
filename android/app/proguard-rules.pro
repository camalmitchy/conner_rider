# Flutter core
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keep class com.example.conner_rider.** { *; }

# Flutter Play Store deferred components (required even if not using them)
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**
