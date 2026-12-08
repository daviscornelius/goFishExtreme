cardId = ds_list_find_index(global.oppDeck, id)
if cardId == -1
{
	show_debug_message("CARD " + string(id) + " COULD NOT BE FOUND")
}
else
{
	var radius = window_get_width
	var angle = 45*((cardId-(ds_list_size(global.oppDeck)/2-0.5))*2/max(10,ds_list_size(global.oppDeck)))-90
	var targetX = radius*dcos(angle)+ 960*0.5
	var targetY = (radius*dsin(angle)+radius)/2 + 120*0.8
	x += (targetX - x) * 0.9
	y += (targetY - y) * 0.9 
	image_angle = (-angle+90)/2+270
}


repeat (7)
{
	var card = instance_create_layer(0, 0, "Instances", ObjOppCard, {cardType: global.deck[0], cardId: array_length(global.deck)})
	ds_list_add(global.oppDeck, card)	
	array_delete(global.deck, 0, 1)
}
global.oppDeck = ds_list_create()