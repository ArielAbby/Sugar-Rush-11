//Effect camera

// Camera
var cam = view_camera[0];

//View Size
var view_w = camera_get_view_width(cam);
var view_h = camera_get_view_height(cam);

// Obj Player
var target_x = obj_player.x - view_w / 2;
var target_y = obj_player.y - view_h / 2;

//Limit Room
target_x = clamp(target_x, 0, max(0, room_width - view_w));
target_y = clamp(target_y, 0, max(0, room_height - view_h));

//Camera Position
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);

//Movement Smooth
var final_x = lerp(cam_x, target_x, 0.15);
var final_y = lerp(cam_y, target_y, 0.15);

//screenshake
final_x += random_range(-shake, shake);
final_y += random_range(-shake, shake);

camera_set_view_pos(cam, final_x, final_y);
	
shake *= 0.9;

if (shake < 0.5) {
    shake = 0;
}

//Freze

if (hitstop > 0)
{
    hitstop -= 1;
}