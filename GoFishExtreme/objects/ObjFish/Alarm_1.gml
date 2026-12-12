//tries to take a card

var numOfTypes = array_create(20)
for (var i = 0; i < ds_list_size(global.oppDeck); i++)
{
	numOfTypes[ds_list_find_value(global.oppDeck, i).cardType]++
}
var maxamt = 5
var target = 0
for (var i = 0; i < 20; i++)
{
	if numOfTypes[i] <= maxamt && numOfTypes[i] != 0
	{
		maxamt = numOfTypes[i]
		target = i
	}
}

ScrFindCard(target, ObjOppCard, ObjCard, global.oppDeck, global.currentDeck)

global.yourTurn = true
image_index = 0
image_xscale = 1.2
image_yscale = 1.2
// more will be done 