//Variables

var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

function upgrade_cost(_level) {
    return 30 + (20 * _level);
}

//Lose 

if (game_state == 1)
{
draw_set_colour(c_black)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_font(fnt_text)
draw_text(_gui_w / 2, _gui_h / 2, "GAME OVER\nPress R to restart");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
}

//Win

if (game_state == 2)
{
draw_set_colour(c_black)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_font(fnt_text)
draw_text(_gui_w / 2, _gui_h / 2, "¡YOU WIN!\nPress R to restart");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
}

//Time UI

var _seg = ceil(run_timer / game_get_speed(gamespeed_fps));

layer_text_text(id_txt_timer, string(_seg));

//Sugar UI

layer_text_text(id_txt_sugar, string(floor(obj_player.sugar)));

//Bos Bar

if (obj_boss.boss_state >= 1 && obj_boss.boss_state <= 3)
{
	var bar_boss_width = 300;
	var bar_boss_height = 18;

	var bar_x = (_gui_w - bar_boss_width) / 2;
	var bar_y = 25;

	var hp_pct = clamp(obj_boss.boss_hp / obj_boss.boss_hp_max, 0, 1);


	draw_set_color(c_gray);
	draw_rectangle(bar_x, bar_y, bar_x + bar_boss_width, bar_y + bar_boss_height, false);


    draw_set_color(c_red);
    draw_rectangle(bar_x,bar_y, bar_x + bar_boss_width * hp_pct,bar_y + bar_boss_height, false);
}

//Shop Upgrades

if (game_state != 0) 
{
    var cx =  _gui_w / 2;

	draw_set_font(fnt_text)
	draw_set_colour(c_black)
    draw_text(cx - 150, 135, "Points Earned: " + string(last_points));
    draw_text(cx - 150, 165, "Available Points: " + string(global.points));
    draw_text(cx - 150, 210, "Upgrades");

    //Hp +1
    draw_text(cx - 150, 245, "1. Life - level " + string(global.up_hp) + " - Cost: " + string(upgrade_cost(global.up_hp)));

    //Bite
    draw_text(cx - 150, 275, "2. Bite - Level " + string(global.up_bite) + " - Cost: " + string(upgrade_cost(global.up_bite)));

    //Sugar
	
    draw_text(cx - 150, 305, "3. Azucar - Level " + string(global.up_gain) + " - Cost: " + string(upgrade_cost(global.up_gain)));

    //Rush
    draw_text(cx - 150, 335, "4. Rush - Level " + string(global.up_rush) + " - Cost: " + string(upgrade_cost(global.up_rush)));

    //Start
    draw_text(cx - 150, 365, "5. Start - Level " + string(global.up_start) + " - Cost: " + string(upgrade_cost(global.up_start)));
    draw_text(cx - 150, 420, "Press 1-5 to purchase upgrades");
}

//Combo


if (obj_player.combo > 1)
{
    var _scale = min(1 + obj_player.combo * 0.08, 2.5); 

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_text_transformed(250, 110, "COMBO x" + string(obj_player.combo), _scale, _scale, 0);

    draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}


//Damage

if (instance_exists(obj_player))
{
    if (obj_player.damage_cooldown > 0)
    {
        var _alpha = (obj_player.damage_cooldown / 90) * 0.25;

        draw_set_alpha(_alpha);
        draw_set_color(c_red);

        draw_rectangle(0, 0,  _gui_w, _gui_h, false);

        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}


//Sugar bar
