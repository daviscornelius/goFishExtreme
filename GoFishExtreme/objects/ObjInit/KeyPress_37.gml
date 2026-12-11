var list = ds_list_create()
var filter = instance_number(ObjDrawCards)
for (var i = 0; i < instance_number(ObjDrawCards); i++)
{
	ds_list_add(list, instance_find(ObjDrawCards, i))
}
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
	var card = instance_create_layer(target.x, target.y, "Instances", ObjCard, {cardType: target.cardType})
	ds_list_add(global.currentDeck, card)
	show_debug_message(string(array_get_index(global.deck, target)))
	instance_destroy(target)
	array_delete(global.deck, array_get_index(global.deck, target), 1)
}