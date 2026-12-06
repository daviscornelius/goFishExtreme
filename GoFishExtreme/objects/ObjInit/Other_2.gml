global.currentDeck = ds_list_create()
for (var i = 0; i < 50; i++)
{
	instance_create_layer(0, 0, "DrawCards", ObjDrawCards)
}

window_enable_borderless_fullscreen(true);

display_reset(0, true);