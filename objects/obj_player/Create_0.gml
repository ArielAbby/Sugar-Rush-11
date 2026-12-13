// Variables

dir_x = 0;
dir_y = 0;

//Text Hp

var _ui_layer = layer_get_flexpanel_node("UILayer");
var _panel_icon = flexpanel_node_get_child(_ui_layer, "Icon");
var _panel_hp = flexpanel_node_get_child(_panel_icon, "Hp");
var _data = flexpanel_node_get_struct(_panel_hp);

id_txt_hp = _data.layerElements[0].elementId;


damage_cooldown = 0;
slower_time = 0;

//Check if they exist

if (!variable_global_exists("up_hp")) global.up_hp = 0;
if (!variable_global_exists("up_bite")) global.up_bite = 0;
if (!variable_global_exists("up_gain")) global.up_gain = 0;
if (!variable_global_exists("up_rush")) global.up_rush = 0;
if (!variable_global_exists("up_start")) global.up_start = 0;

//Sugar Rush

sugar = 1 + global.up_start;
sugar_min = 1;
sugar_max = 11;

sugar_gain = 0.5 + (global.up_gain * 0.2);
sugar_decay = 0.004;

sugar_grace = 0;
sugar_grace_max = 90;

rush_duration = 5 + global.up_rush;
rush_timer = 0;
crash_timer = 0;

base_spd = 5;
base_bite_cd_max = 30;

//Hp

base_hp = 5;
hp = base_hp + global.up_hp;

//Bite

bite_cd = 0;
bite_scale = 1 + (global.up_bite * 0.15);
bite_range = 156 + (global.up_bite * 10);

//Squash & Stretch
squash = 1;
facing_sign = 1;

//Combo
combo = 0;
combo_timer = 0;