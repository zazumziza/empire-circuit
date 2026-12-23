class_name EconomyService
extends RefCounted

# First-pass deterministic business tick. Values are design placeholders.
static func simulate_business_tick(state: Dictionary, elapsed_hours: float) -> Dictionary:
    var result := state.duplicate(true)
    if elapsed_hours <= 0.0:
        result["last_net_cash_delta"] = 0.0
        return result

    var price := maxf(float(result.get("selling_price", 10.0)), 0.01)
    var reference_price := maxf(float(result.get("reference_price", 10.0)), 0.01)
    var unit_cost := maxf(float(result.get("unit_cost", 5.0)), 0.0)
    var stock := maxf(float(result.get("inventory_units", 0.0)), 0.0)
    var base_demand := maxf(float(result.get("base_demand_per_hour", 8.0)), 0.0)
    var reputation := clampf(float(result.get("reputation", 50.0)), 0.0, 100.0)
    var operating_cost := maxf(float(result.get("operating_cost_per_hour", 12.0)), 0.0)

    var price_factor := clampf(reference_price / price, 0.55, 1.45)
    var reputation_factor := 0.75 + reputation / 200.0
    var requested_units := base_demand * price_factor * reputation_factor * elapsed_hours
    var sold_units := minf(requested_units, stock)

    var revenue := sold_units * price
    var cost_of_goods := sold_units * unit_cost
    var operating_expense := operating_cost * elapsed_hours
    var net_delta := revenue - cost_of_goods - operating_expense

    result["inventory_units"] = stock - sold_units
    result["cash"] = float(result.get("cash", 0.0)) + net_delta
    result["lifetime_revenue"] = float(result.get("lifetime_revenue", 0.0)) + revenue
    result["lifetime_expenses"] = float(result.get("lifetime_expenses", 0.0)) + cost_of_goods + operating_expense
    result["last_sold_units"] = sold_units
    result["last_revenue"] = revenue
    result["last_net_cash_delta"] = net_delta
    return result
