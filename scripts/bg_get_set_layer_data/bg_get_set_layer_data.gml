/// @self
/// @description			Returns the parallax data of a background layer. The struct is returned by reference, so changing its fields also changes the layer's parallax settings.
/// @param {String} _layer	The name of the background layer to get the data for.
/// @returns {Struct|Undefined}
function bg_get_set_layer_data(_layer)
{
	return obj_game.bg_data[? _layer];
}