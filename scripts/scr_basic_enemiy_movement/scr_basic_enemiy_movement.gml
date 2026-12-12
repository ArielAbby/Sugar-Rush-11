

function enemiy_movement()
{

var dir_to_player = point_direction(x, y, obj_player.x, obj_player.y);

xmove = lengthdir_x(walk_spd, dir_to_player);
ymove = lengthdir_y(walk_spd, dir_to_player);

x += xmove;
y += ymove;
}