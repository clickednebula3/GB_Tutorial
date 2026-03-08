//The draw function is could be used as a Step function, but not the other way around

#region Check Boundaries

if (bbox_left < 0) { hspeed = abs(hspeed); }
if (bbox_top < 0) { vspeed = abs(vspeed); }
if (bbox_right > room_width) { hspeed = -abs(hspeed); }
if (bbox_bottom > room_height) { vspeed = -abs(vspeed); y=room_height-(bbox_bottom-y)}

y = clamp(y, 0, room_height);
x = clamp(x, 0, room_width);
image_angle = -x*pi;

#endregion


#region Movement

if (mouse_check_button(mb_left)) {
	speed = 0;
	y = yprevious; x = xprevious;
	draw_arrow(
		x, y, x + (mouse_x-mouse_pos[0])/4, y + (mouse_y-mouse_pos[1])/4,
		sqrt(power(mouse_x-mouse_pos[0], 2)+power(mouse_y-mouse_pos[1], 2))/15
	);
} else {
	if (mouse_check_button_released(mb_left)) {
		hspeed = (mouse_x - mouse_pos[0])/15;
		vspeed = (mouse_y - mouse_pos[1])/15;
	}
	mouse_pos = [mouse_x, mouse_y];
}
speed *= f;

#endregion


#region Check Collisions

if (place_meeting(x+hspeed, y+vspeed, obj_ground)) {
	if (place_meeting(xprevious+2*hspeed, yprevious, obj_ground)) { hspeed *= -1; x = xprevious; }
	if (place_meeting(xprevious, yprevious+2*vspeed, obj_ground)) { vspeed *= -1; y = yprevious; }
}
if (place_meeting(x+hspeed, y, obj_ground)) { hspeed *= -1; x = xprevious; }
if (place_meeting(x, y+vspeed, obj_ground)) { vspeed *= -1; y = yprevious; }

#endregion


#region Restart & Debug Controls

if (keyboard_check(vk_f5)) { room_restart(); }
if (mouse_check_button_pressed(mb_right)) {
	x = lerp(x, mouse_pos[0], 0.5);
	y = lerp(y, mouse_pos[1], 0.5);
}
image_angle -= 15*(keyboard_check_pressed(ord("D"))-keyboard_check_pressed(ord("A")));

#endregion


#region Actually Draw

draw_sprite_ext(sprite_index, 2, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
draw_sprite_ext(sprite_index, 1, x, y-3, image_xscale, image_yscale, image_angle, c_white, image_alpha);
draw_self();
draw_sprite_ext(sprite_index, 3, x, y, image_xscale, image_yscale, 0, c_white, image_alpha);

#endregion
