class_name RegistrationClerk
extends RegistrationTerminal
## Atendente do cadastro, sentada atrás da mesa principal. É o próprio "terminal" da sequência de cadastro: ao
## interagir, emite `used` e o RegistrationSequence conduz o diálogo ("Sorria!"), o criador de personagem e o flash.

@export var character_id: String = "atendente"

var _sprite: Sprite2D


func _ready() -> void:
    var c := Data.get_character(character_id)
    var sheet := Assets.char_sheet(character_id)
    if sheet != null:
        var shadow := Sprite2D.new()
        shadow.texture = Assets.shadow()
        shadow.position = Vector2(0, -2)
        add_child(shadow)
        _sprite = Sprite2D.new()
        _sprite.texture = sheet
        _sprite.hframes = 4
        _sprite.vframes = 4
        _sprite.frame = 0            # sentada, olhando para baixo (para quem chega à mesa)
        _sprite.position = Vector2(0, -12)
        add_child(_sprite)
    super()
    display_name = str(c.get("display_name", "Atendente")) if not c.is_empty() else "Atendente"
    prompt = "Fazer cadastro"


func _indicator_kind() -> String:
    return "" if PlayerProfile.registered else "talk"


func _process(delta: float) -> void:
    super(delta)
    if _sprite != null:
        _sprite.frame = 3 if int((_t + float(get_instance_id() % 7)) / 0.8) % 2 == 1 else 0
