# Technical Architecture — Empire Circuit

**Version:** 0.2.0  
**Status:** Canonical technical baseline  
**Last updated:** 2026-12-23

## 1. Runtime baseline

- Godot 4.8 Standard (not .NET).
- GDScript.
- 2D scene graph and 2D isometric projection.
- Fixed isometric camera orientation; no camera rotation.
- 2D pixel-art sprites and tilesets.
- Compatibility renderer as the initial Android performance baseline.
- Android-first, fully offline, single-player; no network dependency.

Camera pan and zoom are not yet specified. Keep camera behaviour behind a small camera controller so those details can be decided without changing world or simulation code.

Do not introduce a 3D rendering pipeline unless a tested requirement justifies it.

## 2. Module boundaries

- `WorldView`: renders district tiles, roads, props and business buildings.
- `CameraController`: maintains fixed isometric orientation and owns any subsequently approved pan/zoom behaviour.
- `AssetCatalog`: resolves sprite, atlas and tile identifiers from validated asset metadata.
- `BusinessService`: owns business state and upgrade rules.
- `InventoryService`: owns stock quantities, reorder rules and supplier purchase validation.
- `EconomyService`: calculates demand, sales, costs and cash movements.
- `ProgressionService`: owns unlock conditions, milestone state and progression pacing parameters.
- `OfflineService`: advances simulation from saved timestamps using bounded batched time.
- `SaveService`: versioned local persistence and migrations.
- `CompetitorService`: deterministic rival policies (later phase).
- `EventService`: scheduled and triggered economic events (later phase).
- `HUD` and screen controllers: presentation only; they do not own authoritative economic state.

## 3. Data flow

UI intent -> domain service validation -> state mutation -> transaction/event record -> save snapshot -> UI refresh.

UI scripts must not directly change cash, inventory, prices or progression state. All economic mutations pass through domain service boundaries.

## 4. Canonical game state

The local game state is the MVP source of truth and contains:
- Player identity/progression state (local profile; no account required).
- Cash and reputation.
- Simulation clock and last successful save timestamp.
- Business instances and their configuration.
- Product catalogue references and inventory quantities.
- Market parameters and active events.
- Progression milestones and unlocks.
- Bounded transaction history and save schema version.

Derived values such as current revenue rate, gross profit and net profit should be calculated from authoritative inputs or cached with explicit invalidation. Do not maintain multiple competing sources of truth.

## 5. Determinism and simulation time

For a fixed initial state, action sequence, random seed and elapsed simulation interval, the simulation should produce the same result. Use seeded RNG if stochastic events are introduced.

Use a fixed logical simulation step for active play. Offline progression should use batched time advancement and the same domain formulas. Do not loop once per offline second.

Progression pacing is hybrid:
- Early game uses shorter feedback loops, accessible initial costs and frequent meaningful milestones.
- Late game introduces longer investment horizons, interacting systems and more demanding strategic trade-offs.

Represent pacing through data-driven configuration (unlock thresholds, costs, demand, time multipliers and milestone requirements), not scattered hard-coded constants. Exact values are balance data and remain unapproved until tested.

## 6. Pixel-art and procedural asset architecture

### Source assets
- Store source pixel art as PNG spritesheets or individual PNG sprites where atlas packing is not appropriate.
- Keep source art lossless.
- Use a documented grid, palette, pixel scale, sprite origin and naming convention.
- Use nearest-neighbour texture filtering; avoid unintended texture smoothing.
- Separate terrain, buildings, props, characters, UI icons and effects.

### Procedural generation
- Code generates deterministic arrangements from approved tiles and sprite components.
- Prefer editor-time generation or cached generation for district layouts and building variants.
- Runtime generation must be bounded and must not allocate large batches every frame.
- Generated content must use stable seeds so a saved district can be reconstructed.
- Do not use arbitrary random palette changes or sprite combinations that break the art direction.

### Asset metadata
Each reusable asset should have a stable identifier and metadata for category, source path, footprint, sorting/origin point, palette family and permitted variants. Keep gameplay collision/selection footprints separate from decorative sprite dimensions.

## 7. Persistence

- Local save is the sole source of truth; no remote state or cloud save.
- Include a schema version.
- Write to a temporary file, validate successful serialization, then replace the previous save.
- Keep a bounded transaction history for diagnostics.
- No cloud timestamp or remote state exists in the current product.
- Preserve enough state to reconstruct deterministic procedural layouts.

## 8. Free-to-play boundary

Free-to-play is the approved commercial model. The technical baseline must not assume an advertising SDK, billing SDK, analytics vendor or remote account service. Those integrations remain deferred until a monetisation policy is explicitly approved.

The core progression and business loop must remain playable without payment or network access.

## 9. Performance

Initial target is low-to-mid-range Android hardware, including a 2 GB RAM test class.
- Avoid per-frame allocation in simulation code.
- Update economic systems on a timer, not every rendered frame.
- Use texture atlases and cache repeated assets.
- Keep visible scene complexity bounded.
- Profile on physical devices before setting hard asset or draw-call budgets.
- Do not assume a successful desktop run proves Android readiness.

## 10. Security and integrity

- No service credentials or signing secrets in the repository.
- Validate save data before applying it.
- Validate every transaction at the domain boundary.
- Make transaction processing idempotent where repeated delivery/replay is possible.
- Treat local device time as untrusted input and cap offline progression.

## 11. Deferred architecture

Cloud save, multiplayer, remote AI/LLM services, ads, billing/in-app purchases, subscriptions and paid expansion systems are excluded from the current fully offline product. Any future exception requires an explicit product decision.

## 12. Fully offline runtime contract

- Do not request Android INTERNET permission in the release manifest.
- Do not ship network SDKs for ads, analytics, attribution, crash reporting, billing, authentication, remote configuration or cloud storage.
- Bundle all gameplay content and dependencies required for first launch.
- Keep all simulation, rival logic, market events, progression and persistence local.
- Disable Android Auto Backup/cloud backup if the promise is exclusively local save storage.
- Verify the merged manifest, packaged libraries and runtime network activity for every release candidate.
- Airplane Mode tests must cover fresh install/first launch, active gameplay, background/resume, process kill/relaunch, save recovery and offline simulation.
- Device wall-clock time is untrusted; cap elapsed offline simulation and handle negative elapsed time safely.

The app may be distributed through an online store, but the installed runtime must not require connectivity. Store installation/update is a distribution operation, not a gameplay dependency.
