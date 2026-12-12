function ScrFindCard(targetType){
	var list = ds_list_create()
	var filter = instance_number(ObjOppCard)
	for (var i = 0; i < instance_number(ObjOppCard); i++)
	{
		ds_list_add(list, instance_find(ObjOppCard, i))
	}
	var target = ds_list_create()
	for (var i = 0; i < filter; i++)
	{
		var currentInstance = list[| i]
		if (currentInstance.cardType == targetType)
		{
			ds_list_add(target, currentInstance);
		}
	}
	ds_list_destroy(list)
	if !ds_list_empty(target)
	{
		for (var i = 0; i < ds_list_size(target); i++)
		{
			with (ds_list_find_value(target, i))
			{
				var card = instance_create_layer(x, y, "Instances", ObjCard, {cardType: cardType})
				ds_list_add(global.currentDeck, card)
				ds_list_delete(global.oppDeck, ds_list_find_index(global.oppDeck, self.id))
				instance_destroy()	
			}
		}
	}
}