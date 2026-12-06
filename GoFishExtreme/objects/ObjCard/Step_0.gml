cardId = ds_list_find_index(global.currentDeck, id)
if cardId == -1
{
	show_debug_message("CARD " + id + " COULD NOT BE FOUND")
}
else
{
	var radius = window_get_width
	var angle = 45*((cardId-(ds_list_size(global.currentDeck)/2-0.5))*2/max(10,ds_list_size(global.currentDeck)))-90
	var targetX = radius*dcos(angle)+window_get_width()*0.5
	var targetY = (radius*dsin(angle)+radius)/2+window_get_height()*0.5
	x += (targetX - x) * 0.9
	y += (targetY - y) * 0.9
	show_debug_message(angle)
	image_angle = (-angle+90)/2+270
}