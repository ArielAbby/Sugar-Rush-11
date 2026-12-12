//Spawn

var roll = irandom(99);

var ice_chance = 0;
var gummy_chance = 0;
var soda_chance = 0;

if (progress >= 0.15) 
{
    ice_chance = clamp((progress - 0.15) * 50, 0, 20);
}

if (progress >= 0.25) 
{
    gummy_chance = clamp((progress - 0.25) * 50, 0, 20);
}

if (progress >= 0.35) 
{
    soda_chance = clamp((progress - 0.35) * 40, 0, 20);
}

if (roll < soda_chance) 
{
    spawn_enemy(obj_soda);
}

else if (roll < soda_chance + gummy_chance) 
{

var leader = spawn_enemy(obj_gummy);

if (instance_exists(leader)) {

    var amount = irandom_range(4, 7);

    repeat (amount) 
	{
        instance_create_layer(leader.x + random_range(-20, 20),leader.y + random_range(-20, 20),"Instances",obj_gummy);
    }
}

    
}
else if (roll < soda_chance + gummy_chance + ice_chance) 
{

    spawn_enemy(obj_icecream);
}
else 
{
    spawn_enemy(obj_donut);
}

alarm[0] = spawn_delay;