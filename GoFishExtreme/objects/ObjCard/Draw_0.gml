if global.selectedCard == self.id
{
		draw_sprite_ext(sprite_index, image_index, x + 50*dcos(angle), y + 50*dsin(angle), image_xscale, image_yscale, image_angle, image_blend, image_alpha)	
}
else
{
		draw_sprite_ext(sprite_index, image_index, x + offset*dcos(angle), y + offset*dsin(angle), image_xscale, image_yscale, image_angle, image_blend, image_alpha)
}
//hi