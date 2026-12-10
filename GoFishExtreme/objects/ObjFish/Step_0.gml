time++

x = targX + sin(time / 50) * 3
y = targY + sin(time / 75) * 5

image_xscale = 1 + ((image_xscale - 1) / 2)
image_yscale = image_xscale