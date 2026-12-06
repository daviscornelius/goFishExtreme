cardId = ds_list_find_index(global.currentDeck, id)
if cardId == -1
{
	show_debug_message("CARD " + id + " COULD NOT BE FOUND")
}
else
{
	var radius = 100
	var angle = 10*((cardId-(ds_list_size(global.currentDeck)/2-0.5))*2/ds_list_size(global.currentDeck))
	var targetX = radius*dcos(angle)+display_get_width()*0.5
	var targetY = radius*dsin(angle)+display_get_gui_height()*0.8+radius
	x += (targetX - x) * 0.9
	y += (targetY - y) * 0.9
}