/// @description Cleanup
if room == rm_startup
{
	return;
}

// AUDIO

audio_stop_all();

for (var _i = 0; _i < AUDIO_CHANNEL_COUNT; _i++)
{
	audio_emitter_free(audio_emitter_bgm[_i]);
}

audio_emitter_free(audio_emitter_sfx);

// BACKGROUND

ds_map_destroy(bg_data);
surface_free(bg_helper_surface);

// CULLING

ds_list_destroy(stopped_objects);

// DEFORMATION

ds_list_destroy(deformations_data);

// INPUT

ds_list_destroy(input_down);
ds_list_destroy(input_press);

// PALETTE

ds_map_destroy(palette_maps);

// RENDERER

FOR_EACH_VIEW
{
	surface_free(view_surface_id[_v]);
	camera_destroy(view_camera[_v]);
}