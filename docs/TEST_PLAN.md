# Test Plan

## Functional
- Project launches to the city scene.
- Business can be selected.
- HUD values update after a valid simulation step.
- Upgrade cannot be purchased without sufficient cash.
- Save/load restores player and business state.

## Economy
- Sales are bounded by inventory.
- Costs scale with elapsed time.
- Cash ledger reconciles with state.
- Zero elapsed time produces zero income and zero costs.
- Offline result matches active simulation for the same elapsed time.

## Android
- Install and launch on physical hardware.
- Touch targets are usable.
- Pause/resume does not duplicate elapsed time.
- Force-stop/relaunch preserves state.
- Airplane mode does not block core play.
- Verify orientation and safe-area behavior.

## Performance
- No unbounded node creation.
- No expensive simulation in `_process`.
- Monitor frame pacing and memory on minimum target hardware.
