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
			global.selectedCard = noone
		}
		else
		{
			global.selectedCard = target.id
		}
		
	}
	else if target.object_index == ObjCardTexts
	{
		var buttonPressed = target.buttonId
		if buttonPressed == 2
		{
			var targetId = ds_list_find_index(global.currentDeck, global.selectedCard.id)
			if instance_exists(global.currentDeck[| targetId])
			{
				var currentInstance = instance_create_layer(global.selectedCard.x, global.selectedCard.y, "Discards", ObjDiscards, {cardType: global.selectedCard.cardType, cardId: array_length(global.discard)})
				array_push(global.discard, currentInstance)
				instance_destroy(global.currentDeck[| targetId])
				global.selectedCard = noone
				ds_list_delete(global.currentDeck, targetId)
			}
		}
		else if buttonPressed == 0
		{
			ScrFindCard(global.selectedCard.cardType)
		}
		global.selectedCard = noone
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