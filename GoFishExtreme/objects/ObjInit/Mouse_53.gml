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
		if instance_exists(global.currentDeck[| targetId]) && target == global.selectedCard
		{
			//array_push(global.deck, target.cardType)
			var currentInstance = instance_create_layer(target.x, target.y, "Discards", ObjDiscards, {cardType: target.cardType, cardId: array_length(global.discard)})
			array_push(global.discard, currentInstance)
			instance_destroy(global.currentDeck[| targetId])
			global.selectedCard = noone
			ds_list_delete(global.currentDeck, targetId)
		}
		else
		{
			global.selectedCard = target.id
		}
		show_debug_message(string(global.selectedCard))
		
	}
	else 
	{	
		global.selectedCard = noone
		
		if target.object_index == ObjOppCard
		{
			with (target)
			{
				if flipped
				{
					flipped = false	
					sprite_index = SprBack
					image_index = 0
				}
				else
				{
					flipped = true
					sprite_index = SprCards
					image_index = cardType
				
				}
			}
		}
	}
}
else {global.selectedCard = noone}