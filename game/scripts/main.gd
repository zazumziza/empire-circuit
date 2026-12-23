extends Node2D

const Economy = preload("res://scripts/economy_service.gd")

var business := {
    "name": "Corner Market",
    "cash": 250.0,
    "inventory_units": 80.0,
    "selling_price": 10.0,
    "reference_price": 10.0,
    "unit_cost": 5.0,
    "base_demand_per_hour": 8.0,
    "operating_cost_per_hour": 12.0,
    "reputation": 50.0,
    "lifetime_revenue": 0.0,
    "lifetime_expenses": 0.0,
    "level": 1
}

var elapsed := 0.0
var status_label: Label
var cash_label: Label
var store_button: Button

func _ready() -> void:
    _build_hud()
    queue_redraw()
    _refresh_hud()

func _process(delta: float) -> void:
    elapsed += delta
    if elapsed >= 5.0:
        var hours_to_simulate := elapsed / 60.0
        elapsed = 0.0
        business = Economy.simulate_business_tick(business, hours_to_simulate)
        _refresh_hud()

func _draw() -> void:
    var center := Vector2(480, 285)
    var tile_w := 104.0
    var tile_h := 52.0

    # Simple procedural isometric ground grid.
    for y in range(-2, 3):
        for x in range(-3, 4):
            var p := center + Vector2((x - y) * tile_w * 0.5, (x + y) * tile_h * 0.5)
            var points := PackedVector2Array([
                p + Vector2(0, -tile_h * 0.5),
                p + Vector2(tile_w * 0.5, 0),
                p + Vector2(0, tile_h * 0.5),
                p + Vector2(-tile_w * 0.5, 0)
            ])
            var fill := Color(0.16, 0.28, 0.25) if (x + y) % 2 == 0 else Color(0.19, 0.31, 0.27)
            draw_colored_polygon(points, fill)
            draw_polyline(points, Color(0.30, 0.43, 0.36), 1.0, true)

    # Starter shop: blocky placeholder silhouette, intentionally no external art.
    var base := Vector2(480, 270)
    draw_colored_polygon(PackedVector2Array([
        base + Vector2(-62, -18), base + Vector2(0, -50),
        base + Vector2(62, -18), base + Vector2(0, 14)
    ]), Color(0.78, 0.57, 0.30))
    draw_colored_polygon(PackedVector2Array([
        base + Vector2(-62, -18), base + Vector2(0, 14),
        base + Vector2(0, 88), base + Vector2(-62, 56)
    ]), Color(0.48, 0.31, 0.19))
    draw_colored_polygon(PackedVector2Array([
        base + Vector2(0, 14), base + Vector2(62, -18),
        base + Vector2(62, 56), base + Vector2(0, 88)
    ]), Color(0.62, 0.40, 0.23))
    draw_colored_polygon(PackedVector2Array([
        base + Vector2(-62, -18), base + Vector2(0, -50),
        base + Vector2(62, -18), base + Vector2(0, 14)
    ]), Color(0.82, 0.68, 0.39))

func _build_hud() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)

    var panel := PanelContainer.new()
    panel.position = Vector2(18, 16)
    panel.custom_minimum_size = Vector2(260, 92)
    layer.add_child(panel)

    var column := VBoxContainer.new()
    panel.add_child(column)

    var title := Label.new()
    title.text = "EMPIRE CIRCUIT  /  LARKIN"
    title.add_theme_font_size_override("font_size", 16)
    column.add_child(title)

    cash_label = Label.new()
    column.add_child(cash_label)

    status_label = Label.new()
    column.add_child(status_label)

    store_button = Button.new()
    store_button.text = "Operate Corner Market  •  simulate 1 hour"
    store_button.position = Vector2(18, 440)
    store_button.size = Vector2(360, 54)
    store_button.pressed.connect(_simulate_hour)
    layer.add_child(store_button)

func _simulate_hour() -> void:
    business = Economy.simulate_business_tick(business, 1.0)
    _refresh_hud()

func _refresh_hud() -> void:
    if is_instance_valid(cash_label):
        cash_label.text = "Cash: $%.2f   |   Stock: %.0f" % [
            float(business["cash"]), float(business["inventory_units"])
        ]
    if is_instance_valid(status_label):
        status_label.text = "Reputation: %.0f   |   Store level: %d" % [
            float(business["reputation"]), int(business["level"])
        ]
