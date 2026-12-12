//Variables

progress = 1 - (run_timer / run_total);

var difficulty = power(progress, 0.6)

spawn_delay = lerp(25, 6, difficulty);

//States

if (game_state <= 0)
{
	run_timer -= 1;
	
	if (run_timer <= 0)
	
	{
		if (obj_boss.boss_state != 4) 
		{
			end_run(1);
			audio_play_sound(snd_lose, 1, false);
		}
		else 
		{
			end_run(2);
		}
	}
}

//God Mode

if (keyboard_check_pressed(vk_f1))
{
	debug_god = !debug_god;
}

if (keyboard_check_pressed(vk_f2)) 
{
    run_timer = run_total * 0.4;
}

//Buy Upgrades

if (game_state != 0) {

    //Hp
    if (keyboard_check_pressed(ord("1"))) 
	{
        var cost = upgrade_cost(global.up_hp);
		
        if (global.up_hp < 5 && global.points >= cost) {
            global.points -= cost;
            global.up_hp += 1;
			audio_play_sound(snd_upgrade, 1, false);
        }
    }

    //Bite
    if (keyboard_check_pressed(ord("2"))) 
	{
        var cost = upgrade_cost(global.up_bite);

        if (global.up_bite < 5 && global.points >= cost) 
		{
            global.points -= cost;
            global.up_bite += 1;
			audio_play_sound(snd_upgrade, 1, false);
        }
    }

    //Sugar
    if (keyboard_check_pressed(ord("3"))) 
	{
        var cost = upgrade_cost(global.up_gain);

        if (global.up_gain < 5 && global.points >= cost) 
		{
            global.points -= cost;
            global.up_gain += 1;
			audio_play_sound(snd_upgrade, 1, false);
        }
    }

    //Rush
    if (keyboard_check_pressed(ord("4"))) 
	{
        var cost = upgrade_cost(global.up_rush);

        if (global.up_rush < 5 && global.points >= cost) 
		{
            global.points -= cost;
            global.up_rush += 1;
			audio_play_sound(snd_upgrade, 1, false);
        }
    }

    //Start
    if (keyboard_check_pressed(ord("5"))) 
	{
        var cost = upgrade_cost(global.up_start);

        if (global.up_start < 5 && global.points >= cost) 
		{
            global.points -= cost;
            global.up_start += 1;
			audio_play_sound(snd_upgrade, 1, false);
        }
    }

    //Restart
	if (game_state != 0 && (keyboard_check_pressed(ord("R"))))
	{
		audio_stop_all();
		room_restart();
	}
}