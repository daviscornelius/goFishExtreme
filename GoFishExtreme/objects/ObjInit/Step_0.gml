//	if position_meeting(mouse_x + offset*dcos(angle), mouse_y + offset*dsin(angle), id) && 0 == 1
//	{
//		offset = 25
	//}
	//else
	//{
	//	offset = max(0, 25-point_distance(x, y, mouse_x, mouse_y)/4)
	//}
var list = ds_list_create()
var filter = instance_position_list(mouse_x, mouse_y, all, list, false)
var target = noone
var targetDepth = infinity
for (var i = 0; i < filter; i++)
{
	var currentInstance = list[| i]
	if (currentInstance.depth < targetDepth)
	{
		targetDepth = currentInstance.depth
		target = currentInstance
	}
}
ds_list_destroy(list)
if target != noone
{
	var targetId = ds_list_find_index(global.currentDeck, target.id)
	for (var i = 0; i < ds_list_size(global.currentDeck); i++)
	{
		var currentInstance = global.currentDeck[| i]
		currentInstance.offset = max(0, 25-point_distance(currentInstance.x, currentInstance.y, mouse_x, mouse_y)/4)
	}
	if instance_exists(global.currentDeck[| targetId])
	{
		global.currentDeck[| targetId].offset = 25
	}
}