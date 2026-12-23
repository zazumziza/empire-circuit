# Product Brief — Empire Circuit

**Version:** 0.1.0  
**Status:** Proposed baseline  
**Platform:** Android first  
**Engine:** Godot 4.8 Standard / GDScript

## Vision
Build an isometric business simulation in which a player starts with one modest grocery store, earns while away, makes active operating decisions, and expands into a diversified commercial empire.

## Pillars
1. **Build:** acquire and upgrade businesses, properties, and districts.
2. **Earn:** businesses generate income while the game is closed, subject to bounded offline simulation.
3. **Decide:** pricing, stock, staffing, upgrades, and expansion involve trade-offs.
4. **Compete:** deterministic AI rivals pursue distinct strategies.
5. **Consequences:** profit, reputation, debt, market share, and asset value remain separate dimensions.

## MVP scope
- One fictional city and one starter district.
- One player-owned grocery store.
- Cash, revenue, operating costs, stock, sales, and upgrades.
- A small isometric map with selectable business building.
- Local save/load.
- Offline earnings calculated from elapsed time with a configurable cap.
- No network dependency.

## Explicitly deferred
Additional industries, real-estate portfolio, prestige, cloud saves, multiplayer, ads, in-app purchases, and LLM-driven competitors.

## Target player experience
A short session should let the player collect earnings, diagnose one business problem, make one or two consequential decisions, and leave the simulation running. Returning after a break should produce a clear financial report, not unexplained number jumps.

## Design guardrails
- No pay-to-win requirement in the core loop.
- No irreversible reset without clear confirmation.
- Avoid random events that bypass the economy model.
- Every upgrade must expose its cost and measurable effect.
- Financial events must be auditable in the transaction ledger.
