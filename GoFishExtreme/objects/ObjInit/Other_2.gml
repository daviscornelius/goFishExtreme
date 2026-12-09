randomise()

global.currentDeck = ds_list_create()
global.deck = array_create(0)
global.oppDeck = ds_list_create()
global.discard = array_create(0)


for (var i = 0; i < 5; i++)
{
	array_push(global.deck, i, i, i, i)
}
show_debug_message(string(global.deck))
global.deck = array_shuffle(global.deck)
show_debug_message(string(global.deck))

for (var i = 0; i < 20; i++)
{
	instance_create_layer(0, 0, "DrawCards", ObjDrawCards, {cardId: i, cardType: global.deck[0]})
	array_delete(global.deck, 0, 1)
}

window_enable_borderless_fullscreen(true)

display_reset(0, true)

