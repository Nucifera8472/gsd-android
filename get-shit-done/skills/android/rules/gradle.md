# Gradle (Android)

## Version Catalog (preferred)

Always use `gradle/libs.versions.toml` for dependency management — no hardcoded versions in `build.gradle.kts`.

```toml
# gradle/libs.versions.toml
[versions]
agp = "9.0.1"
kotlin = "2.3.10"
ksp = "2.3.5"                # no longer tied to kotlin version since KSP 2.3.0
compose-bom = "2026.02.00"
koin-bom = "4.1.1"
room = "2.8.4"
coroutines = "1.10.2"
okhttp-bom = "5.3.2"
retrofit = "3.0.0"
serialization = "1.10.0"
kotlinx-collections = "0.4.0"
datastore = "1.2.0"
coil = "3.3.0"
navigation3 = "1.1.0-alpha05"
ktor = "3.4.0"               # CMP alternative to Retrofit

[libraries]
compose-bom = { group = "androidx.compose", name = "compose-bom", version.ref = "compose-bom" }
compose-ui = { group = "androidx.compose.ui", name = "ui" }
compose-material3 = { group = "androidx.compose.material3", name = "material3" }
compose-tooling = { group = "androidx.compose.ui", name = "ui-tooling" }
compose-tooling-preview = { group = "androidx.compose.ui", name = "ui-tooling-preview" }
# LifecycleResumeEffect and collectAsStateWithLifecycle — version controlled by Compose BOM
lifecycle-runtime-compose = { group = "androidx.lifecycle", name = "lifecycle-runtime-compose" }
# Koin — use BOM so individual artifacts omit version.ref
koin-bom = { module = "io.insert-koin:koin-bom", version.ref = "koin-bom" }
koin-android = { module = "io.insert-koin:koin-android" }
koin-androidx-compose = { module = "io.insert-koin:koin-androidx-compose" }
room-runtime = { group = "androidx.room", name = "room-runtime", version.ref = "room" }
room-ktx = { group = "androidx.room", name = "room-ktx", version.ref = "room" }
room-compiler = { group = "androidx.room", name = "room-compiler", version.ref = "room" }
coroutines-android = { group = "org.jetbrains.kotlinx", name = "kotlinx-coroutines-android", version.ref = "coroutines" }
coroutines-test = { group = "org.jetbrains.kotlinx", name = "kotlinx-coroutines-test", version.ref = "coroutines" }
# OkHttp BOM — controls okhttp + logging-interceptor versions
okhttp-bom = { group = "com.squareup.okhttp3", name = "okhttp-bom", version.ref = "okhttp-bom" }
okhttp = { group = "com.squareup.okhttp3", name = "okhttp" }
okhttp-logging = { group = "com.squareup.okhttp3", name = "logging-interceptor" }
# Retrofit 3 — serialization converter is now first-party (no JakeWharton shim needed)
retrofit = { group = "com.squareup.retrofit2", name = "retrofit", version.ref = "retrofit" }
retrofit-converter-kotlinx = { group = "com.squareup.retrofit2", name = "converter-kotlinx-serialization", version.ref = "retrofit" }
serialization-json = { group = "org.jetbrains.kotlinx", name = "kotlinx-serialization-json", version.ref = "serialization" }
# Prefer DataStore over SharedPreferences — see note below
datastore-preferences = { group = "androidx.datastore", name = "datastore-preferences", version.ref = "datastore" }
# Required for Compose stability — use ImmutableList/ImmutableSet in UiState data classes
kotlinx-collections-immutable = { group = "org.jetbrains.kotlinx", name = "kotlinx-collections-immutable", version.ref = "kotlinx-collections" }
coil-compose = { group = "io.coil-kt.coil3", name = "coil-compose", version.ref = "coil" }
coil-network = { group = "io.coil-kt.coil3", name = "coil-network-okhttp", version.ref = "coil" }
# Navigation 3 (alpha) — replaces NavHost with NavDisplay + serializable destinations
navigation3-runtime = { group = "androidx.navigation3", name = "navigation3-runtime", version.ref = "navigation3" }
navigation3-ui = { group = "androidx.navigation3", name = "navigation3-ui", version.ref = "navigation3" }
# CMP HTTP alternative (swap retrofit + okhttp for these):
ktor-client-okhttp = { group = "io.ktor", name = "ktor-client-okhttp", version.ref = "ktor" }
ktor-client-content-negotiation = { group = "io.ktor", name = "ktor-client-content-negotiation", version.ref = "ktor" }
ktor-serialization-json = { group = "io.ktor", name = "ktor-serialization-kotlinx-json", version.ref = "ktor" }
junit = { group = "junit", name = "junit", version = "4.13.2" }
mockk = { group = "io.mockk", name = "mockk", version = "1.14.9" }
turbine = { group = "app.cash.turbine", name = "turbine", version = "1.2.0" }

[plugins]
android-application = { id = "com.android.application", version.ref = "agp" }
# AGP 9: kotlin-android is applied automatically — do NOT add it manually
kotlin-compose = { id = "org.jetbrains.kotlin.plugin.compose", version.ref = "kotlin" }
kotlin-serialization = { id = "org.jetbrains.kotlin.plugin.serialization", version.ref = "kotlin" }
ksp = { id = "com.google.devtools.ksp", version.ref = "ksp" }
room = { id = "androidx.room", version.ref = "room" }
```

## App build.gradle.kts Template

```kotlin
plugins {
    alias(libs.plugins.android.application)
    // No kotlin-android — AGP 9 applies org.jetbrains.kotlin.android automatically
    alias(libs.plugins.kotlin.compose)
    alias(libs.plugins.kotlin.serialization)
    alias(libs.plugins.ksp)
}

android {
    namespace = "com.example.app"
    compileSdk = 36

    defaultConfig {
        applicationId = "com.example.app"
        minSdk = 26
        targetSdk = 36
        versionCode = 1
        versionName = "1.0.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions { jvmTarget = "17" }
    buildFeatures { compose = true; buildConfig = true }
}

dependencies {
    // Compose BOM — controls all compose versions
    implementation(platform(libs.compose.bom))
    implementation(libs.compose.ui)
    implementation(libs.compose.material3)
    debugImplementation(libs.compose.tooling)
    implementation(libs.compose.tooling.preview)
    implementation(libs.lifecycle.runtime.compose)  // LifecycleResumeEffect, collectAsStateWithLifecycle

    // Koin DI (BOM — no plugin or annotation processor needed)
    implementation(platform(libs.koin.bom))
    implementation(libs.koin.android)
    implementation(libs.koin.androidx.compose)

    // Networking — Retrofit 3 + OkHttp BOM + kotlinx-serialization (converter is now first-party)
    // For CMP: replace with libs.ktor.client.okhttp + libs.ktor.client.content.negotiation + libs.ktor.serialization.json
    implementation(platform(libs.okhttp.bom))
    implementation(libs.okhttp)
    implementation(libs.okhttp.logging)
    implementation(libs.retrofit)
    implementation(libs.retrofit.converter.kotlinx)
    implementation(libs.serialization.json)

    // Navigation 3 (alpha — NavDisplay + serializable destinations)
    implementation(libs.navigation3.runtime)
    implementation(libs.navigation3.ui)

    // Image loading (Coil 3 — Multiplatform)
    implementation(libs.coil.compose)
    implementation(libs.coil.network)

    // Room (if using local DB)
    implementation(libs.room.runtime)
    implementation(libs.room.ktx)
    ksp(libs.room.compiler)

    // Coroutines
    implementation(libs.coroutines.android)

    // Immutable collections — required for Compose stability (@Immutable/@Stable + ImmutableList in UiState)
    implementation(libs.kotlinx.collections.immutable)

    // Tests
    testImplementation(libs.junit)
    testImplementation(libs.mockk)
    testImplementation(libs.turbine)
    testImplementation(libs.coroutines.test)
}
```

## Build Variants

**Use `buildConfigField` for environment-specific values:**
```kotlin
buildTypes {
    debug {
        buildConfigField("String", "BASE_URL", "\"https://api-dev.example.com\"")
    }
    release {
        buildConfigField("String", "BASE_URL", "\"https://api.example.com\"")
    }
}
```

Access in code: `BuildConfig.BASE_URL`

## Common Gradle Tasks

```bash
# Clean build artifacts
./gradlew clean

# Run unit tests with coverage report
./gradlew testDebugUnitTest jacocoTestReport

# Check for dependency updates (if version-catalog-update plugin installed)
./gradlew versionCatalogUpdate

# Run all checks (lint + tests)
./gradlew check

# Install debug APK on connected device
./gradlew installDebug
```
