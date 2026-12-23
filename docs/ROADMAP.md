# Development Roadmap — Empire Circuit

**Version:** 0.2.0  
**Last updated:** 2026-12-23

## Product decisions governing delivery

- Camera: fixed isometric orientation; no rotation.
- Art: 2D pixel-art sprites.
- Progression: hybrid pacing — accelerated early game, deeper and more demanding late game.
- Commercial model: free-to-play/free entry. Monetisation mechanisms remain undecided and deferred.
- Engine: Godot 4.8 Standard / GDScript.
- Target: Android-first, fully offline; no runtime network dependency.
- First business: grocery store in Larkin.

## M0 — Bootstrap validation

- Import and run the existing Godot project.
- Resolve parser/runtime errors.
- Verify project settings, viewport and Compatibility renderer.
- Add headless project validation to CI.
- Review and test the first-pass economy implementation.
- Define pixel-art grid, palette, sprite origin and asset naming conventions.
- Record baseline performance on desktop and an Android test device when available.

**Exit gate:** Project opens and runs; no known parser errors; initial economy tests pass; asset conventions documented.

## M1 — First business loop

- Define canonical player, business, product, inventory and transaction state.
- Implement grocery product catalogue.
- Implement supplier stock purchases with atomic cash/inventory updates.
- Implement pricing controls.
- Implement demand and sales calculations.
- Implement operating costs and profit reporting.
- Implement first upgrade with visible cost and measurable effect.
- Add building selection and business management UI.

**Exit gate:** Player can buy stock, operate the store, sell products, inspect profit and purchase an upgrade. Domain tests cover economic invariants.

## M2 — Visual vertical slice

- Create the first Larkin commercial block.
- Build a reusable 2D isometric pixel-art tile kit.
- Create the grocery store sprite set and upgrade variants.
- Add roads, pavement, terrain, props and a small number of character sprites.
- Add a fixed-orientation camera controller.
- Implement the city screen and contextual business panels.
- Add first-time tutorial and touch-first navigation.
- Validate sprite sorting, touch selection and visual clarity.

**Exit gate:** One coherent, polished playable block with the complete first business loop. No city-wide content expansion yet.

## M3 — Persistence and idle progression

- Versioned local save and migration; no cloud save.
- Safe write/recovery strategy.
- Timestamp capture and validation.
- Bounded offline earnings.
- Return summary.
- Duplicate transaction and active/offline parity tests.
- Pause/resume and application interruption handling.

**Exit gate:** Progress survives application restarts; offline results are bounded, deterministic and understandable.

## M4 — Progression and market strategy

- Implement early accelerated progression parameters.
- Add milestone and unlock configuration.
- Introduce market demand modifiers.
- Add selected market events.
- Add reputation and more detailed business performance.
- Begin tuning longer-term late-game investment loops.

**Exit gate:** The player has a clear early progression path and a tested transition into deeper management decisions.

## M5 — Competition and empire expansion

- Implement Rex, Hugo and Polly as deterministic rival archetypes.
- Add competitor pricing and market behaviour.
- Add additional business categories.
- Add additional districts and commercial plots.
- Add real estate and supply-chain systems only where supported by the core loop.
- Evaluate prestige only after the main progression curve is tested.

**Exit gate:** Multiple businesses and competitors form a coherent strategy simulation.

## M6 — Android release candidate

- Profile rendering, memory, load times and simulation cost.
- Test on physical Android devices, including low-memory hardware.
- Complete touch, accessibility and small-screen QA.
- Inspect merged Android manifest and packaged dependencies.
- Verify no INTERNET permission and zero outbound runtime requests.
- Run OFF-001–OFF-014 from docs/COMPETITOR_ANALYSIS.md.
- Establish reproducible debug APK builds.
- Establish release signing and AAB export.
- Complete crash, save recovery and interruption testing.
- Prepare store listing, privacy disclosures and release checklist.

**Exit gate:** Reproducible signed release candidate, physical-device verification and no known critical defects.

## Commercial model boundary

Free-to-play is approved. No ads, in-app purchases, subscriptions, paid expansions or rewarded-ad implementation is authorised by that decision alone. Monetisation strategy remains a separate product decision. Do not introduce monetisation SDKs into M0–M3.

## Delivery rules

Every milestone requires:
1. A runnable demo or testable artifact.
2. Automated tests for critical logic.
3. A written acceptance report.
4. A record of known defects and unresolved decisions.
5. Evidence that the exit gate is met before scope expands.

No milestone should expand into unrelated features merely because the architecture makes them possible.

## Fully offline release gate

Every milestone must preserve the fully offline contract. No remote service, account, cloud save, ad SDK, analytics, billing SDK, remote configuration, online leaderboard or downloaded content may become a dependency. M6 release acceptance includes a fresh first launch in Airplane Mode, manifest and dependency audit, and runtime network monitoring with zero outbound requests. See docs/COMPETITOR_ANALYSIS.md.
