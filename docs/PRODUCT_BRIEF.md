# Product Brief — Empire Circuit

**Version:** 0.2.0  
**Status:** Canonical product baseline with explicitly unresolved commercial details  
**Last updated:** 2026-12-23  
**Platform:** Android first  
**Engine:** Godot 4.8 Standard / GDScript  
**Repository:** https://github.com/zazumziza/empire-circuit

## 1. Product identity

Empire Circuit is an Android-first, single-player isometric business-empire simulation. The player starts with one modest grocery store in the fictional city of Larkin, operates it through active decisions and idle progression, and eventually expands into a diversified commercial empire.

**Product promise:** Start with one shop. Understand the market. Build a profitable operation. Expand into an empire.

## 2. Approved product decisions

These decisions are canonical and supersede earlier unresolved options:

| Area | Approved decision |
|---|---|
| Camera | Fixed isometric orientation |
| Art direction | 2D pixel-art sprites |
| Progression pacing | Hybrid: accelerated early progression, deeper and more demanding late-game progression |
| Commercial model | Free-to-play / free entry |
| Game scope | Business empire simulation |
| Gameplay | Hybrid idle + active strategy |
| First business | Grocery store |
| World | Fictional city of Larkin |
| Platform | Android first |
| Runtime | Godot 4.8 Standard + GDScript |
| Operating model | Fully offline, single-player; no network dependency |

Fixed camera means the isometric orientation does not rotate. Camera pan/zoom behaviour is not yet specified and must not be inferred from this decision.

Free-to-play means the game is free to install and begin playing. It does **not** approve a specific monetisation mechanism. Ads, in-app purchases, paid expansions, rewarded ads, subscriptions and other monetisation mechanisms remain undecided/deferred. The core business simulation must not require payment to progress.

## 3. Vision and pillars

1. **Build:** acquire and upgrade businesses, properties and districts.
2. **Earn:** businesses generate income while the game is closed, subject to bounded offline simulation.
3. **Decide:** pricing, stock, staffing, upgrades and expansion involve trade-offs.
4. **Compete:** deterministic AI rivals pursue distinct strategies in later phases.
5. **Consequences:** profit, reputation, debt, market share and asset value remain separate dimensions.

## 4. Target player experience

A short session should let the player collect earnings, diagnose a business problem, make one or two consequential decisions and leave the simulation running. Returning after a break should produce a clear financial report, not unexplained number jumps.

The progression curve has two intentional stages:
- **Early game:** accelerated onboarding and visible wins. Players should reach the first meaningful store upgrades and understand the economy without excessive waiting.
- **Late game:** deeper planning, longer-term investments, more interacting business systems and more consequential trade-offs.

Exact session lengths, time multipliers, upgrade costs and progression curves remain balance parameters to be established through playtesting.

## 5. MVP scope

- One fictional city and one starter commercial district.
- One player-owned grocery store.
- Cash, revenue, operating costs, stock, sales and upgrades.
- A small 2D isometric pixel-art map with selectable business building.
- Fixed isometric camera orientation.
- Local save/load.
- Offline earnings calculated from elapsed time with a configurable cap.
- Fully offline operation from first launch after installation; no network dependency.
- Free entry; no payment required to access the core loop.

## 6. Core user journeys

### First-time player
1. Launch and start a new game.
2. Enter Larkin and receive a short contextual introduction.
3. Inspect the starter grocery store.
4. Learn cash, inventory, pricing and operating costs.
5. Purchase stock and open the store.
6. Observe sales and make a pricing or replenishment decision.
7. Earn and purchase the first meaningful upgrade.

### Returning player
1. Load the local save.
2. Calculate bounded offline progression.
3. Present a return summary with earnings, costs and notable events.
4. Review business performance.
5. Restock, adjust prices or upgrade.
6. Save the resulting state.

### Expansion journey (post-MVP)
1. Reach a defined business milestone.
2. Inspect an available plot or location.
3. Compare acquisition cost and expected operating expenses.
4. Acquire and configure a new business.
5. Operate and monitor it independently.

## 7. Design guardrails

- No pay-to-win requirement in the core loop.
- No mandatory payment to unlock basic business management or progression.
- No irreversible reset without clear confirmation.
- Avoid random events that bypass the economy model.
- Every upgrade must expose its cost and measurable effect.
- Financial events must be auditable in the transaction ledger.
- Fixed isometric orientation; do not add camera rotation.
- Pixel-art assets must follow a consistent grid, palette, scale and origin convention.
- Procedural code may assemble and vary approved assets; it must not create uncontrolled visual inconsistency.

## 8. Explicitly deferred

Additional industries, real-estate portfolio, prestige, cloud saves, multiplayer, ads, in-app purchases, subscriptions, paid expansions and LLM-driven competitors are deferred. Cloud saves are excluded from the current fully offline product, not a planned MVP dependency. Free-to-play is approved; the monetisation strategy is not.

## 9. Success observations

For the first playable business loop:
- A new player can explain the relationship between stock, demand, sales, revenue, costs and profit.
- The player can complete a stock purchase, make a sale and buy an upgrade.
- The economy remains deterministic and transaction-safe.
- A returning player understands offline earnings.
- The player can identify a meaningful next action without external instructions.

## 10. Canon status

**Approved:** fixed isometric orientation; 2D pixel art; hybrid early/late progression pacing; free-to-play/free entry; Android-first; offline-first; Godot 4.8 Standard/GDScript; grocery-first MVP; Larkin setting.

**Proposed implementation approach:** modular pixel-art spritesheets with code-generated tile/building arrangements; accelerated early progression followed by deeper late-game systems.

**Unknown / unresolved:** monetisation mechanisms; camera pan/zoom behaviour; exact progression timings and economy balance; final sprite dimensions and palette; detailed audio direction.

**Deferred:** multiplayer, cloud services, remote AI, additional industries and monetisation implementation.

## 11. Fully offline requirement (canonical)

The game must be fully playable after installation with all network interfaces disabled, including first launch, onboarding, new game, simulation, progression, local saves, loading, offline earnings, settings and all bundled content. No account, authentication, remote API, cloud save, remote configuration, analytics, ad SDK, billing SDK, online leaderboard, multiplayer, remote AI or downloaded content is permitted in the current product.

All content required for gameplay must ship in the installed package. Local game state is authoritative. Saves remain on-device; manual export/import may be considered as a local file workflow, but cloud backup is not part of the product. Release acceptance requires manifest/dependency inspection and zero runtime outbound requests. The detailed OFF-001–OFF-014 test matrix is in docs/COMPETITOR_ANALYSIS.md.

**Commercial implication:** free-to-play remains approved, but monetisation implementation remains unresolved. The current fully offline build has no ads or network-validated purchases. Do not add monetisation SDKs without an explicit change to the offline contract.
