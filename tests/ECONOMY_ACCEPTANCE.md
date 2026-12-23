# Economy Acceptance Cases

The current prototype is a visual and code bootstrap. Before merging the first economy milestone, automate these cases:

1. `elapsed_hours == 0`: cash, stock, lifetime revenue and expenses do not change.
2. `inventory_units == 0`: sold units and revenue are zero.
3. `sold_units <= starting_inventory`.
4. Selling price below zero is clamped to a safe positive minimum.
5. Reputation is clamped to 0..100.
6. Operating costs are charged for elapsed time even when no stock is sold.
7. Upgrade purchase with insufficient cash leaves all state unchanged.
8. Active and offline advancement over equal elapsed time reconcile to the same result.
9. Save/load round-trip preserves all authoritative state.
10. Duplicate transaction IDs cannot apply twice (ledger layer to be implemented).
