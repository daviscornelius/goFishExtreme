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
	if target.object_index == ObjCard
	{
		var targetId = ds_list_find_index(global.currentDeck, target.id)
		if target.cardType == 4
		{
			show_debug_message(string(2 / piop))
		}
		if instance_exists(global.currentDeck[| targetId])
		{
			instance_destroy(global.currentDeck[| targetId])
		}
		ds_list_delete(global.currentDeck, targetId)
	}
	else if target.object_index == ObjDrawCards
	{
		var card = instance_create_layer(target.x, target.y, "Instances", ObjCard, {cardType: target.cardType})
		ds_list_add(global.currentDeck, card)
		instance_destroy(target)
	}
}