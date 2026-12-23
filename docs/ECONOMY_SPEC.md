# Economy Engine — Initial Contract

**Status:** First-pass prototype model; all balance values are tunable and unapproved.

## State
- `cash`: spendable player balance.
- `inventory_units`: units available for sale.
- `selling_price`: player-selected unit price.
- `unit_cost`: replacement cost per unit.
- `base_demand_per_hour`: demand before price/reputation/market modifiers.
- `operating_cost_per_hour`: fixed operating cost.
- `reputation`: normalized 0..100.
- `level`: business upgrade level.

## First-pass equations
`price_factor = clamp(reference_price / selling_price, 0.55, 1.45)`

`reputation_factor = 0.75 + reputation / 200`

`requested_units = base_demand_per_hour * price_factor * reputation_factor * elapsed_hours`

`sold_units = min(requested_units, inventory_units)`

`revenue = sold_units * selling_price`

`cost_of_goods = sold_units * unit_cost`

`operating_cost = operating_cost_per_hour * elapsed_hours`

`net_cash_delta = revenue - cost_of_goods - operating_cost`

This starter equation is intentionally simple. Before production, add integer/fixed-point currency, demand elasticity calibration, restocking cadence, taxes, event modifiers, and robust cash/credit constraints.

## Invariants
1. Sold units cannot exceed available inventory.
2. Inventory cannot become negative.
3. A transaction is applied exactly once.
4. Upgrade purchase is atomic: validate funds, deduct cost, then apply effect.
5. Cash may not become negative unless an explicit credit facility exists.
6. Offline and active simulation use the same business equations.
7. Every cash movement has a transaction type and timestamp.

## Required automated tests
- No inventory -> no sales.
- Zero elapsed time -> no financial movement.
- Sales never exceed stock.
- Insufficient cash -> upgrade rejected without partial mutation.
- Replaying a transaction ID does not apply it twice.
- Equivalent active/offline elapsed time -> equivalent financial result.
