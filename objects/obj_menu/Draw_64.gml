var _guil = display_get_gui_width();
var _guia = display_get_gui_height();

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);



if inventario == true {
	
	var _invx = _guil/2 - inventario_l/2;
	var _invy = _guia/1.1 - inventario_a/2;
	
	draw_sprite_ext(spr_inventario , 0 ,_invx ,  _invy , escala ,escala , 0 , c_white , 1);
	
	var ix = 0;
	var iy = 0;
	for (var i = 0; i < total_slots; i++) {
		var _slotsx = _invx + comeco_x + ((tamanho_slot + buffer) * ix);
		var _slotsy = _invy + comeco_x + ((tamanho_slot + buffer) * iy);
		

		if slot_selecionado == i {
			draw_sprite_ext(spr_item_inventario, 0, _slotsx, _slotsy, escala, escala, 0, c_white, 1);
		}
		
		if grid_items[# Infos.Item,i] != -1{
			draw_sprite_ext(items, grid_items[# 0,i], _slotsx, _slotsy, escala,escala,0,c_white,1);
			
			var qtd = string(grid_items[# Infos.Quantidade, i]);
		    draw_set_color(c_white);
		    draw_set_halign(fa_center);
		    draw_set_valign(fa_bottom);
			draw_set_font(fnt_qtd);
		    draw_text(_slotsx + tamanho_slot - 1, _slotsy + tamanho_slot + 2, qtd);
			
			}
		
		ix++;
		if ix > slot_h {
			ix = 0;
			iy++;
		}
	}
}

if keyboard_check_pressed(ord("1")) slot_selecionado = 0;
if keyboard_check_pressed(ord("2")) slot_selecionado = 1;
if keyboard_check_pressed(ord("3")) slot_selecionado = 2;
if keyboard_check_pressed(ord("4")) slot_selecionado = 3;
if keyboard_check_pressed(ord("5")) slot_selecionado = 4;
if keyboard_check_pressed(ord("6")) slot_selecionado = 5;
if keyboard_check_pressed(ord("7")) slot_selecionado = 6;
if keyboard_check_pressed(ord("8")) slot_selecionado = 7;

if mouse_wheel_up() {
    if slot_selecionado > 0 slot_selecionado -= 1;
}
if mouse_wheel_down() {
   if slot_selecionado < 7 slot_selecionado += 1;
}