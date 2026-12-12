 //Bubbles
 
 var bubble = instance_create_layer(x, y, "Instances", obj_bubble);
 
 bubble.direction = point_direction(x, y, obj_player.x, obj_player.y);

 bubble.speed = 5;
 
 alarm[0] = 90;