if global.selectedCard == noone || !global.yourTurn
{
	vis = false
	x = -999
	y = -999
}
else
{
	if !vis
	{
		vis = true
		x = global.selectedCard.x
		y = global.selectedCard.y
	}
	y -= (y - (global.selectedCard.y - 150)) * 0.1
	x -= (x - (global.selectedCard.x - 100 * (buttonId - 1))) * 0.2
}