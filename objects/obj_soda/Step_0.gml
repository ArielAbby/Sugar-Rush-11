//Movement 

var dis_to_player = point_distance(x, y, obj_player.x, obj_player.y);

if (dis_to_player > 250)
{
	xmove = lengthdir_x(walk_spd, dis_to_player);
	ymove = lengthdir_y(walk_spd, dis_to_player);

	x += xmove;
	y += ymove;
}

