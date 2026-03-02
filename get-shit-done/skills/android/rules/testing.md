# Android Testing

## Test Types

| Type | Location | Framework | Speed | When |
|------|----------|-----------|-------|------|
| Unit | `src/test/` | JUnit4 + MockK + Turbine | Fast (JVM) | Business logic, ViewModel, Repository |
| Screenshot | `src/test/` | Paparazzi | Fast (JVM) | Composable visual regression |
| Integration | `src/androidTest/` | Espresso / Compose UI Test | Slow (emulator) | Navigation flows, E2E |

**GSD verification = unit tests only.** No emulator required; runs in CI without device.

## ViewModel Unit Tests

```kotlin
class FeedViewModelTest {

    @get:Rule val mainDispatcherRule = MainDispatcherRule()

    private val repository = mockk<FeedRepository>()
    private lateinit var viewModel: FeedViewModel

    @Before
    fun setup() {
        every { repository.getFeed() } returns flowOf(listOf(FeedItem("1", "Test")))
        viewModel = FeedViewModel(repository)
    }

    @Test
    fun `initial state is Loading`() = runTest {
        // ViewModel init loads immediately, but we can test state transitions
        viewModel.uiState.test {
            val state = awaitItem()
            assertThat(state).isInstanceOf(FeedUiState.Success::class.java)
            cancelAndConsumeRemainingEvents()
        }
    }

    @Test
    fun `error from repository emits Error state`() = runTest {
        every { repository.getFeed() } returns flow { throw IOException("Network error") }
        val vm = FeedViewModel(repository)
        vm.uiState.test {
            skipItems(1) // Loading
            val state = awaitItem()
            assertThat(state).isInstanceOf(FeedUiState.Error::class.java)
            cancelAndConsumeRemainingEvents()
        }
    }
}
```

**MainDispatcherRule (required for ViewModel tests):**
```kotlin
class MainDispatcherRule(
    val dispatcher: TestCoroutineDispatcher = TestCoroutineDispatcher()
) : TestWatcher() {
    override fun starting(d: Description?) = Dispatchers.setMain(dispatcher)
    override fun finished(d: Description?) = Dispatchers.resetMain()
}
```

## Repository Unit Tests

```kotlin
class FeedRepositoryTest {

    private val api = mockk<FeedApi>()
    private val dao = mockk<FeedDao>(relaxed = true)
    private val repository = FeedRepositoryImpl(api, dao)

    @Test
    fun `refreshFeed caches remote data to Room`() = runTest {
        val remoteItems = listOf(FeedItemDto("1", "Title"))
        coEvery { api.getFeed() } returns remoteItems

        val result = repository.refreshFeed()

        assertThat(result.isSuccess).isTrue()
        coVerify { dao.insertAll(remoteItems.toEntity()) }
    }
}
```

## Turbine for Flow Testing

```kotlin
// Turbine makes Flow assertions readable
viewModel.uiState.test {
    assertThat(awaitItem()).isEqualTo(FeedUiState.Loading)
    assertThat(awaitItem()).isInstanceOf(FeedUiState.Success::class.java)
    expectNoEvents()
    cancelAndConsumeRemainingEvents()
}
```

## Paparazzi for Screenshot Tests

```kotlin
class FeedScreenTest {

    @get:Rule val paparazzi = Paparazzi(
        deviceConfig = DeviceConfig.PIXEL_6,
        theme = "Theme.App"
    )

    @Test
    fun `FeedScreen success state`() {
        paparazzi.snapshot {
            AppTheme {
                FeedScreen(
                    uiState = FeedUiState.Success(fakeFeedItems()),
                    onItemClick = {}
                )
            }
        }
    }
}
```

Run: `./gradlew recordPaparazziDebug` (first time) / `./gradlew verifyPaparazziDebug` (regression check)

## MockK Cheatsheet

```kotlin
// Mock setup
val repo = mockk<FeedRepository>()
every { repo.getFeed() } returns flowOf(emptyList())
coEvery { repo.refreshFeed() } returns Result.success(Unit)

// Verification
verify { repo.getFeed() }
coVerify(exactly = 1) { repo.refreshFeed() }
confirmVerified(repo)

// Relaxed mock (returns defaults, no setup needed):
val repo = mockk<FeedRepository>(relaxed = true)
```
