# Kotlin Conventions

## Language Idioms

**Prefer `val` over `var`.** Only use `var` when mutation is truly necessary.

**Use sealed classes/interfaces for exhaustive state:**
```kotlin
sealed interface UiState<out T> {
    data object Loading : UiState<Nothing>
    data class Success<T>(val data: T) : UiState<T>
    data class Error(val message: String) : UiState<Nothing>
}
```

**Extension functions over utility classes:**
```kotlin
// Prefer:
fun String.toLocalDate(): LocalDate = LocalDate.parse(this)

// Over:
object DateUtils { fun parse(s: String): LocalDate = LocalDate.parse(s) }
```

**Use `data class` for domain models.** Always add `copy()`, `equals()`, `hashCode()` for free.

**Named parameters for readability** when calling functions with 3+ same-type args:
```kotlin
createUser(name = "Alice", email = "alice@x.com", role = Role.ADMIN)
```

## Coroutines

**Always use structured concurrency — never `GlobalScope`.**

```kotlin
// In ViewModel:
viewModelScope.launch { /* cancelled when ViewModel cleared */ }

// In tests:
runTest { /* virtual time, coroutine-aware */ }
```

**Use `Flow` for streams, `suspend fun` for one-shot operations:**
```kotlin
// Stream (ongoing):
fun getMessages(): Flow<List<Message>>

// One-shot:
suspend fun sendMessage(text: String): Result<Unit>
```

**Error handling with `Result`:**
```kotlin
suspend fun fetchUser(id: String): Result<User> = runCatching {
    api.getUser(id)
}
```

**`StateFlow` vs `SharedFlow`:**
- `StateFlow`: Current state (has initial value, replays latest). Use for UI state.
- `SharedFlow`: Events (no replay by default). Use for one-shot navigation/toast events.

## Nullability

**Never use `!!` in production code.** Use `?: return`, `?: throw`, or `let {}`.

```kotlin
// BAD:
val name = user!!.name

// GOOD:
val name = user?.name ?: return
```

## Collections

**Prefer immutable collections as return types:**
```kotlin
fun getItems(): List<Item>  // NOT MutableList<Item>
```

**Use `buildList {}`, `buildMap {}` for complex construction:**
```kotlin
val items = buildList {
    add(Item("a"))
    if (condition) add(Item("b"))
}
```
