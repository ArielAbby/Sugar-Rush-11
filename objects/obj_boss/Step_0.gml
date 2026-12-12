if (obj_game.game_state != 0)
{
	exit;
}

//Animation Sleep

if (boss_state != 3)
{
    y = ystart + sin(current_time * 0.003) * 6;
}

//Hit Effect

if (boss_state == 0)
{
	image_blend = c_gray;
}
else if (hit_flash > 0) 
{
    hit_flash--;
    image_blend = flash_colour;
}
else 
{
    image_blend = c_white;
}

//Wake up

if (boss_state == 0 && obj_game.progress >= obj_game.boss_start_pct)
{
	boss_state = 1;
	
	audio_play_sound(snd_boss_wake, 1, false);
	image_blend = c_white;
	
	with (obj_game)
	{
		shake = 15;
	}
}

//Boss State

if (boss_state >= 1 && boss_state <= 3)
{
	var _hp_pct = boss_hp / boss_hp_max ;
	
	var new_fase;
	
	if (_hp_pct > 0.66) 
	{
		new_phase = 1;
	}
	else if (_hp_pct > 0.33) 
	{
		new_phase = 2;
	}
	else 
	{
			new_phase = 3;
	}
		
	if (new_phase != boss_state) 
	{

		boss_state = new_phase;

		attack_timer = 0;
		obj_game.shake = 15;
	}
}

//Boss Fase

//Fase 1

if (boss_state == 1) {

    ingredient_timer--;

    if (ingredient_timer <= 0) 
	{
        if (instance_exists(obj_player)) 
		{
            var angle = point_direction(x, y, obj_player.x, obj_player.y);
			
            for (var i = -1; i <= 1; i++) 
			{
				var bullet = instance_create_layer(x, y, "Instances", obj_ingredient);
                bullet.direction = angle + (i * 20);
                bullet.speed = 6;
            }
        }
        ingredient_timer = 70;
    }
}

//Fase 2

if (boss_state == 2) 
{
    fry_timer--;

    if (fry_timer <= 0) 
	{
        repeat (4) 
		{
            var fry = instance_create_layer(x + random_range(-40, 40), y + random_range(-40, 40), "Instances", obj_fry);
        }

        fry_timer = 150;
    }
}

if (boss_state == 2) {

    ingredient_timer--;

    if (ingredient_timer <= 0) 
	{
        if (instance_exists(obj_player)) 
		{
            var angle = point_direction(x, y, obj_player.x, obj_player.y);
			
            for (var i = -1; i <= 1; i++) 
			{
				var bullet = instance_create_layer(x, y, "Instances", obj_ingredient);
                bullet.direction = angle + (i * 20);
                bullet.speed = 6;
            }
        }
        ingredient_timer = 100;
    }
}

//Fase 3

if (boss_state == 3)
{
	switch (charge_state)
	{
		//Waiting
		case 0:
		attack_timer--;
		
		if (attack_timer <= 0)
		charge_state = 1;
		attack_timer = 45;
		
		break;
		
		//Warning
		case 1:
		x = xstart + random_range(-2, 2);
        image_blend = c_red;
		 
		attack_timer--;
		 
		if (attack_timer <= 0)
		{
			target_x = obj_player.x;
            target_y = obj_player.y;
			
			charge_direction = point_direction(x, y,target_x, target_y);
			
			charge_timer = 35;
			charge_state = 2;
		} 
		else
		{
			charge_state = 3;
		}
		
		break;
		
		//Assault
		case 2:
		x += lengthdir_x(14, charge_direction);
		y += lengthdir_y(14, charge_direction);
		
		if (place_meeting(x, y, obj_player))
		{
			damage_player(2);
		}
		
		charge_timer--;
		
		if (charge_timer <= 0)
		{
			charge_state = 3;
		}
		
		break;
		
		//Return
		case 3:
		var _return_dir = point_direction(x, y, ystart, xstart);
		
		x += lengthdir_x(5, _return_dir);
		y += lengthdir_y(5, _return_dir);
		
		if (point_distance(x, y, xstart, ystart) < 8)
		{
			x =	xstart;
			y = ystart;
			
			charge_state = 0;
			
			attack_timer = 90;
		}
		
		break;
	}
}

//Fase 4
if (boss_hp <= 0 && boss_state != 4)
{
	boss_hp = 0;
	boss_state = 4;
	charge_state = 0;
	obj_game.shake = 25;
	end_run(2);
}




