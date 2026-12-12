//Bite

obj_player.sugar += other.sugar_value * obj_player.sugar_gain;
obj_player.sugar_grace = obj_player.sugar_grace_max;
obj_player.sugar = clamp(obj_player.sugar, obj_player.sugar_min, obj_player.sugar_max);
obj_game.shake = 4;
obj_game.eaten += 1;
obj_player.combo += 1;
obj_player.combo_timer = 1.5 * game_get_speed(gamespeed_fps);

repeat (8)
{
    var _crumb = instance_create_layer(other.x, other.y, "Instances", obj_crumb);
    _crumb.image_blend = other.crumb_colour;
}

var popup = instance_create_layer(other.x, other.y - 20, "Instances", obj_popup);

popup.txt = "+1";

instance_destroy(other);