// Find objects to sync
var _white_list = 
[
	obj_ring,
	obj_item_box,
	obj_spring_h_yellow,
	obj_spring_v_yellow,
	obj_spring_d_yellow
];

for (var _i = 0; _i < array_length(_white_list); _i++)
{
	collision_rectangle_list(bbox_left, bbox_top - SYNC_SEARCH_TOLERANCE, bbox_right - 1, bbox_bottom - 1, _white_list[_i], false, true, synced_objects, false);
}

// Update position on load
event_perform(ev_step, ev_step_normal);