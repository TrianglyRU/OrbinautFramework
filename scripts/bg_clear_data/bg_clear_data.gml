/// @self
/// @description Clears all background data.
function bg_clear_data()
{
	ds_map_clear(obj_game.bg_data);
	surface_free(obj_game.bg_helper_surface);
	
	obj_game.bg_helper_surface = -1;
	obj_game.bg_prev_shader = -1;
	
	obj_game.bg_distance_x = 0;
	obj_game.bg_distance_y = 0;
	obj_game.bg_scroll_x = 0;
	obj_game.bg_scroll_y = 0;
}