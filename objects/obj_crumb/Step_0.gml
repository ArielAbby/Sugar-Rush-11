image_alpha -= 0.04;

//Rainbow

if (rainbow)
{
	var _hue = (current_time * 0.5) % 255;
    image_blend = make_colour_hsv(_hue, 200, 255);
}