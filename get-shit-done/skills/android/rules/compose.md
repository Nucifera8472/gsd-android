# Jetpack Compose Patterns

## State Management

**Hoist state to the lowest common ancestor.** Composables should be stateless — receive state + callbacks.

```kotlin
// BAD — internal state, hard to test/preview:
@Composable
fun Counter() {
    var count by remember { mutableStateOf(0) }
    Button(onClick = { count++ }) { Text("$count") }
}

// GOOD — stateless, testable, previewable:
@Composable
fun Counter(count: Int, onIncrement: () -> Unit) {
    Button(onClick = onIncrement) { Text("$count") }
}
```

**`remember` is for UI-only state** (animation targets, scroll position, focus). Business state belongs in ViewModel.

**Collect ViewModel state with lifecycle awareness:**
```kotlin
val uiState by viewModel.uiState.collectAsStateWithLifecycle()
```

## ViewModel Integration

**Always use `koinViewModel()` in Composables** (not manual `ViewModelProvider`):
```kotlin
@Composable
fun FeedScreen(viewModel: FeedViewModel = koinViewModel()) {
    val uiState by viewModel.uiState.collectAsStateWithLifecycle()
    FeedContent(uiState = uiState, onAction = viewModel::handleAction)
}
```

**Every composable takes a single `onAction` callback** — not individual lambdas per event. This keeps APIs stable as actions are added.

```kotlin
@Composable
fun FeedContent(uiState: FeedUiState, onAction: (FeedAction) -> Unit) { ... }
```

**Never pass ViewModel into child Composables.** Pass state and the `onAction` lambda instead.

## Performance

**Use `key` in `LazyColumn` to prevent unnecessary recomposition:**
```kotlin
LazyColumn {
    items(items, key = { it.id }) { item ->
        ItemCard(item = item)
    }
}
```

**Extract item Composables to stable top-level functions** (not lambdas):
```kotlin
// BAD — lambda creates new instance on each recomposition:
LazyColumn {
    items(items) { item ->
        Card { Text(item.title) }  // Inlined
    }
}

// GOOD:
@Composable
fun ItemCard(item: Item) { Card { Text(item.title) } }

LazyColumn {
    items(items, key = { it.id }) { ItemCard(it) }
}
```

**Use `@Stable` or `@Immutable` for data classes** consumed by Compose to opt into stability:
```kotlin
@Immutable
data class FeedItem(val id: String, val title: String)
```

**Use `ImmutableList`/`ImmutableSet`** (from `kotlinx-collections-immutable`) for collection fields — Compose cannot infer stability of plain `List`:
```kotlin
@Immutable
data class FeedUiState(val items: ImmutableList<FeedItem>)  // NOT List<FeedItem>
```

Both annotations AND `ImmutableList` are needed — the annotation won't suppress instability warnings caused by a plain `List` field, and `ImmutableList` alone won't make Compose skip recomposition without the annotation.

## Navigation (Navigation 3)

**Destinations as `@Serializable` classes/objects** — no string routes:
```kotlin
@Serializable data object FeedRoute
@Serializable data class DetailRoute(val id: String)
```

**`NavDisplay` wiring** (replaces `NavHost`):
```kotlin
@Composable
fun AppNavigation() {
    val backStack = rememberSaveable { mutableStateListOf<Any>(FeedRoute) }
    NavDisplay(
        backStack = backStack,
        onBack = { backStack.removeLastOrNull() }
    ) { entry ->
        when (val key = entry.key) {
            is FeedRoute -> FeedScreen(
                onItemClick = { id -> backStack.add(DetailRoute(id)) }
            )
            is DetailRoute -> DetailScreen(id = key.id)
            else -> Unit
        }
    }
}
```

> **Note:** Navigation 3 (`androidx.navigation3`) is in alpha — check current stability. If alpha is unacceptable, use Nav 2.8+ type-safe routing (`composable<FeedRoute> { }`) as a stable interim with the same `@Serializable` destinations.

## Side Effects

**`LaunchedEffect`** — for one-shot actions tied to a key:
```kotlin
LaunchedEffect(uiState) {
    if (uiState is UiState.Error) snackbarHostState.showSnackbar(uiState.message)
}
```

**`LifecycleResumeEffect`** — for actions that should re-run every time the screen is resumed (initial entry AND return from back stack). Use this to trigger ViewModel refresh when returning from a detail screen:
```kotlin
LifecycleResumeEffect(Unit) {
    viewModel.handleAction(OverviewAction.Refresh)
    onPauseOrDispose { }
}
```

> Prefer `LifecycleResumeEffect` over `LaunchedEffect(Unit)` when the intent is "run on every resume". `LaunchedEffect(Unit)` has the same re-run behaviour in Navigation 3 (composables re-enter composition on back navigation) but its semantics are misleading and fragile.

**Never use `LaunchedEffect` for initial data fetching.** Trigger loading from ViewModel `init {}` or via `LifecycleResumeEffect` for screens that also need refresh-on-return.

## Modifiers

**Modifier order matters — layout before drawing:**
```kotlin
Modifier
    .fillMaxWidth()       // Layout first
    .padding(16.dp)       // Then spacing
    .clip(RoundedCornerShape(12.dp))  // Then drawing
    .background(MaterialTheme.colorScheme.surface)
```
