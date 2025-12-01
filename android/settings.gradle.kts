pluginManagement {
    val flutterSdkPath = run {
        val properties = java.util.Properties()
        val propsFile = file("local.properties")
        if (propsFile.exists()) {
            propsFile.inputStream().use { properties.load(it) }
        }
        var path: String? = properties.getProperty("flutter.sdk")
        if (path == null) {
            path = System.getenv("FLUTTER_SDK")
        }
        require(path != null) { "flutter.sdk not set in local.properties or FLUTTER_SDK env" }
        path
    }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.11.1" apply false
    id("org.jetbrains.kotlin.android") version "2.2.20" apply false
}

include(":app")
