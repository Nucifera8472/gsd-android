# Research Template

Template for `.planning/phases/XX-name/{phase_num}-RESEARCH.md` - comprehensive ecosystem research before planning.

**Purpose:** Document what Claude needs to know to implement a phase well - not just "which library" but "how do experts build this."

---

## File Template

```markdown
# Phase [X]: [Name] - Research

**Researched:** [date]
**Domain:** [primary technology/problem domain]
**Confidence:** [HIGH/MEDIUM/LOW]

<user_constraints>
## User Constraints (from CONTEXT.md)

**CRITICAL:** If CONTEXT.md exists from /gsd:discuss-phase, copy locked decisions here verbatim. These MUST be honored by the planner.

### Locked Decisions
[Copy from CONTEXT.md `## Decisions` section - these are NON-NEGOTIABLE]
- [Decision 1]
- [Decision 2]

### Claude's Discretion
[Copy from CONTEXT.md - areas where researcher/planner can choose]
- [Area 1]
- [Area 2]

### Deferred Ideas (OUT OF SCOPE)
[Copy from CONTEXT.md - do NOT research or plan these]
- [Deferred 1]
- [Deferred 2]

**If no CONTEXT.md exists:** Write "No user constraints - all decisions at Claude's discretion"
</user_constraints>

<research_summary>
## Summary

[2-3 paragraph executive summary]
- What was researched
- What the standard approach is
- Key recommendations

**Primary recommendation:** [one-liner actionable guidance]
</research_summary>

<standard_stack>
## Standard Stack

The established libraries/tools for this domain:

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| [name] | [ver] | [what it does] | [why experts use it] |
| [name] | [ver] | [what it does] | [why experts use it] |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| [name] | [ver] | [what it does] | [use case] |
| [name] | [ver] | [what it does] | [use case] |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| [standard] | [alternative] | [when alternative makes sense] |

**Installation:**
```bash
# Gradle (Android/Kotlin) — add to build.gradle.kts:
implementation("[group]:[artifact]:[version]")
testImplementation("[group]:[test-artifact]:[version]")

# npm / yarn (web):
# npm install [packages]
```
</standard_stack>

<architecture_patterns>
## Architecture Patterns

### Recommended Project Structure
```
src/
├── [folder]/        # [purpose]
├── [folder]/        # [purpose]
└── [folder]/        # [purpose]
```

### Pattern 1: [Pattern Name]
**What:** [description]
**When to use:** [conditions]
**Example:**
```kotlin
// [code example from Context7/official docs]
```

### Pattern 2: [Pattern Name]
**What:** [description]
**When to use:** [conditions]
**Example:**
```kotlin
// [code example]
```

### Anti-Patterns to Avoid
- **[Anti-pattern]:** [why it's bad, what to do instead]
- **[Anti-pattern]:** [why it's bad, what to do instead]
</architecture_patterns>

<dont_hand_roll>
## Don't Hand-Roll

Problems that look simple but have existing solutions:

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| [problem] | [what you'd build] | [library] | [edge cases, complexity] |
| [problem] | [what you'd build] | [library] | [edge cases, complexity] |
| [problem] | [what you'd build] | [library] | [edge cases, complexity] |

**Key insight:** [why custom solutions are worse in this domain]
</dont_hand_roll>

<common_pitfalls>
## Common Pitfalls

### Pitfall 1: [Name]
**What goes wrong:** [description]
**Why it happens:** [root cause]
**How to avoid:** [prevention strategy]
**Warning signs:** [how to detect early]

### Pitfall 2: [Name]
**What goes wrong:** [description]
**Why it happens:** [root cause]
**How to avoid:** [prevention strategy]
**Warning signs:** [how to detect early]

### Pitfall 3: [Name]
**What goes wrong:** [description]
**Why it happens:** [root cause]
**How to avoid:** [prevention strategy]
**Warning signs:** [how to detect early]
</common_pitfalls>

<code_examples>
## Code Examples

Verified patterns from official sources:

### [Common Operation 1]
```kotlin
// Source: [Context7/official docs URL]
[code]
```

### [Common Operation 2]
```kotlin
// Source: [Context7/official docs URL]
[code]
```

### [Common Operation 3]
```kotlin
// Source: [Context7/official docs URL]
[code]
```
</code_examples>

<sota_updates>
## State of the Art (2024-2025)

What's changed recently:

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| [old] | [new] | [date/version] | [what it means for implementation] |

**New tools/patterns to consider:**
- [Tool/Pattern]: [what it enables, when to use]
- [Tool/Pattern]: [what it enables, when to use]

**Deprecated/outdated:**
- [Thing]: [why it's outdated, what replaced it]
</sota_updates>

<open_questions>
## Open Questions

Things that couldn't be fully resolved:

1. **[Question]**
   - What we know: [partial info]
   - What's unclear: [the gap]
   - Recommendation: [how to handle during planning/execution]

2. **[Question]**
   - What we know: [partial info]
   - What's unclear: [the gap]
   - Recommendation: [how to handle]
</open_questions>

<sources>
## Sources

### Primary (HIGH confidence)
- [Context7 library ID] - [topics fetched]
- [Official docs URL] - [what was checked]

### Secondary (MEDIUM confidence)
- [WebSearch verified with official source] - [finding + verification]

### Tertiary (LOW confidence - needs validation)
- [WebSearch only] - [finding, marked for validation during implementation]
</sources>

<metadata>
## Metadata

**Research scope:**
- Core technology: [what]
- Ecosystem: [libraries explored]
- Patterns: [patterns researched]
- Pitfalls: [areas checked]

**Confidence breakdown:**
- Standard stack: [HIGH/MEDIUM/LOW] - [reason]
- Architecture: [HIGH/MEDIUM/LOW] - [reason]
- Pitfalls: [HIGH/MEDIUM/LOW] - [reason]
- Code examples: [HIGH/MEDIUM/LOW] - [reason]

**Research date:** [date]
**Valid until:** [estimate - 30 days for stable tech, 7 days for fast-moving]
</metadata>

---

*Phase: XX-name*
*Research completed: [date]*
*Ready for planning: [yes/no]*
```

---

## Good Example

```markdown
# Phase 2: Feed Screen - Research

**Researched:** 2025-03-01
**Domain:** Android Jetpack Compose + ViewModel + Kotlin Coroutines
**Confidence:** HIGH

<research_summary>
## Summary

Researched the Android Jetpack Compose ecosystem for building a paginated feed screen. The standard approach uses ViewModel for state hoisting, StateFlow/UiState for unidirectional data flow, and Paging 3 for paginated list loading.

Key finding: Don't hand-roll pagination or image loading. Paging 3 (via `androidx.paging:paging-compose`) handles load states, retry, and append natively. Coil handles async image loading with caching and Compose integration.

**Primary recommendation:** ViewModel + StateFlow UiState + LazyColumn + Paging3 + Coil. Hoist all state to ViewModel; Composables are pure rendering functions.
</research_summary>

<standard_stack>
## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| androidx.lifecycle:lifecycle-viewmodel-compose | 2.8.x | ViewModel in Compose | Official Jetpack, survives recomposition |
| androidx.paging:paging-compose | 3.3.x | Paginated lists | Official Jetpack, handles all load states |
| io.coil-kt:coil-compose | 2.7.x | Async image loading | Compose-first, Coroutine-native |
| androidx.compose.material3:material3 | 1.3.x | UI components | Material You, official Google |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| com.squareup.retrofit2:retrofit | 2.11.x | HTTP client | Default Android; declarative API interfaces |
| org.jetbrains.kotlinx:kotlinx-serialization-json | 1.7.x | JSON parsing | Official Kotlin, Multiplatform |
| io.insert-koin:koin-android + koin-androidx-compose | 4.x | DI | Multiplatform-ready, no annotation processor |
| androidx.datastore:datastore-preferences | 1.2.x | Key-value persistence | Coroutine-native replacement for SharedPreferences |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| Paging 3 | Manual list + offset | Manual is simpler for ≤50 items, Paging3 for infinite scroll |
| Coil | Glide | Glide has View system bias; Coil is Coroutine-native |
| StateFlow | LiveData | LiveData is lifecycle-aware but StateFlow works better with Compose |
| Koin | Hilt | Hilt has compile-time DI verification; Koin is runtime but works on CMP |
| Retrofit | Ktor | Ktor is Multiplatform, coroutine-native — prefer when CMP migration is planned |

**Installation:**
```kotlin
// build.gradle.kts (app module)
implementation("androidx.lifecycle:lifecycle-viewmodel-compose:2.9.x")
implementation("androidx.paging:paging-compose:3.3.x")
implementation("io.coil-kt.coil3:coil-compose:3.x")           // Coil 3: Multiplatform
implementation("androidx.compose.material3:material3:1.3.x")
implementation("org.jetbrains.kotlinx:kotlinx-serialization-json:1.7.x")
implementation("com.squareup.retrofit2:retrofit:2.11.x")
implementation("com.jakewharton.retrofit:retrofit2-kotlinx-serialization-converter:1.0.0")
implementation("io.insert-koin:koin-android:4.x")
// CMP alternative: replace Retrofit with io.ktor:ktor-client-okhttp:3.x (swap engine per platform)
implementation("io.insert-koin:koin-androidx-compose:4.x")
testImplementation("junit:junit:4.13.2")
testImplementation("io.mockk:mockk:1.13.x")
```
</standard_stack>

<architecture_patterns>
## Architecture Patterns

### Recommended Project Structure
```
feature/feed/
├── data/
│   ├── FeedRepository.kt         # Data source abstraction
│   └── FeedPagingSource.kt       # Paging 3 source
├── domain/
│   └── FeedItem.kt               # Domain model
├── ui/
│   ├── FeedScreen.kt             # Composable entry point
│   ├── FeedViewModel.kt          # State + business logic
│   ├── FeedUiState.kt            # Sealed UiState
│   └── components/
│       └── FeedItemCard.kt       # Item composable
└── FeedModule.kt                 # Hilt module
```

### Pattern 1: UiState as Sealed Class
**What:** Model all screen states explicitly; ViewModel exposes StateFlow
**When to use:** Any screen with loading/error/success states
**Example:**
```kotlin
// Source: Context7(/google/architecture-components)
sealed interface FeedUiState {
    data object Loading : FeedUiState
    data class Success(val items: LazyPagingItems<FeedItem>) : FeedUiState
    data class Error(val message: String) : FeedUiState
}

class FeedViewModel @Inject constructor(
    private val repository: FeedRepository
) : ViewModel() {
    val uiState: StateFlow<FeedUiState> = repository
        .getFeedPager()
        .flow
        .cachedIn(viewModelScope)
        .map { FeedUiState.Success(it) }
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5_000), FeedUiState.Loading)
}
```

### Pattern 2: Stateless Composables
**What:** Composables receive state and callbacks; no internal state
**When to use:** All production Composables (enables preview + testing)
**Example:**
```kotlin
// Source: Context7(/google/compose-samples)
@Composable
fun FeedScreen(
    uiState: FeedUiState,
    onItemClick: (FeedItem) -> Unit,
    modifier: Modifier = Modifier
) {
    when (uiState) {
        is FeedUiState.Loading -> CircularProgressIndicator()
        is FeedUiState.Error -> ErrorView(message = uiState.message)
        is FeedUiState.Success -> FeedList(items = uiState.items, onItemClick = onItemClick)
    }
}
```

### Anti-Patterns to Avoid
- **ViewModel in Composable:** Never pass ViewModel into child Composables — pass state + lambdas
- **`remember` for business state:** `remember` is UI-only (scroll position, animation). Business state belongs in ViewModel
- **LaunchedEffect for data fetching:** Fetch in ViewModel init/events, not Composable lifecycle
</architecture_patterns>

<dont_hand_roll>
## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Pagination | Manual offset+limit | Paging 3 | Load states, retry, append, prepend all handled |
| Image loading | Manual Bitmap/Coroutine | Coil 3 | Disk cache, memory cache, placeholder, error states; Multiplatform |
| DI | Manual factories | Koin 4 | Less boilerplate, Multiplatform-ready, ViewModel integration |
| Navigation | Manual backstack | Navigation 3 | Complete API overhaul of Nav 2, typed routes, CMP-compatible (alpha — check stability) |
| HTTP client | Manual OkHttp wiring | Retrofit | Declarative API interfaces, kotlinx-serialization adapter; use Ktor for CMP |
| Key-value persistence | SharedPreferences | DataStore Preferences | SharedPreferences blocks main thread, not coroutine-safe; DataStore is Flow-based and handles migrations |

**Key insight:** The Kotlin/Android ecosystem has solved these problems at scale. Custom pagination logic breaks on config change + process death; Paging 3 doesn't.
</dont_hand_roll>

<common_pitfalls>
## Common Pitfalls

### Pitfall 1: State Loss on Config Change
**What goes wrong:** User rotates device, list scrolls to top, data reloads
**Why it happens:** ViewModel created per Activity instance (before Compose era)
**How to avoid:** Always use `viewModel()` / `hiltViewModel()` in Composable — never create ViewModel manually
**Warning signs:** `remember { MyViewModel() }` anywhere in codebase

### Pitfall 2: Recomposition Storms
**What goes wrong:** Entire list recomposes on single item update
**Why it happens:** Unstable lambda references or missing `key` in LazyColumn
**How to avoid:** Use `key` param in `items()`, extract item Composables to stable functions, use `@Stable` for data classes
**Warning signs:** CPU spikes during scroll in Layout Inspector

### Pitfall 3: `collectAsState` on Cold Flow
**What goes wrong:** Flow restarts on each recomposition, duplicate API calls
**Why it happens:** `collectAsState` restarts cold flows per composition
**How to avoid:** Use `stateIn(WhileSubscribed(5000))` in ViewModel to share hot state
**Warning signs:** Multiple identical API calls in network logs

### Pitfall 4: `List` / `Set` in State Data Classes
**What goes wrong:** Recomposition storms — Compose recomposes subtrees even when list content hasn't changed
**Why it happens:** Kotlin `List` is inferred as unstable by the Compose compiler; stability is not inherited from type parameters
**How to avoid:** Use `ImmutableList`/`ImmutableSet` from `org.jetbrains.kotlinx:kotlinx-collections-immutable`; annotate state data classes with `@Immutable` (all fields truly immutable) or `@Stable` (mutable but changes are Compose-notified); these annotations work alongside `ImmutableList` — both are needed since the compiler won't auto-detect stability through the collection wrapper; alternatively configure Compose compiler stability via `composeCompiler { stabilityConfigurationFile }` to whitelist known-stable types
**Warning signs:** Layout Inspector shows unexpected recompositions; data class with `List` field and no `@Immutable`/`@Stable`; `mutableListOf()` used directly in UiState
</common_pitfalls>

<code_examples>
## Code Examples

### ViewModel with Paging 3
```kotlin
// Source: Context7(/google/architecture-components)
@HiltViewModel
class FeedViewModel @Inject constructor(
    private val repository: FeedRepository
) : ViewModel() {

    val feedItems = repository.getFeedPager()
        .flow
        .cachedIn(viewModelScope)
}
```

### Collect Paging Flow in Composable
```kotlin
// Source: Context7(/google/architecture-components)
@Composable
fun FeedScreen(viewModel: FeedViewModel = hiltViewModel()) {
    val items = viewModel.feedItems.collectAsLazyPagingItems()

    LazyColumn {
        items(count = items.itemCount, key = { items[it]?.id ?: it }) { index ->
            items[index]?.let { item ->
                FeedItemCard(item = item)
            }
        }
        item {
            when (items.loadState.append) {
                is LoadState.Loading -> CircularProgressIndicator()
                is LoadState.Error -> RetryButton(onClick = { items.retry() })
                else -> Unit
            }
        }
    }
}
```
</code_examples>

<sota_updates>
## State of the Art (2024-2025)

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| LiveData | StateFlow + collectAsStateWithLifecycle | 2023 | Coroutine-native, no Observer boilerplate |
| XML layouts | Jetpack Compose | 2021-present | Declarative, less code, better previews |
| Glide / Coil 2 | Coil 3 | 2024 | Multiplatform, new artifact ID (`io.coil-kt.coil3`) |
| Dagger 2 / Hilt | Koin 4 | 2024 | Multiplatform-ready, no KAPT/KSP annotation processor |
| Navigation Compose 2 | Navigation 3 | 2025 | Complete API overhaul, typed routes, CMP-compatible (check alpha status) |
| Retrofit + Moshi | Ktor + kotlinx-serialization | 2023+ | Fully Multiplatform, coroutine-native, official Kotlin |

**New tools/patterns to consider:**
- **Baseline Profiles:** Compile critical paths at install time — 30-40% faster cold start
- **`@Stable` / `@Immutable` + `ImmutableList`:** Annotate state data classes AND use `ImmutableList`/`ImmutableSet` — both required for Compose to skip recomposition correctly
- **Compose compiler stability config:** `composeCompiler { stabilityConfigurationFile }` to whitelist third-party stable types without annotation changes

**Deprecated/outdated:**
- **AsyncListDiffer / ListAdapter:** Use Paging 3 or `LazyColumn` directly
- **Fragment-based navigation for all-Compose apps:** Use Navigation 3
- **`mutableListOf()` / `List` in UiState:** Use `persistentListOf()` / `ImmutableList` instead
- **SharedPreferences:** Use DataStore Preferences — SharedPreferences blocks the main thread and has no coroutine support
</sota_updates>

<sources>
## Sources

### Primary (HIGH confidence)
- /google/architecture-components - UiState patterns, ViewModel, Paging 3
- /coil-kt/coil - Coil 3 Compose + Multiplatform integration
- /google/compose-samples - stateless Composable patterns
- /InsertKoinIO/koin - Koin 4 Android + Compose integration
- /ktorio/ktor - Ktor 3 client + kotlinx-serialization

### Secondary (MEDIUM confidence)
- /android/nowinandroid - verified patterns match docs
- Navigation 3 docs - alpha API; verify before pinning

### Tertiary (LOW confidence - needs validation)
- None - all findings verified
</sources>

<metadata>
## Metadata

**Research scope:**
- Core technology: Jetpack Compose + ViewModel + Paging 3
- Ecosystem: Coil 3, Koin 4, Ktor, kotlinx-serialization, Material 3, Navigation 3
- Patterns: UiState, stateless Composables, Paging, ImmutableList stability
- Pitfalls: Config change, recomposition, cold flows, List instability

**Confidence breakdown:**
- Standard stack: HIGH - verified with Context7, official Jetpack docs
- Architecture: HIGH - from Context7(/google/architecture-components) and NiA sample
- Pitfalls: HIGH - documented in official guides
- Code examples: HIGH - from Context7/official sources
- Navigation 3: MEDIUM - API still stabilizing (alpha/beta); verify current stability status

**Research date:** 2025-03-01
**Valid until:** 2025-06-01 (90 days - Jetpack stable; Navigation 3: re-verify sooner)
</metadata>

---

*Phase: 02-feed-screen*
*Research completed: 2025-03-01*
*Ready for planning: yes*
```

---

## Guidelines

**When to create:**
- Before planning phases in niche/complex domains
- When Claude's training data is likely stale or sparse
- When "how do experts do this" matters more than "which library"

**Structure:**
- Use XML tags for section markers (matches GSD templates)
- Seven core sections: summary, standard_stack, architecture_patterns, dont_hand_roll, common_pitfalls, code_examples, sources
- All sections required (drives comprehensive research)

**Content quality:**
- Standard stack: Specific versions, not just names
- Architecture: Include actual code examples from authoritative sources
- Don't hand-roll: Be explicit about what problems to NOT solve yourself
- Pitfalls: Include warning signs, not just "don't do this"
- Sources: Mark confidence levels honestly

**Integration with planning:**
- RESEARCH.md loaded as @context reference in PLAN.md
- Standard stack informs library choices
- Don't hand-roll prevents custom solutions
- Pitfalls inform verification criteria
- Code examples can be referenced in task actions

**After creation:**
- File lives in phase directory: `.planning/phases/XX-name/{phase_num}-RESEARCH.md`
- Referenced during planning workflow
- plan-phase loads it automatically when present
