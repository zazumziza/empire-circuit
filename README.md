# Empire Circuit

An Android-first isometric business simulation / idle tycoon built with Godot 4.8 Standard and GDScript.

**Current status:** bootstrap scaffold — not a finished game; no APK has been compiled yet.

## Canonical product direction
- Fixed isometric camera orientation (no rotation).
- 2D pixel-art sprites.
- Hybrid idle + active strategy gameplay.
- Hybrid progression pacing: accelerated early game, deeper late game.
- Free-to-play / free entry; monetisation mechanisms remain undecided and deferred.
- Offline-first single-player foundation.
- Fictional city of Larkin.
- Grocery store as the first playable business.

## Technology
- Godot 4.8 Standard (GDScript; not .NET).
- 2D scene graph and isometric projection.
- Compatibility renderer as the initial Android baseline.
- Versioned local persistence for MVP.
- Android export templates and Android SDK/JDK configured for export.

## Run locally
1. Install Godot 4.8 Standard.
2. Import `game/project.godot`.
3. Press **F6** to run the current main scene, or **F5** to run the project.
4. The current prototype draws a small isometric district and a starter shop. The economy script is a first-pass model, not final balance.

## Documentation
- `docs/PRODUCT_BRIEF.md` — canonical product definition and approved decisions.
- `docs/ARCHITECTURE.md` — module boundaries, simulation, state, assets and persistence.
- `docs/ECONOMY_SPEC.md` — initial economic model.
- `docs/ROADMAP.md` — phased implementation plan.
- `docs/ANDROID_BUILD.md` — Android export requirements.
- `docs/TEST_PLAN.md` — QA plan.
- `docs/UX_FLOWS.md` — core player journeys and navigation.
- `docs/ASSET_PIPELINE.md` — pixel-art and procedural asset production.

## Build status
- [x] Product and technical documentation baseline
- [x] Godot project bootstrap
- [x] Isometric scene prototype
- [x] Starter economy model
- [ ] Godot runtime/headless validation
- [ ] Automated validation in CI
- [ ] First complete grocery business loop
- [ ] Pixel-art vertical slice
- [ ] Local save and offline simulation
- [ ] Android debug APK compiled and smoke-tested
- [ ] Release signing and AAB pipeline

## Important
Do not commit signing keystores, passwords, API keys or private credentials. Keep release signing secrets in GitHub Actions secrets or a local untracked file.
