global.currentDeck = ds_list_create()
for (var i = 0; i < 50; i++)
{
	var card = instance_create_layer(0, 0, "Instances", ObjCard)
	ds_list_add(global.currentDeck, card)
}