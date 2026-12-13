//Variables

run_duration = 60;
run_timer = run_duration * game_get_speed(gamespeed_fps);
game_state = 0;
run_total = run_duration * game_get_speed(gamespeed_fps);
shake = 0;
progress = 0;
flash_colour = c_red;
music_id = -1;
hitstop = 0;

//Text Timer

var _ui_layer = layer_get_flexpanel_node("UILayer");
var _panel_icon = flexpanel_node_get_child(_ui_layer, "Icon");
var _panel_timer = flexpanel_node_get_child(_panel_icon, "Timer");
var _data = flexpanel_node_get_struct(_panel_timer);

id_txt_timer = _data.layerElements[0].elementId;

//Text Sugar

var _panel_sugar = flexpanel_node_get_child(_panel_icon, "Sugar");
var _data_sugar = flexpanel_node_get_struct(_panel_sugar);

//Sugar Fill

var _panel_fill = flexpanel_node_get_child(_panel_icon, "Sugar");
var _data_fill = flexpanel_node_get_struct(_panel_sugar);

id_txt_sugar = _data_sugar.layerElements[0].elementId;

window_set_cursor(cr_none);
cursor_sprite = spr_cursor;

debug_god = false;
boss_start_pct = 0.5;

spawn_delay = 60;

alarm[0] = spawn_delay;

repeat(6)
{
spawn_enemy(obj_donut);
}

randomize();

//Score

eaten = 0;
last_points = 0;

//Accumulated Points

if (!variable_global_exists("points")) 
{
    global.points = 0;
}

// Upgrades
if (!variable_global_exists("up_hp")) 
{
    global.up_hp = 0;
}

if (!variable_global_exists("up_bite")) 
{
    global.up_bite = 0;
}

if (!variable_global_exists("up_gain")) 
{
    global.up_gain = 0;
}

if (!variable_global_exists("up_rush")) 
{
    global.up_rush = 0;
}

if (!variable_global_exists("up_start")) 
{
    global.up_start = 0;
}