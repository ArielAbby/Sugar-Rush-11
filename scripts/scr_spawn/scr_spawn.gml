function spawn_enemy(_enemy_obj)
{
//Variables

var _cam = view_camera[0];

var _view_x = camera_get_view_x(_cam);
var _view_y = camera_get_view_y(_cam);

var _view_w = camera_get_view_width(_cam);
var _view_h = camera_get_view_height(_cam);

var _side = irandom(3);

var _x_spawn = 0;
var _y_spawn = 0;


//Spawn

if (game_state <= 0)
{
	switch (_side)
	{
		//Up
		case 0:
		_x_spawn = random_range(_view_x, _view_x + _view_w);
		_y_spawn = _view_y - 32;
		
		break;
		
		//Down
		case 1:
		_x_spawn = random_range(_view_x, _view_x + _view_w);
		_y_spawn = _view_y + _view_h + 32;
		
		break;
		
		//Left
		case 2:
		_x_spawn = _view_x - 32;
		_y_spawn = random_range(_view_y, _view_y+ _view_h);
		
		break;
		
		//Right
		case 3:
		_x_spawn = _view_x + _view_w + 32;
		_y_spawn = random_range(_view_y, _view_y+ _view_h);
		
		break;
	}
	var enemy = instance_create_layer(_x_spawn, _y_spawn, "Instances", _enemy_obj);	
	return enemy;
}
}