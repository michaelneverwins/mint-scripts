#!/bin/bash
# I like the color gradient option for Cinnamon's desktop background. However,
# there does not appear to be any solid/gradient-color equivalent to the image
# background slideshow option, and any given color gradient will tend to get
# "old" even more quickly than a given background image, so I wanted to be able
# to rotate color gradients without opening the graphical backgrounds menu. It
# would probably be easy to set up this script to run periodically, but I plan
# to assign it to a keyboard shortcut just to run it whenever I feel like it.
# The selection of colors here is from the bottom row of Cinnamon's background
# menu's color picker (which is the darkest row).
COLORS=(
	'#1a1a5f5fb4b4'
	'#2626a2a26969'
	'#e5e5a5a50a0a'
	'#c6c646460000'
	'#a5a51d1d2d2d'
	'#616135358383'
	'#636345452c2c'
	'#9a9a99999696'
	'#000000000000'
)
current_top_color=$(
	gsettings get org.cinnamon.desktop.background primary-color \
	| tr -d "'"  # It prints out with literal single quotes.
)
current_bottom_color=$(
	gsettings get org.cinnamon.desktop.background secondary-color \
	| tr -d "'"  # It prints out with literal single quotes.
)
top_color=${COLORS[$((${RANDOM} % ${#COLORS[@]}))]}
bottom_color=${COLORS[$((${RANDOM} % ${#COLORS[@]}))]}
# Efficiency be damned; I just want to guarantee at least one new color and
# this works. Yes, this will cause an infinite loop if the COLORS array has
# only one color in it. Don't do that.
while [[
	${top_color} == ${current_top_color}
	&& ${bottom_color} == ${current_bottom_color}
	|| ${top_color} == ${bottom_color}
]]
do
	top_color=${COLORS[$((${RANDOM} % ${#COLORS[@]}))]}
	bottom_color=${COLORS[$((${RANDOM} % ${#COLORS[@]}))]}
done
gsettings set org.cinnamon.desktop.background picture-options none
gsettings set org.cinnamon.desktop.background color-shading-type vertical
gsettings set org.cinnamon.desktop.background primary-color ${top_color}
gsettings set org.cinnamon.desktop.background secondary-color ${bottom_color}
