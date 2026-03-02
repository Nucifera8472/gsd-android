# Android Architecture (MVI-style MVVM)

## Layer Responsibilities

```
UI Layer          — Composables + ViewModels (observe state, emit events)
Domain Layer      — Use Cases / Models (optional; add when logic is complex)
Data Layer        — Repositories + Data Sources (Room, Retrofit/Ktor, DataStore)
```

**UI layer never touches data sources directly.** Always go through Repository.

## Action Pattern

UI actions flow **up** as a sealed interface; the ViewModel exposes a single `handleAction()` entry point. This avoids wide composable APIs and makes all user interactions traceable.

```kotlin
sealed interface FeedAction {
    data class ItemClicked(val id: String) : FeedAction
    data object Refresh : FeedAction
}
```

Reusable composables define their own action type; screens wrap child actions into the screen-level type:

```kotlin
sealed interface PostCardAction {
    data class Like(val id: String) : PostCardAction
    data class Share(val id: String) : PostCardAction
}

sealed interface FeedAction {
    // wraps reusable child action
    data class Card(val action: PostCardAction) : FeedAction
    data object Refresh : FeedAction
}

// in the screen composable:
PostCard(onAction = { onAction(FeedAction.Card(it)) })
```

## ViewModel Pattern

```kotlin
class FeedViewModel(
    private val repository: FeedRepository
) : ViewModel() {

    // Single source of truth — flows DOWN to UI
    private val _uiState = MutableStateFlow<FeedUiState>(FeedUiState.Loading)
    val uiState: StateFlow<FeedUiState> = _uiState.asStateFlow()

    // One-shot effects (navigation, toasts) — flow DOWN to UI
    private val _events = MutableSharedFlow<FeedEvent>()
    val events: SharedFlow<FeedEvent> = _events.asSharedFlow()

    init { loadFeed() }

    // Single entry point — actions flow UP from UI
    fun handleAction(action: FeedAction) {
        when (action) {
            is FeedAction.ItemClicked -> viewModelScope.launch {
                _events.emit(FeedEvent.NavigateToDetail(action.id))
            }
            FeedAction.Refresh -> loadFeed()
        }
    }

    private fun loadFeed() {
        viewModelScope.launch {
            repository.getFeed()
                .catch { e -> _uiState.value = FeedUiState.Error(e.message ?: "Unknown error") }
                .collect { items -> _uiState.value = FeedUiState.Success(items) }
        }
    }
}
```

## UiState Design

**Model ALL states explicitly:**
```kotlin
sealed interface FeedUiState {
    data object Loading : FeedUiState
    data class Success(val items: ImmutableList<FeedItem>) : FeedUiState  // NOT List — Compose can't infer stability
    data class Error(val message: String) : FeedUiState
}
```

**Separate events from state.** State is current condition; events are one-shot side effects:
```kotlin
sealed interface FeedEvent {
    data class NavigateToDetail(val id: String) : FeedEvent
    data class ShowSnackbar(val message: String) : FeedEvent
}
```

## Repository Pattern

```kotlin
interface FeedRepository {
    fun getFeed(): Flow<List<FeedItem>>
    suspend fun refreshFeed(): Result<Unit>
}

class FeedRepositoryImpl(
    private val api: FeedApi,
    private val dao: FeedDao
) : FeedRepository {

    override fun getFeed(): Flow<List<FeedItem>> = dao.observeAll().map { it.toDomain() }

    override suspend fun refreshFeed(): Result<Unit> = runCatching {
        val remote = api.getFeed()
        dao.insertAll(remote.toEntity())
    }
}
```

## DataStore (prefer over SharedPreferences)

**SharedPreferences is deprecated practice.** Use DataStore Preferences — coroutine-native and safe across process boundaries:

```kotlin
val Context.dataStore by preferencesDataStore(name = "settings")

val KEY = stringPreferencesKey("auth_token")

// write
suspend fun save(token: String) {
    context.dataStore.edit { it[KEY] = token }
}

// read — expose as Flow from Repository, collect in ViewModel
val tokenFlow: Flow<String?> = context.dataStore.data.map { it[KEY] }
```

Use DataStore for primitive/string key-value preferences. Use Room for structured/relational data.

## Koin DI

**Define modules** (no annotations needed on classes):
```kotlin
val dataModule = module {
    single<FeedRepository> { FeedRepositoryImpl(get(), get()) }
}

val networkModule = module {
    single {
        Retrofit.Builder()
            .baseUrl(BuildConfig.BASE_URL)
            .addConverterFactory(Json.asConverterFactory("application/json".toMediaType()))
            .build()
    }
    single { get<Retrofit>().create<FeedApi>() }
}
```

**Start Koin in Application:**
```kotlin
class App : Application() {
    override fun onCreate() {
        super.onCreate()
        startKoin {
            androidContext(this@App)
            modules(dataModule, networkModule)
        }
    }
}
```

> **Note:** Existing Hilt-based projects are fine — migration is not required. Koin is preferred for new projects for Multiplatform compatibility and simpler setup.
