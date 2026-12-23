# CI workflow notes

The first CI milestone should:
1. Check formatting/linting with `gdformat` and `gdlint` (pin tool versions).
2. Run Godot headless project import/parse validation using the selected 4.8 binary.
3. Run economy unit tests after the test harness is added.
4. Build a debug APK only after export templates and a reproducible Android SDK setup are configured.

Do not add a workflow that pretends an APK exists when export templates or signing configuration are missing. Keep release signing secrets out of repository files.
