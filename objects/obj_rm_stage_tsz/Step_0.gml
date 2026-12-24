// Inherit the parent event
event_inherited();

if obj_game.state != GAME_STATE.STOP_ALL
{
	if FRAME_COUNTER % 6 == 0
	{
		pal_set_index(PALETTE_MAP_LEVEL, [7], irandom_range(1, 3));
	}
	
	bg_get_set_layer_data("Water_Surface").scale_target_y = obj_water.y;
}