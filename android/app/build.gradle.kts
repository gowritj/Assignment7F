plugins {
    id("com.android.application")
    id("kotlin-android")

    // Flutter plugin (must stay)
    id("dev.flutter.flutter-gradle-plugin")

    // ✅ ADD THIS LINE (Firebase reads google-services.json)
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.module"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.module"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
