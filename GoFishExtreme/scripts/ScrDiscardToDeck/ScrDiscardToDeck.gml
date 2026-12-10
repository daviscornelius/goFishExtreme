function ScrDiscardToDeck(){
	for (var i = 0; i < array_length(global.discard); i++)
	{
		var currentInstance = global.discard[i]
		currentInstance.targetX = 200
		currentInstance.targetY = 350
		array_push(global.deck, currentInstance)
		currentInstance.cardId = array_length(global.deck)
	}
	array_foreach(global.deck, function(v, i)
	{
		show_debug_message("{0}: {1}", i, v)
	})
	show_debug_message(array_length(global.deck))
	global.discard = []
}