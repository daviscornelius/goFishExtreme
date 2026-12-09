function ScrDiscardToDeck(){
	for (var i = 0; i < array_length(global.discard); i++)
	{
		var currentInstance = global.discard[i]
		currentInstance.targetX = 200
		currentInstance.targetY = 350 + (currentInstance.cardId) * 2
		currentInstance.depth = -array_length(global.deck)
		array_push(global.deck, currentInstance)
	}
	global.discard = []
}