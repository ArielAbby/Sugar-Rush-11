//Bite

if (other.boss_state == 0 || other.boss_state == 4)
{
	//No Damage
	 exit;
}

if (!hit_boss)
{
	var _bite_damage = 1;
	
	if (obj_player.rush_timer > 0) 
	{
        _bite_damage *= other.rush_resist;
		other.flash_colour = c_aqua;
		obj_game.shake = 1;
    }
	else 
	{
		other.flash_colour = c_red;
        obj_game.shake = 4;
    }
	
	other.boss_hp -= _bite_damage;
	other.hit_flash = 4;
	hit_boss = true;
	obj_game.shake = 4
	
	repeat (8)
{
    var _crumb = instance_create_layer(other.x, other.y, "Instances", obj_crumb);
    _crumb.image_blend = other.crumb_colour;
}
}