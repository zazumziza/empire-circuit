# Empire Circuit

An Android-first isometric idle tycoon / business strategy game built with Godot 4 and GDScript.

**Current status:** bootstrap scaffold — not a finished game and no APK has been compiled yet.

## Product direction
- Isometric visual style
- Business-empire scope
- Hybrid idle + active strategy gameplay
- Offline-first single-player foundation
- Grocery store as the first playable business

## Requirements
- Godot 4.8 Standard (GDScript; not .NET)
- Android export templates for APK builds
- Android SDK/JDK configured in Godot for desktop exports

## Run locally
1. Install Godot 4.8 Standard.
2. Import `game/project.godot`.
3. Press **F6** to run the current main scene, or **F5** to run the project.
4. The prototype currently draws a small isometric district and a starter shop. The economy script is a first-pass model, not final balance.

## Repository layout
```text
.
├── .github/workflows/       # CI workflow placeholders and validation
├── docs/                    # Product, architecture, economy, QA, Android docs
├── game/
│   ├── project.godot
│   ├── scenes/
│   └── scripts/
├── tests/                   # Test plan and manual acceptance cases
├── .gitignore
└── README.md
```

## Build status
- [x] Product and technical documentation baseline
- [x] Godot project bootstrap
- [x] Isometric scene prototype
- [x] Starter economy model
- [ ] Automated headless validation in CI
- [ ] Android export preset configured with local SDK
- [ ] Debug APK compiled and smoke-tested
- [ ] Release signing and AAB pipeline

## Important
Do not commit signing keystores, passwords, API keys, or private credentials. Keep release signing secrets in GitHub Actions secrets or a local untracked file.
