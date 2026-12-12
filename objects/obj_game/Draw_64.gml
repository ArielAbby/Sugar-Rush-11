//Variables

var _seg = ceil(run_timer / game_get_speed(gamespeed_fps));

var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

function upgrade_cost(_level) {
    return 30 + (20 * _level);
}

//Timer

draw_text(32, 32, "Tiempo: " + string(_seg));

//Lose 

if (game_state == 1)
{
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(_gui_w / 2, _gui_h / 2, "GAME OVER\nPulsa R para reiniciar");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
}

//Win

if (game_state == 2)
{
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(_gui_w / 2, _gui_h / 2, "¡YOU WIN!\nPulsa R para reiniciar");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
}

//Sugar Bar


draw_set_colour(c_grey);
draw_rectangle(room_width - 220, 20, room_width - 20, 45, false);

var bar_width = 200 * obj_player.sugar_pct;

draw_set_color(c_red);
draw_rectangle(20, 20, 20 + bar_width, 45, false);

draw_set_color(c_white);
draw_text(230, 20, "Azúcar: " + string(floor(obj_player.sugar)));

//Bos  Bar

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
    var cx = display_get_gui_width() / 2;

    draw_set_color(c_white);

    draw_text(cx - 150, 100, game_state == 2 ? "¡YOU WIN!" : "GAME OVER");
    draw_text(cx - 150, 135, "Puntos ganados: " + string(last_points));
    draw_text(cx - 150, 165, "Puntos disponibles: " + string(global.points));
    draw_text(cx - 150, 210, "MEJORAS");

    //Hp +1
    draw_text(cx - 150, 245, "1. Vida - Nivel " + string(global.up_hp) + " - Coste: " + string(upgrade_cost(global.up_hp)));

    //Bite
    draw_text(cx - 150, 275, "2. Mordida - Nivel " + string(global.up_bite) + " - Coste: " + string(upgrade_cost(global.up_bite)));

    //Sugar
    draw_text(cx - 150, 305, "3. Azucar - Nivel " + string(global.up_gain) + " - Coste: " + string(upgrade_cost(global.up_gain)));

    //Rush
    draw_text(cx - 150, 335, "4. Rush - Nivel " + string(global.up_rush) + " - Coste: " + string(upgrade_cost(global.up_rush)));

    //Start
    draw_text(cx - 150, 365, "5. Inicio - Nivel " + string(global.up_start) + " - Coste: " + string(upgrade_cost(global.up_start)));
    draw_text(cx - 150, 420, "Pulsa 1-5 para comprar mejoras");
    draw_text(cx - 150, 450, "Pulsa R para volver a jugar");
    draw_set_color(c_white);
}

//Combo

if (instance_exists(obj_player))
{
    if (obj_player.combo > 1)
    {
        var _scale = 1 + obj_player.combo * 0.08;

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text_transformed(480, 110, "COMBO x" + string(obj_player.combo), _scale, _scale, 0);

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

//Damage

if (instance_exists(obj_player))
{
    if (obj_player.damage_cooldown > 0)
    {
        var _alpha = (obj_player.damage_cooldown / 90) * 0.25;

        draw_set_alpha(_alpha);
        draw_set_color(c_red);

        draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);

        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}