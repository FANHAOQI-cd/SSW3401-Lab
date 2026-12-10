plugins {
    id("com.android.application")
}

android {
    namespace = "edu.upm.ssw3401.lab1"
    compileSdk = 37

    defaultConfig {
        applicationId = "edu.upm.ssw3401.lab1"
        minSdk = 26
        targetSdk = 37
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

kotlin {
    compilerOptions {
        jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
    }
}
