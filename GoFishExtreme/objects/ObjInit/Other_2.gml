global.currentDeck = ds_list_create()
for (var i = 0; i < 0; i++)
{
	var card = instance_create_layer(0, 0, "Instances", ObjCard)
	ds_list_add(global.currentDeck, card)
}

window_enable_borderless_fullscreen(true);

display_reset(0, true);