if global.selectedCard == noone
{
	x = -999
	y = -999
}
else
{
	if buttonId == 0
	{
		x = global.selectedCard.x - 150	
	}
	else
	{
		x = global.selectedCard.x + 150	
	}
	y = global.selectedCard.y - 150
}