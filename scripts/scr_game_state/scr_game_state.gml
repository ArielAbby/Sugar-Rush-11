function end_run(_state) 
{

    if (obj_game.game_state != 0) return;

    obj_game.game_state = _state;

    var seconds_survived = floor((obj_game.run_total - obj_game.run_timer) / game_get_speed(gamespeed_fps));

    var boss_bonus = 0;

    if (instance_exists(obj_boss)) 
	{
        if (obj_boss.boss_state == 4) 
		{
            boss_bonus = 50;
        }
    }
    obj_game.last_points = obj_game.eaten + seconds_survived + boss_bonus;

    global.points += obj_game.last_points;
}