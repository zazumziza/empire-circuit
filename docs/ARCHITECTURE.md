# Technical Architecture

## Runtime
Godot 4.8 Standard, GDScript, 2D renderer, isometric projection. Use a 2D scene graph and isometric coordinates for the first milestone. Do not add a 3D pipeline until a tested requirement justifies it.

## Module boundaries
- `WorldView`: renders districts, roads, props, and business buildings.
- `BusinessService`: owns business state and upgrade rules.
- `EconomyService`: calculates demand, sales, costs, and cash movements.
- `OfflineService`: advances the simulation from saved timestamps.
- `SaveService`: versioned local persistence and migrations.
- `CompetitorService`: deterministic rival policies (later phase).
- `EventService`: scheduled and triggered economic events (later phase).
- `HUD`: presentation only; it must not own authoritative economic state.

## Data flow
UI intent -> domain service validation -> state mutation -> ledger event -> save snapshot -> UI refresh.

UI scripts must not directly change cash or inventory. All money movement should pass through the economy/transaction boundary.

## Determinism
For a fixed initial state, action sequence, random seed, and elapsed simulation interval, the simulation should produce the same result. Use seeded RNG if stochastic events are introduced.

## Time
Use a fixed logical simulation step for active play. Offline progression should use batched time advancement and the same domain formulas. Do not loop once per offline second.

## Persistence
- Local save is the source of truth for MVP.
- Include a schema version.
- Write to a temporary file, then replace the previous save after successful serialization.
- Keep a bounded transaction history for diagnostics.
- Never trust a cloud timestamp over local validated state in the first release.

## Performance
Initial target is low-to-mid-range Android hardware. Avoid per-frame allocation in simulation code. Update economic systems on a timer, not every rendered frame. Use texture atlases and object pooling once content grows.
