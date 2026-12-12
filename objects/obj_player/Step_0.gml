//Effect sugar

if (obj_game.game_state != 0)
{
    exit;
}

if (sugar_grace > 0)	
{
	sugar_grace -= 1;
}

else if (rush_timer <= 0 && crash_timer <= 0)
{
	sugar -= sugar_decay;	
}

sugar = clamp(sugar, sugar_min, sugar_max);

if (sugar >= sugar_max && rush_timer <= 0 && crash_timer <= 0)
{
	rush_timer = rush_duration * game_get_speed(gamespeed_fps);
	audio_play_sound(snd_rush, 1, false);
	
	with (obj_game)
	{
		shake = 10
	}
}

if (rush_timer > 0)
{
	rush_timer -= 1;
	sugar = sugar_max;
	
	    if (rush_timer <= 0)
		{
        crash_timer = 2 * game_get_speed(gamespeed_fps);
        sugar = sugar_min;
    }
}

//Variables + Effects
sugar_pct = (sugar - sugar_min) / (sugar_max - sugar_min);
spd = lerp(base_spd, base_spd * 1.6, sugar_pct);
bite_cd_max = lerp(base_bite_cd_max, base_bite_cd_max * 0.4, sugar_pct);

if (place_meeting(x, y, obj_puddle) == true)
{
	spd *= 0.5
}

if (slower_time > 0)
{
	slower_time -= 1;
	spd *= 0.5;
}

if (rush_timer > 0)
{
	spd *= 1.3;
}

if (rush_timer > 0) 
{
    bite_cd_max = 14;
}

if (crash_timer > 0) 
{
    crash_timer -= 1;
    spd *= 0.5;
}

if (rush_timer > 0) 
{
	var _hue = (current_time * 0.5) % 255;
    image_blend = make_colour_hsv(_hue, 200, 255);
}
else 
{
    image_blend = merge_colour(c_white, c_red, sugar_pct);
}

//Sugar Rush

if (rush_timer > 0)
{
    if (irandom(2) == 0)
    {
        var _px = x + random_range(-16, 16);
        var _py = y + random_range(-16, 16);

        var _particle = instance_create_layer(_px, _py, "Instances", obj_crumb);

        _particle.rainbow = true;
        _particle.speed = random_range(1, 3);
        _particle.friction = 0.1;
        _particle.alarm[0] = 18;
    }
}

//Movement

var _right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _left  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
var _down  = keyboard_check(vk_down)  || keyboard_check(ord("S"));
var _up    = keyboard_check(vk_up)    || keyboard_check(ord("W"));

var _xinput = _right - _left;
var _yinput = _down - _up;

var _move_x = 0;
var _move_y = 0;

if (_xinput != 0 || _yinput != 0) 
{
    var _dir = point_direction(0, 0, _xinput, _yinput);
    _move_x = lengthdir_x(spd, _dir);
    _move_y = lengthdir_y(spd, _dir);
}

move_and_collide(_move_x, _move_y, obj_wall);

x = clamp(x, 16, room_width - 64);
y = clamp(y, 16, room_height - 64);

//Rotation

aim_dir = point_direction(x, y, mouse_x, mouse_y);

if (mouse_x > x) 
{
    facing_sign = 1;
} 
else if (mouse_x < x)
{
    facing_sign = -1;
}

//Squash & Stretch

image_xscale = facing_sign * squash;
image_yscale = 2 - squash;

//Cooldown

if (bite_cd > 0)
{
	bite_cd -= 1;
}

//Bite

if ((mouse_check_button_pressed(mb_left) || rush_timer > 0) && bite_cd <= 0)
{
	var _max_range = bite_range;	
	var _dist =  min(point_distance(x, y, mouse_x, mouse_y), _max_range);
	
	var _bite_x = x + lengthdir_x(_dist, aim_dir);
	var _bite_y = y + lengthdir_y(_dist, aim_dir);
	
	var _bite = instance_create_layer(_bite_x, _bite_y, "Instances", obj_bite);
	
	squash = 1.3;

	if (rush_timer > 0)
	{
		_bite.image_xscale = bite_scale * 2;
		_bite.image_yscale = bite_scale * 2;
		audio_play_sound(snd_bite_sugar, 1, false);
	} 
	else 
	{
		_bite.image_xscale = bite_scale;
		_bite.image_yscale = bite_scale;
		
		audio_play_sound(snd_bite, 1, false);
	}
	bite_cd = bite_cd_max;
}

squash = lerp(squash, 1, 0.2);

//Damage Cooldown

if (damage_cooldown > 0)
{
    damage_cooldown -= 1;
	image_alpha = 1;
}

//Combo

if (combo_timer > 0)
{
    combo_timer--;
}
else
{
    combo = 0;
}

//Die

if (hp <= 0)
{
	audio_play_sound(snd_lose, 1, false);
	end_run(1);
}

