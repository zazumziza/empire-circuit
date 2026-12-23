# Asset Pipeline — Empire Circuit

**Version:** 0.1.0  
**Status:** Proposed production baseline  
**Last updated:** 2026-12-23

## 1. Approved direction

- 2D pixel-art sprites.
- Fixed isometric camera orientation.
- Modular reusable visual assets.
- Code-generated arrangements and controlled variants.
- Godot 4.8 Standard / GDScript runtime.

The visual target is a coherent commercial city, not an unrestricted procedural art experiment.

## 2. Production principle

**Code generates structure and variation; pixel art establishes identity.**

Use code for:
- Isometric grid and tile placement.
- Road and pavement layouts.
- Building assembly from approved modules.
- Repeated props and controlled variants.
- Deterministic district layouts.
- Asset metadata validation and build-time checks.

Use authored pixel art for:
- Building silhouettes and distinctive storefronts.
- Store signs and readable branding.
- Characters and vehicles.
- Product and UI icons.
- Important animation frames and visual effects.

## 3. Initial asset kit

The first vertical slice should contain only:
- One grocery store with a small number of visual upgrade states.
- A compact road tile set.
- Pavement and terrain tiles.
- Storefront sign and window details.
- A small prop set: crates, bins, lamps and street furniture.
- One or two simple vehicle sprites if required by the composition.
- A limited number of character sprites.
- UI icons for cash, inventory, pricing and upgrades.
- Basic feedback effects for sales and upgrade completion.

Do not create a complete city asset catalogue before the first business loop is playable.

## 4. Asset conventions

Before producing the full kit, define and record:
- Base tile dimensions and isometric projection ratio.
- Pixel scale and target on-screen scale.
- Master palette and approved accent palettes.
- Sprite origin and ground-contact point.
- Building footprint independent of decorative sprite bounds.
- Sorting rules for overlapping sprites.
- File naming and stable asset identifiers.
- Animation frame dimensions and frame ordering.

Exact tile dimensions, palette values and sprite scale remain unresolved pending a visual test.

## 5. Directory convention

```text
game/assets/
  tiles/
    terrain/
    roads/
    pavement/
  buildings/
    grocery/
    shared/
  props/
  characters/
  vehicles/
  ui/
  effects/
  palettes/
  metadata/
```

Keep editable source files outside the runtime asset tree if a separate source-art format is adopted. Export runtime-ready PNGs into the Godot project.

## 6. Procedural generation rules

- Use deterministic seeds for generated district arrangements.
- Use a finite set of approved tile and sprite variants.
- Validate adjacency and footprint constraints.
- Keep gameplay collision/selection shapes separate from decorative art.
- Prefer editor-time generation or cached output for static district layouts.
- Do not generate large amounts of visual content every frame.
- Do not randomly alter palette, scale or proportions.
- Store stable asset identifiers rather than relying on fragile array positions.

## 7. Godot import settings

- Use lossless PNG for pixel-art source exports.
- Use nearest-neighbour filtering to preserve hard pixel edges.
- Avoid unintended mipmapping or texture compression artefacts on small sprites.
- Use atlases/spritesheets where they reduce resource overhead without making iteration difficult.
- Verify transparent edges and sprite origins.
- Check sorting with overlapping buildings, props and characters.

Import settings should be validated in the actual Android export; desktop appearance alone is insufficient.

## 8. Asset validation

A future validation tool should check:
- Referenced asset paths exist.
- Sprite dimensions match declared metadata.
- Atlas regions stay within source image bounds.
- Required identifiers are unique.
- Required palette metadata exists.
- Building footprints and origins are declared.
- Animation frame counts and dimensions are consistent.
- No accidental oversized source textures enter the mobile build.

## 9. Visual QA

Review assets in the actual isometric scene, not only in an image editor.

Acceptance checks:
- Buildings read clearly at normal gameplay zoom.
- The grocery store is visually identifiable.
- Roads and walkable surfaces remain distinguishable.
- Sprite overlap and sorting are correct.
- Important interactive objects have clear visual affordances.
- Pixel edges remain crisp on Android.
- The visual hierarchy remains legible on a small display.

## 10. Performance

- Keep texture dimensions and atlas count appropriate for low-memory Android devices.
- Avoid unbounded runtime texture creation.
- Cache repeated resources.
- Profile draw calls, memory and frame time on physical hardware.
- Establish numeric asset budgets only after profiling the first vertical slice.

## 11. Open decisions

- Exact tile and sprite dimensions.
- Master palette and district palette variants.
- Final pixel-art style reference.
- Whether external pixel-art editing tools are used alongside code generation.
- Camera pan/zoom behaviour.
- Animation frame rate and audio direction.

These decisions remain open. The asset pipeline must support refinement without requiring a rewrite of the game simulation.
