# UX Flows — Empire Circuit

**Version:** 0.1.0  
**Status:** Proposed UX baseline aligned with approved product decisions  
**Last updated:** 2026-12-23

## 1. Experience principles

- Fixed isometric orientation; no camera rotation.
- 2D pixel-art world with readable silhouettes and clear selection feedback.
- Touch-first controls designed for small Android screens.
- The city is the primary spatial home screen.
- Business management is contextual: selecting a building opens its business experience.
- Core financial state is always understandable: cash, revenue, costs and profit must not be conflated.
- The core game remains playable offline and without payment.
- Avoid deep menu hierarchies and unnecessary permanent navigation tabs.

## 2. Primary navigation

Initial navigation has four destinations:
1. **City** — world view, business selection and district context.
2. **Business** — current business performance and operations.
3. **Market** — demand, product prices and later market events.
4. **More** — settings, statistics, save information and help.

Business-specific actions such as inventory and upgrades should open from the selected business panel rather than expanding the permanent bottom navigation.

## 3. First-time player journey

1. Launch the game.
2. Select New Game.
3. Enter Larkin and see the starter grocery store.
4. Receive a short contextual introduction to cash and business selection.
5. Open the grocery store panel.
6. Inspect the product catalogue and initial stock.
7. Purchase initial inventory.
8. Open/operate the store.
9. Observe sales, revenue, cost of goods and operating expenses.
10. Make a price or replenishment decision.
11. Purchase the first upgrade when affordable.
12. See the upgrade's measurable effect.

**Completion condition:** The player can describe how inventory, demand, price, revenue, costs and profit relate, and can complete the core operating loop without external instructions.

## 4. Returning player journey

1. Launch and validate the local save.
2. Calculate elapsed offline time within the configured cap.
3. Advance the same economic rules used during active play.
4. Present a return summary: sales, costs, net result and important warnings.
5. Return to the city.
6. Allow the player to inspect and manage the grocery store.
7. Persist changes safely.

If the save is invalid, preserve the last known valid save and show a recoverable error state. Never silently reset the player's progress.

## 5. Business management journey

City -> select grocery building -> business overview -> choose Inventory, Pricing or Upgrade -> review cost/consequence -> confirm action -> domain validation -> transaction recorded -> state refresh -> return to business overview.

High-cost or irreversible actions require a confirmation step with the cost and expected effect clearly displayed.

## 6. Key UI states

- Loading / save validation.
- New game / no save.
- City idle.
- Business selected.
- Inventory empty / low stock / stocked.
- Insufficient cash.
- Business paused or closed (if introduced).
- Offline earnings summary.
- Save failure / recovery.
- No network (normal supported state, not an error).

## 7. Mobile interaction requirements

- Target touch controls of at least 44–48 dp where practical.
- Avoid precision-only gestures for building selection.
- Provide a visible selection outline or equivalent feedback.
- Ensure panels do not obscure all useful city context.
- Provide clear back navigation and preserve the selected business when moving between its tabs.
- Use readable typography and high-contrast financial status indicators.
- Provide text labels alongside important icons.
- Do not rely on colour alone to communicate profit/loss or warnings.
- Handle app pause, resume and Android back navigation predictably.

## 8. Notifications and feedback

Use restrained, actionable feedback:
- Stock purchase confirmation.
- Low-stock warning.
- Insufficient cash explanation.
- Upgrade completion.
- Offline earnings summary.
- Market event notice when market events are introduced.

Avoid interrupting the player for routine sales. Aggregate routine activity into reports.

## 9. Accessibility and usability acceptance

- All core actions are reachable with touch.
- Financial terms are consistently labelled.
- Critical values remain readable on small screens.
- Confirmation dialogs explain cost and consequence.
- Back navigation does not discard unsaved actions.
- Core loop is usable without network access.
- Tutorial can be understood without requiring long-form reading.

## 10. Open UX decisions

- Camera pan and zoom behaviour.
- Final screen orientation and responsive layout details.
- Exact HUD density and visual hierarchy.
- Audio and haptic feedback policy.
- Tutorial skip/replay policy.

These remain unresolved and must not be silently decided by implementation.
