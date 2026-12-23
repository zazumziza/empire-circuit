# Empire Circuit — Competitor Analysis & Offline Android Benchmark

**Document:** COMPETITOR_ANALYSIS.md  
**Version:** 1.0.0  
**Research date:** 23 December 2026  
**Product:** Empire Circuit  
**Status:** Research baseline; recommendations are proposals until ratified.

---

## 1. Executive summary

Empire Circuit is an Android-first, single-player, fixed-isometric, 2D pixel-art business-empire simulator. It combines active business management with idle progression. Its first playable business is a grocery store in the fictional city of Larkin.

The new non-negotiable product constraint is:

> **The installed game must be fully playable without an internet connection, from first launch onward.**

Offline is the complete operating mode, not a degraded mode. The game must not require accounts, authentication, server APIs, cloud saves, remote configuration, online leaderboards, analytics services, ad networks, remote asset delivery or network validation.

The benchmark indicates several useful market patterns:

1. **TheoTown** demonstrates that a free, pixel-styled city builder can offer substantial single-player offline play while retaining long-term systems depth.
2. **Pocket City 2** demonstrates a polished, self-contained city-builder experience with a clear no-microtransaction positioning and richer city presentation.
3. **Fallout Shelter** demonstrates how a free management game can combine room placement, worker assignment, resource balancing, incidents and progression. Its current store listing also contains seasonal/live content and monetisation, so not every system is compatible with a fully offline product.
4. **Idle Miner Tycoon and Eatventure** are relevant for short-session idle progression and automation, but their offline earnings claims must not be confused with proof that every feature works without connectivity.
5. **Game Dev Tycoon and Game Dev Story** are useful business progression references: a focused business fantasy, visible growth, upgrade decisions and repeatable strategic choices.

**Recommended positioning:** a locally simulated commercial city where the player directly manages businesses, not just a passive number generator. Combine TheoTown's legible pixel-world language, Pocket City's self-contained product discipline, Fallout Shelter's resource/worker management and idle games' short-session return loop—without copying their IP, UI or online-dependent systems.

---

## 2. Canonical product constraints

### Approved decisions

| Area | Canonical decision |
|---|---|
| Platform | Android-first |
| Connectivity | Fully offline; no network dependency |
| Engine | Godot 4.8 Standard |
| Language | GDScript |
| Camera | Fixed isometric |
| Art | 2D pixel art |
| Asset production | Code-generated environment/layout variation plus authored pixel-art assets |
| Progression | Hybrid: accelerated early progression, deeper late-game management |
| Commercial model | Free-to-play |
| Mode | Single-player |
| Starting city | Larkin |
| Starting business | Grocery store |
| Core loop | Manage stock, pricing, demand, sales, costs, upgrades and expansion |

### Offline definition

The following must work in Airplane Mode, with Wi-Fi and mobile data disabled:

- Cold launch and first-run onboarding after installation.
- New game, save, load, pause, resume and reset.
- All core simulation and progression.
- Inventory purchasing, pricing, staffing and upgrades.
- Market events and all included content.
- Offline earnings calculation after the app has been closed.
- Local settings, statistics and transaction history.
- All art, audio, fonts, tutorials and game data.
- Save migration and recovery.

The app must not display a connection-required screen, retry a server, wait for a remote response or silently disable core gameplay when offline.

### Explicitly excluded from the current product

- Login, account creation and authentication.
- Supabase or any other remote database.
- Cloud saves or cloud synchronisation.
- Online multiplayer, PvP, guilds or shared markets.
- Online leaderboards and remote competitions.
- Ad SDKs, rewarded video and ad mediation.
- Remote analytics, crash reporting or telemetry.
- Remote configuration, content feeds and asset downloads.
- Server-authoritative economy or server time.
- LLM-powered rivals or remote AI.
- In-app purchases that require online billing validation.

**Commercial constraint:** a free game with no ads, no in-app purchases and no network calls is technically coherent, but it has no in-game revenue mechanism. Keep the product decision “free-to-play” as approved; record monetisation implementation as unresolved. Do not insert an ad SDK or billing dependency to solve this contradiction. Any later commercial change requires an explicit product decision.

---

## 3. Competitor set and selection rationale

The competitors are not all direct substitutes. They are benchmarked by the systems Empire Circuit can learn from.

| Game | Benchmark role | Relevance |
|---|---|---|
| [TheoTown](https://play.google.com/store/apps/details?id=info.flowersoft.theotown.theotown) | Pixel-art city simulation | Closest visual and city-building reference; explicitly marketed as free and offline |
| [Pocket City 2](https://play.google.com/store/apps/details?id=com.codebrewgames.pocketcity2) | Polished self-contained city builder | Mobile city UX, readable strategy, city personality and no-microtransaction positioning |
| [Pocket City](https://play.google.com/store/apps/details?id=com.codebrewgames.pocketcitygame) | Lightweight city builder | Scope control and simple mobile city management |
| [Fallout Shelter](https://play.google.com/store/apps/details?id=com.bethsoft.falloutshelter) | Free management sim | Resource balancing, worker assignment, room upgrades, incidents and long-term progression |
| [Game Dev Tycoon](https://play.google.com/store/apps/details?id=com.greenheartgames.gdt) | Business simulation | Business identity, strategic investment and progression through business stages |
| [Game Dev Story](https://play.google.com/store/apps/details?id=net.kairosoft.android.gamedev3en) | Pixel-art business management | Compact management interface, staff, product decisions and visible business growth |
| [Idle Miner Tycoon](https://play.google.com/store/apps/details?id=com.fluffyfairygames.idleminertycoon) | Idle economy | Automation, manager upgrades, offline earnings and return-session rewards |
| [Eatventure](https://play.google.com/store/apps/details?id=com.hwqgrhhjfd.idle) | Retail/restaurant idle loop | Service stations, staff, throughput, venue progression and simple touch interaction |

**Evidence note:** Google Play listing text is useful for developer-stated features, categories, monetisation labels, screenshots, update dates and visible review excerpts. A store's “Offline” tag or developer claim is not proof that every optional feature, purchase, seasonal event or third-party SDK works without connectivity. Empire Circuit must test its own APK under Airplane Mode.

---

## 4. Competitor benchmark

### 4.1 TheoTown

**Product pattern:** open-ended pixel-art city building, zoning, transport, public services, emergencies, landmarks and user-made plugins.

**Observed strengths**
- Pixelated presentation supports a broad range of city content without requiring high-fidelity 3D.
- The player can create a small town or a large metropolis.
- Transport and public services make the city feel like a connected system.
- The game explicitly advertises free offline play on its Google Play listing.
- Long-term city growth gives the player reasons to return.

**UX and product lessons**
- Use a persistent world view as the primary navigation anchor.
- Keep building placement, selection and city status legible.
- Let players inspect systems instead of burying every statistic in menus.
- Offer a low-friction entry into play, then progressively expose deeper systems.

**Risks / what not to copy**
- A city simulator can expand into a very broad infrastructure and public-service simulation. That would dilute Empire Circuit's business-management identity.
- Plugin ecosystems and community sharing introduce distribution and compatibility concerns that are not needed for a fully offline first release.
- Its store listing indicates possible data collection/sharing categories. Empire Circuit should not inherit unnecessary telemetry or network SDKs.

**Empire Circuit application**
- Adopt pixel-art legibility, city-as-home-screen and readable simulation feedback.
- Keep the first city block small and business-focused.
- Do not build zoning, public transport, emergency services or community plugins in MVP.

Source: https://play.google.com/store/apps/details?id=info.flowersoft.theotown.theotown

### 4.2 Pocket City 2

**Product pattern:** accessible city-building with roads, zones, landmarks, detailed simulation metrics, city exploration, day/night and additional activities.

**Observed strengths**
- Clear mobile city-builder proposition.
- The official product site emphasises city exploration and the ability to inspect simulation metrics.
- The official site advertises no microtransactions.
- Richer city presentation gives the world personality beyond a static management dashboard.

**UX and product lessons**
- Show the player a coherent city, not a spreadsheet with a background.
- Provide contextual detail when a player selects a district or building.
- Make high-level metrics easy to inspect, while keeping advanced detail optional.
- Add city-life feedback only where it reinforces management decisions.

**Risks / what not to copy**
- Its 3D scope and free-roaming presentation are not aligned with the approved 2D pixel-art direction or low-end Android target.
- Do not let city exploration become a separate game mode before the core business loop works.

**Empire Circuit application**
- Adopt readable business/district detail panels and visible consequences of player decisions.
- Keep the fixed isometric camera and 2D sprite pipeline.
- Use compact, contextual information rather than duplicating the full simulation in multiple dashboards.

Sources:
- https://pocketcitygame.com/
- https://play.google.com/store/apps/details?id=com.codebrewgames.pocketcity2

### 4.3 Fallout Shelter

**Product pattern:** build rooms, assign workers, balance resources, train residents, respond to incidents, explore and unlock progression.

**Observed strengths**
- The player understands the main resource-management fantasy quickly.
- Worker assignment turns population into an operational system.
- Room placement and upgrades make progress visible in the world.
- Incidents create short-term decisions within a longer-running simulation.
- Its store listing describes the game as an offline base-building and management simulation.

**UX and product lessons**
- Represent staff as useful operational capacity, not just a passive bonus number.
- Make resource shortages visible before they become catastrophic.
- Use small incidents to create active decisions within an idle loop.
- Show upgrades in the physical world so the player sees the effect of investment.

**Risks / what not to copy**
- Current store copy includes seasons, limited-time content, quests and lunchbox rewards. These systems can depend on live operations or monetisation and should not be treated as proof of fully offline functionality.
- Avoid loot-box monetisation, time-limited pressure and systems that imply server time.
- Avoid a large character-management layer before staff management is needed by the business loop.

**Empire Circuit application**
- Introduce staff roles only after inventory, pricing and sales are stable.
- Add business incidents such as supplier delays, equipment failure or temporary demand spikes as deterministic/local events.
- Use transparent, non-randomised upgrade outcomes.

Source: https://play.google.com/store/apps/details?id=com.bethsoft.falloutshelter

### 4.4 Game Dev Tycoon and Game Dev Story

**Product pattern:** start small, make business decisions, invest in staff/capacity, respond to market preferences and progress through increasingly complex stages.

**Strengths to benchmark**
- A specific business fantasy gives the player a reason to care about abstract numbers.
- Milestones turn a long progression curve into understandable chapters.
- The player makes choices about investment and product direction rather than only tapping to collect currency.
- Pixel-art presentation can communicate business state without expensive rendering.

**Empire Circuit application**
- Use business milestones: neighbourhood shop → established retailer → multi-store operator → district group → citywide empire.
- Unlock complexity gradually: stock and pricing first; staffing and supplier strategy next; multi-business portfolio later.
- Give each business category a different operational identity rather than reskinning the grocery loop.

**Verification caveat:** this benchmark is primarily about business design and progression. Do not infer that every edition or storefront build has the same offline guarantee without direct device testing.

Sources:
- https://play.google.com/store/apps/details?id=com.greenheartgames.gdt
- https://play.google.com/store/apps/details?id=net.kairosoft.android.gamedev3en

### 4.5 Idle Miner Tycoon and Eatventure

**Product pattern:** automated production, staff/manager upgrades, throughput improvements, offline earnings and short return sessions.

**Strengths to benchmark**
- A clear “collect → reinvest → automate → expand” loop.
- Visible operational bottlenecks create upgrade priorities.
- Short sessions can still produce a meaningful decision.
- Offline earnings make returning to the game feel productive.

**Empire Circuit application**
- Show offline earnings as a concise business report, not just a large currency popup.
- Explain which products sold, what costs were incurred and which bottleneck limited growth.
- Let players automate repetitive tasks after they understand them.
- Keep active strategy meaningful after automation: pricing, stock mix, supplier choices, staffing and location decisions should still matter.

**Risks / what not to copy**
- Avoid excessive idle inflation, meaningless currency scales and upgrade spam.
- Do not create artificial wait gates that push the player toward rewarded ads or purchases.
- Do not assume “offline earnings” means the entire game is fully offline. Verify the app's network behaviour and store disclosures separately.

Sources:
- https://play.google.com/store/apps/details?id=com.fluffyfairygames.idleminertycoon
- https://play.google.com/store/apps/details?id=com.hwqgrhhjfd.idle

---

## 5. Comparative scorecard

Scores below are **qualitative design assessments**, not measured review scores. “Offline confidence” describes the available public evidence, not an APK audit.

| Competitor | Visual reference | Business depth | Idle/return loop | Mobile clarity | Offline evidence |
|---|---:|---:|---:|---:|---|
| TheoTown | High | Medium (city economy) | Medium | Medium–High | High: developer explicitly states offline |
| Pocket City 2 | Medium | High (city systems) | Low–Medium | High | Medium: single-player positioning; independently verify |
| Pocket City | Medium | Medium | Low–Medium | High | High in third-party listing audit; confirm current build |
| Fallout Shelter | Medium | High (resource/staff) | High | High | High for core gameplay claim; live features need separation |
| Game Dev Tycoon | High | High (business decisions) | Medium | High | Not conclusively verified by the evidence gathered |
| Game Dev Story | High | High (business/staff) | Medium | High | Verify specific Android build |
| Idle Miner Tycoon | Low–Medium | Low–Medium | High | High | Not established as fully offline by this research |
| Eatventure | Medium | Low–Medium | High | High | Store categorisation suggests offline support; test build |

Do not use these qualitative scores as a claim that one title is objectively better than another.

---

## 6. Market gap and Empire Circuit differentiation

### The gap

The selected references tend to specialise in one of the following:
- Broad city construction and infrastructure.
- A contained base/vault resource simulation.
- Abstract business progression.
- Highly automated idle production.

Empire Circuit can occupy the intersection:

> **A fully offline, pixel-art commercial-city tycoon where the player directly operates individual businesses and builds a connected business empire.**

### Differentiators to build

1. **Business-first city simulation:** the city is the market and expansion map; the business is the player's primary unit of control.
2. **Real operational choices:** product mix, stock quantities, pricing, staff, supplier cost, rent, upgrades and location.
3. **Visible cause and effect:** stockouts reduce sales; excessive prices reduce demand; staffing affects throughput; reputation influences customer demand.
4. **Hybrid pacing:** accelerate the early game to teach the loop, then add deeper portfolio and market decisions.
5. **Locally simulated competition:** named rival archetypes use deterministic rules and local state; no online player data or server AI.
6. **Offline-first trust:** no forced account, no connection gate, no ads, no tracking SDK and no cloud dependency.
7. **Pixel-art city identity:** a distinctive Larkin commercial district, authored building silhouettes and code-generated variation.

### Avoid feature imitation

Do not copy exact building sprites, characters, icons, layouts, names, sounds, marketing art or proprietary progression tables from benchmark games. Benchmark systems and usability patterns; create original content.

---

## 7. Recommended game loop

### Core active loop

1. Inspect the city and business status.
2. Select a business.
3. Review cash, sales, stock, demand and costs.
4. Choose stock quantities and suppliers.
5. Set product prices.
6. Run the simulation.
7. Observe sales, stock depletion and profit.
8. Reinvest in staff, capacity or upgrades.
9. Unlock a new plot or business milestone.

### Idle / return loop

1. Save the canonical game state on pause, backgrounding and key state changes.
2. Store a local timestamp.
3. On resume, calculate elapsed wall-clock time.
4. Clamp the elapsed interval to a defined maximum.
5. Simulate using the same economy rules as active play.
6. Apply operating costs and inventory constraints.
7. Record the offline simulation result.
8. Show a transparent earnings report.
9. Save the new state.

**Design rule:** offline simulation must not create sales from nonexistent stock, spend cash twice, or use a separate economy formula from active play.

### Recommended session shape

| Session | Player goal | Design support |
|---|---|---|
| 30–90 seconds | Check earnings and warnings | Clear summary and one-tap return to business |
| 2–5 minutes | Restock, reprice or upgrade | Fast contextual controls |
| 5–15 minutes | Improve business strategy | Product and supplier comparison |
| 15+ minutes | Expand and reorganise | City view, portfolio and progression |

These are design targets for testing, not measured competitor session durations.

---

## 8. Fully offline technical architecture

### Runtime dependency policy

| Capability | Implementation | Network? |
|---|---|---|
| Simulation | Local GDScript services | No |
| Economy and rivals | Deterministic local rules | No |
| Content catalogue | Bundled JSON/Resources | No |
| Pixel art/audio/fonts | Bundled in APK | No |
| Save/load | App-private local storage | No |
| Offline earnings | Local timestamp + capped simulation | No |
| Settings | Local ConfigFile | No |
| Analytics | Excluded; optional local debug counters only | No |
| Crash reporting | Excluded from release dependency set | No |
| Monetisation | No network-based monetisation in current build | No |
| Account system | None | No |

### Recommended Godot modules

- app: game bootstrap and navigation controller
- domain: game state, business, product and transaction models
- simulation: economy, inventory, demand, market, competitors, offline simulator and simulation clock
- persistence: save, migration, validation and recovery services
- presentation: city controller, business panel, inventory panel and offline report panel

Keep domain and simulation code independent from scenes and UI nodes. The UI issues commands and renders resulting state; it must not directly mutate cash, inventory or profit.

### Local storage

**MVP recommendation:** versioned JSON save data in Godot's user:// application-private directory, with schema validation, temporary write + atomic replacement where supported, and a last-known-good recovery copy.

Use ConfigFile for settings. Do not add SQLite until actual query volume or data integrity requirements justify it. The initial game state is small and can be represented cleanly in versioned JSON.

The save format must include:
- Schema version.
- Save ID and local revision.
- Player cash and progression.
- Businesses and their levels/status.
- Inventory quantities and unit costs.
- Product prices.
- Market and event state.
- Simulation timestamp.
- Transaction sequence or deduplication key.
- Optional local statistics.

### Android privacy and no-network hardening

- Do not include the Android INTERNET permission in the release manifest.
- Audit merged manifest and all transitive plugins before release.
- Do not include ad, attribution, analytics, remote config, billing or authentication SDKs.
- Disable Android Auto Backup / cloud backup for app data if the product promise is that saves remain exclusively local.
- Do not use remote fonts, remote images, remote audio or remote content manifests.
- Ensure all first-run content is packaged with the app.
- Do not call a server to validate device time or save data.
- Provide an optional manual local save export/import workflow only if it can be done without network services.
- Explain that uninstalling the app or losing the device may destroy local saves unless the player exports a backup.

**Verification:** inspect the final APK's merged manifest, dependencies and runtime network activity. “The game works in Airplane Mode” is necessary but not sufficient if the app still contains unused tracking or network SDKs.

### Offline time integrity

There is no trusted server clock in a fully offline game. Device time can be changed by the player or operating system. Therefore:
- Use a saved local timestamp.
- Clamp catch-up to a designed maximum (initial proposal: 8 hours, to be tuned).
- Detect negative elapsed time and treat it as zero.
- Do not award unlimited offline earnings.
- Keep local simulation deterministic.
- Do not punish players with debt spirals from long absence.
- Make offline caps clear in the UX.

This is a design constraint, not a security boundary. A single-player offline game cannot guarantee tamper-proof time progression without an external trust source.

---

## 9. Performance and low-end Android benchmark

The project has previously identified a Samsung Galaxy A03 Core (Android 13 Go, 2 GB RAM, 32 GB storage) as a low-end test target. Treat this as a compatibility target to validate, not a proven supported device.

Godot 4.8's official system-requirements page states that a simple exported Android project has a 2 GB RAM minimum baseline and recommends direct low-end device testing. The baseline is explicitly for a simple project; Empire Circuit's actual performance must be measured after its world, UI and simulation are implemented.

### Performance strategy

- Use the Compatibility renderer.
- Keep the world 2D and sprite-based.
- Use texture atlases/spritesheets and nearest filtering.
- Avoid excessive transparent overdraw and large full-screen effects.
- Avoid per-frame polling for economic systems; use simulation ticks.
- Avoid creating a node for every simulated customer.
- Represent customers and transactions as data unless a visible character is necessary.
- Pool or reuse transient effects where profiling demonstrates a need.
- Keep visible NPC counts bounded.
- Use compact bundled assets and compressed audio.
- Profile on a physical low-end device throughout development.

### Proposed acceptance targets

| Metric | Target for test builds |
|---|---|
| Frame rate | Stable 30 FPS target on minimum test device |
| Cold launch | Under 5 seconds target; measure |
| Main UI interaction | No visible blocking on normal actions |
| Memory | No sustained growth during a 30-minute session |
| Save/load | No loss of last valid save after forced process termination |
| Offline | All core flows work in Airplane Mode |
| App permissions | No network permission in release manifest |
| Runtime network calls | Zero |
| Offline simulation | Same economy rules as active play |
| APK install | Clean install and first launch with connectivity disabled |

Targets are provisional engineering gates, not existing test results.

---

## 10. Product and implementation roadmap

### M0 — Offline architecture and scaffold validation

- Validate existing Godot project and GDScript.
- Remove or reject network-oriented assumptions from architecture.
- Add offline runtime policy to the product specification.
- Audit project settings, plugins and Android manifest.
- Establish headless project validation and unit-test runner.
- Define save schema and transaction contract.

**Exit gate:** project boots, core logic can be tested headlessly, and the dependency inventory contains no required network service.

### M1 — First grocery business loop

- Product catalogue and stock quantities.
- Supplier purchase and cash validation.
- Price setting.
- Demand and sales simulation.
- Revenue, COGS, operating costs and profit.
- Starter upgrades.
- Transaction ledger.

**Exit gate:** player can operate a grocery store from purchase through sales and reinvestment, entirely offline.

### M2 — Pixel-art city vertical slice

- Fixed isometric camera.
- One Larkin commercial block.
- Grocery sprite kit and modular props.
- Code-generated terrain and layout variation.
- Business selection and contextual UI.
- Touch-first inventory and business panels.

**Exit gate:** a complete, visually coherent first playable experience.

### M3 — Local persistence and offline earnings

- Versioned save/load.
- Save validation and recovery.
- Background/resume handling.
- Capped offline simulation.
- Offline earnings report.
- Manual export/import only if required.

**Exit gate:** airplane-mode restart and return tests pass without data loss or duplicated transactions.

### M4 — Business depth and progression

- Staffing and productivity.
- Supplier differences.
- Reputation and local demand.
- Market events.
- Business milestones.
- Additional business types.

**Exit gate:** progression creates new strategic decisions rather than only larger numbers.

### M5 — Local competitor simulation and city expansion

- Rex, Hugo and Polly as local deterministic rival agents.
- Rival pricing and expansion.
- District-specific demand.
- Real estate and additional commercial plots.
- Multi-business portfolio.

**Exit gate:** the player can build a small business empire with differentiated local competition.

### M6 — Offline Android release hardening

- APK build and clean installation.
- Airplane Mode test matrix.
- Manifest and SDK audit.
- Low-end device profiling.
- Save corruption and process-kill tests.
- Privacy and permissions review.
- Release signing and AAB preparation if publishing through Google Play.

**Exit gate:** verified offline behaviour, zero runtime network dependency, reproducible Android release build and no critical defects.

---

## 11. Offline acceptance test matrix

| ID | Test | Expected result |
|---|---|---|
| OFF-001 | Fresh install, Airplane Mode enabled before first launch | Onboarding and new game work |
| OFF-002 | Start and operate grocery store with no connectivity | All core actions work |
| OFF-003 | Disable Wi-Fi/mobile data mid-session | No interruption or modal connection error |
| OFF-004 | Force-stop and relaunch offline | Latest valid local save loads |
| OFF-005 | Background app, wait, resume offline | Offline simulation runs locally |
| OFF-006 | Change device clock forward | Catch-up is capped |
| OFF-007 | Change device clock backward | Negative elapsed time produces no earnings |
| OFF-008 | Corrupt current save | Recovery copy or safe new-game path works |
| OFF-009 | Remove optional network access at OS level | Game remains fully playable |
| OFF-010 | Inspect merged Android manifest | No INTERNET permission |
| OFF-011 | Inspect packaged dependencies | No ad, analytics, billing, auth or cloud SDK |
| OFF-012 | Monitor runtime network traffic | No outbound requests |
| OFF-013 | Play for 30 minutes on low-end target | No critical crash, runaway memory or blocking |
| OFF-014 | Restart after multiple offline sessions | No duplicate offline earnings |

---

## 12. UX benchmark and design recommendations

### Main navigation

Keep four primary destinations:
1. **City** — the fixed isometric Larkin view and selectable businesses.
2. **Business** — current business performance and operating decisions.
3. **Market** — local demand, supplier pricing and market conditions.
4. **More** — settings, statistics, save/export and help.

### Business panel information hierarchy

1. Cash available.
2. Revenue and net profit over a clearly defined period.
3. Stock warnings and estimated stock cover.
4. Product price and demand.
5. Staffing and operating costs.
6. Upgrade cost and expected effect.

Never label revenue as profit. Show whether a figure is per hour, per in-game day or per simulation cycle.

### Touch interaction rules

- Prefer tap targets of at least 44–48 dp.
- Avoid precision drag-only interactions.
- Make building selection forgiving.
- Keep key actions reachable with one hand.
- Use contextual panels and bottom sheets for business actions.
- Confirm irreversible/high-cost decisions.
- Show a short reason when a business performs poorly.
- Avoid excessive modal tutorials; use contextual onboarding.
- Keep critical text readable at small Android sizes.

### Offline return report

The return report should include:
- Time simulated.
- Revenue earned.
- Cost of goods sold.
- Operating expenses.
- Net profit or loss.
- Products that stocked out.
- Any local market event.
- One actionable next step.

The report should not imply that the game contacted a server or synchronised anything.

---

## 13. Final recommendations

### Adopt
- TheoTown's pixel-art world readability and open-ended city identity.
- Pocket City's contextual simulation detail and self-contained product discipline.
- Fallout Shelter's operational resource and staff assignment patterns.
- Business tycoon games' milestone-based progression.
- Idle games' clear return-session report and automation loop.

### Avoid
- Online-only events, seasons, leaderboards and live operations.
- Ad-driven reward loops and pay-to-skip timers.
- Cloud accounts and mandatory login.
- Server-based economy or server time.
- Broad city infrastructure before the first business loop is fun.
- High-cost 3D rendering and unbounded simulation entities.
- Procedural assets without authored visual constraints.

### Product thesis

Empire Circuit should not compete by having the largest city, the most currencies or the most upgrade buttons. It should compete through a stronger relationship between the player's decisions and the commercial world.

**A fully offline business empire game with a living pixel-art city, understandable economics and meaningful local competition.**

---

## 14. Sources and research method

Research was conducted on 23 December 2026 using Firecrawl search and page extraction. The evidence below prioritises current Google Play listings, official developer pages and Godot 4.8 documentation. Search-result snippets and secondary comparison pages were used for discovery, not as sole authority for technical claims.

### Primary product sources

- TheoTown Google Play listing: https://play.google.com/store/apps/details?id=info.flowersoft.theotown.theotown
- Fallout Shelter Google Play listing: https://play.google.com/store/apps/details?id=com.bethsoft.falloutshelter
- Pocket City 2 Google Play listing: https://play.google.com/store/apps/details?id=com.codebrewgames.pocketcity2
- Pocket City 2 official website: https://pocketcitygame.com/
- Game Dev Tycoon Google Play listing: https://play.google.com/store/apps/details?id=com.greenheartgames.gdt
- Game Dev Story Google Play listing: https://play.google.com/store/apps/details?id=net.kairosoft.android.gamedev3en
- Idle Miner Tycoon Google Play listing: https://play.google.com/store/apps/details?id=com.fluffyfairygames.idleminertycoon
- Eatventure Google Play listing: https://play.google.com/store/apps/details?id=com.hwqgrhhjfd.idle

### Technical sources

- Godot 4.8 system requirements: https://docs.godotengine.org/en/4.8/about/system_requirements.html
- Godot 4.8 Android export: https://docs.godotengine.org/en/4.8/tutorials/export/exporting_for_android.html
- Godot 4.8 saving games: https://docs.godotengine.org/en/4.8/tutorials/io/saving_games.html
- Godot 4.8 file and data I/O: https://docs.godotengine.org/en/4.8/tutorials/io/index.html

### Secondary market/context sources

- Offline tycoon games benchmark and Google Play listing audit (third-party): https://director.games/offline-tycoon-games-android/
- Mobile tycoon game landscape: https://www.blog.udonis.co/top-games/tycoon-games
- Offline simulation game roundup: https://www.maxiofunstudio.com/blog/best-offline-simulation-games-android/

### Evidence and confidence limitations

- Store listing content is a developer/platform snapshot and can change.
- “Offline” tags do not prove that every feature works offline.
- Some reviews surfaced in listing extraction are a small, non-random sample; this is not a statistically representative sentiment study.
- No APKs were installed and network-tested as part of this research.
- No controlled frame-time, memory, battery or session-duration measurements were performed.
- Competitor scorecard ratings are qualitative design judgements.
- The Godot system requirements are baselines; final performance depends on the actual scene, assets, simulation and target hardware.

**Next research pass:** obtain a larger, dated review sample for the highest-priority competitors, inspect gameplay footage for interaction flows, and run Empire Circuit's own APK through the offline acceptance matrix.
