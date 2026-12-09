x += (targetX - x) * 0.2
y += (targetY - y) * 0.2
image_angle += angle_difference(targetRot, image_angle) * 0.2

if (array_contains(global.deck, id) && abs(x - targetX) < 1 && abs(y - targetY) < 1)
{
	var currentInstance = instance_create_layer(x, y, "DrawCards", ObjDrawCards, {cardType: cardType, cardId: array_length(global.deck)})
	array_push(global.deck, currentInstance)
	instance_destroy()
}