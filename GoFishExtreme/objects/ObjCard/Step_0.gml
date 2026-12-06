cardId = ds_list_find_index(global.currentDeck, id)
if cardId == -1
{
	show_debug_message("CARD " + string(id) + " COULD NOT BE FOUND")
}
else
{
	var radius = window_get_width
	var angle = 45*((cardId-(ds_list_size(global.currentDeck)/2-0.5))*2/max(10,ds_list_size(global.currentDeck)))-90
	var targetX = radius*dcos(angle)+ 960*0.5
	var targetY = (radius*dsin(angle)+radius)/2 + 540*0.8
	x += (targetX - x) * 0.9 + offset*dcos(angle)
	y += (targetY - y) * 0.9 + offset*dsin(angle)
	show_debug_message(angle)
	image_angle = (-angle+90)/2+270
}