if global.selectedCard == noone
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
	image_index = global.selectedCard.cardType
	y -= (y - (global.selectedCard.y - 100)) * 0.1
	x -= (x - global.selectedCard.x) * 0.2
}