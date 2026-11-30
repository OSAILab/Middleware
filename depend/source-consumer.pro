# The target host delegates component creation to AndroidX when it is present.
-keep class androidx.core.app.CoreComponentFactory { *; }
-keep class com.osai.middleware.process.ProcessComponentFactory { *; }
-keep class com.osai.middleware.process.ProcessApplication { *; }
-keep class com.osai.middleware.process.ProcessOsaiService { public <init>(); }

# The worker uses the frozen native libraries. Preserve their JNI lookup names
# through both the AAR and the consuming application's release shrinkers.
-keep class com.osai.middleware.core.OSNN { *; }
-keep class com.osai.middleware.callback.** { *; }
-keep class com.osai.middleware.bean.** { *; }
-keep class com.osai.middlewareInterface.** { *; }
-keep class com.osai.middleware.image.** { *; }
-keep class com.osai.usb.** { *; }
-keepattributes Signature,InnerClasses,EnclosingMethod
