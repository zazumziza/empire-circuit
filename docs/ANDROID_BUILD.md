# Android Build and APK Workflow

## Local prerequisites
1. Install Godot 4.8 Standard.
2. Install the matching Godot export templates.
3. In Godot Editor, configure Android SDK and Java SDK paths in Editor Settings.
4. Add an Android export preset under Project > Export.
5. Set a unique application package identifier before distributing builds.

Godot's Android export documentation is the authority for exact SDK/JDK requirements for the selected engine version:
https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

## Debug APK
1. Open `game/project.godot`.
2. Configure an Android export preset.
3. Export a debug APK to `build/empire-circuit-debug.apk`.
4. Install on a test device:
   `adb install -r build/empire-circuit-debug.apk`
5. Smoke-test launch, touch input, pause/resume, save/load, and airplane-mode operation.

## Release
- Generate and protect a release keystore outside the repository.
- Never commit keystore files or passwords.
- Configure signing values through a secure local environment or CI secrets.
- For Google Play, configure a Gradle-based Android export and produce an AAB as required by the current Play Console policy.
- Keep debug and release application IDs/signing separate where appropriate.

## Build acceptance
- Export completes without errors.
- APK installs on the declared minimum Android version.
- App launches without network access.
- Save survives force-stop and device restart.
- Screen fits common portrait Android dimensions.
- No signing secrets appear in logs or artifacts.
