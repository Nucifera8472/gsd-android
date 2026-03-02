# Android Skill

Conventions and patterns for Android development with Kotlin and Jetpack Compose.

**Load this skill for:** Any Android / Kotlin / Compose tasks.

**Rules files:**
- `rules/kotlin.md` — Kotlin language conventions
- `rules/compose.md` — Jetpack Compose patterns
- `rules/architecture.md` — MVVM, UiState, Repository
- `rules/testing.md` — JUnit, Kotest, Robolectric, Paparazzi
- `rules/gradle.md` — Build system, version catalogs, modules

## Quick Reference

### Project Structure (single-module)
```
app/src/
├── main/kotlin/com/example/
│   ├── data/             # Repositories, data sources, DAOs
│   ├── domain/           # Models, use cases (optional)
│   ├── ui/
│   │   ├── theme/        # MaterialTheme, Color, Type
│   │   └── feature/      # One folder per feature
│   │       ├── FeatureScreen.kt
│   │       ├── FeatureViewModel.kt
│   │       └── FeatureUiState.kt
│   ├── di/               # Hilt modules
│   └── MainActivity.kt
├── test/kotlin/          # Unit tests (JVM)
└── androidTest/kotlin/   # Instrumented tests (emulator)
```

### Build Commands
| Action | Command |
|--------|---------|
| Unit tests | `./gradlew testDebugUnitTest` |
| Single test | `./gradlew testDebugUnitTest --tests="com.example.MyTest"` |
| Lint | `./gradlew lintDebug` |
| Compile check | `./gradlew compileDebugKotlin` |
| Build APK | `./gradlew assembleDebug` |

**Prefer `compileDebugKotlin` + `testDebugUnitTest` over `assembleDebug` for verification.** Full builds take minutes; compile + test takes seconds.

### Key Libraries (Version Catalog)
```toml
# gradle/libs.versions.toml
[versions]
compose-bom = "2024.12.01"
lifecycle = "2.8.7"
hilt = "2.51.1"
room = "2.6.1"
coil = "2.7.0"
coroutines = "1.9.0"

[libraries]
compose-bom = { group = "androidx.compose", name = "compose-bom", version.ref = "compose-bom" }
compose-ui = { group = "androidx.compose.ui", name = "ui" }
compose-material3 = { group = "androidx.compose.material3", name = "material3" }
lifecycle-viewmodel-compose = { group = "androidx.lifecycle", name = "lifecycle-viewmodel-compose", version.ref = "lifecycle" }
lifecycle-runtime-compose = { group = "androidx.lifecycle", name = "lifecycle-runtime-compose", version.ref = "lifecycle" }
hilt-android = { group = "com.google.dagger", name = "hilt-android", version.ref = "hilt" }
hilt-compiler = { group = "com.google.dagger", name = "hilt-android-compiler", version.ref = "hilt" }
room-runtime = { group = "androidx.room", name = "room-runtime", version.ref = "room" }
room-ktx = { group = "androidx.room", name = "room-ktx", version.ref = "room" }
room-compiler = { group = "androidx.room", name = "room-compiler", version.ref = "room" }
coil-compose = { group = "io.coil-kt", name = "coil-compose", version.ref = "coil" }
coroutines-android = { group = "org.jetbrains.kotlinx", name = "kotlinx-coroutines-android", version.ref = "coroutines" }
coroutines-test = { group = "org.jetbrains.kotlinx", name = "kotlinx-coroutines-test", version.ref = "coroutines" }
junit = { group = "junit", name = "junit", version = "4.13.2" }
mockk = { group = "io.mockk", name = "mockk", version = "1.13.12" }
turbine = { group = "app.cash.turbine", name = "turbine", version = "1.2.0" }
```
