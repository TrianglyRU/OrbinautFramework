/// @description Compose Views
if room == rm_startup
{
	return;
}

gpu_set_blendenable(false);

surface_set_target(application_surface);

FOR_EACH_VISIBLE_VIEW
{
	draw_surface_part(view_surface_id[_v], CAMERA_HORIZONTAL_BUFFER, 0, view_get_wport(_v) - CAMERA_HORIZONTAL_BUFFER * 2, view_get_hport(_v), view_get_xport(_v), view_get_yport(_v));
}

gpu_set_blendenable(true);

with obj_gui_pause
{
	event_user(0);
}

with obj_gui_save
{
	event_user(0);
}

surface_reset_target();

var _ww = window_get_width();
var _wh = window_get_height();
var _sw = surface_get_width(application_surface);
var _sh = surface_get_height(application_surface);

gpu_set_blendenable(false);

switch global.scale_mode
{
	case SCALE_MODE.STRETCH:
		draw_surface_stretched(application_surface, 0, 0, _ww, _wh);
	break;
	
	case SCALE_MODE.FIT:
		
		var _scale = min(_ww / _sw, _wh / _sh);
		var _x = (_ww - _sw * _scale) * 0.5;
		var _y = (_wh - _sh * _scale) * 0.5;
		
		draw_surface_ext(application_surface, _x, _y, _scale, _scale, 0, draw_colour, 1);
		
	break;
	
	case SCALE_MODE.INTEGER:
	
		var _scale = max(1, floor(min(_ww / _sw, _wh / _sh)));
		var _x = (_ww - _sw * _scale) * 0.5;
		var _y = (_wh - _sh * _scale) * 0.5;
		
		draw_surface_ext(application_surface, _x, _y, _scale, _scale, 0, draw_colour, 1);
		
	break;
}

gpu_set_blendenable(true);