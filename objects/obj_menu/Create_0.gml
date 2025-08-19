escala = 0.5;
inventario = true;

comeco_x = 0 * escala;
comeco_y = 0 * escala;

slot_h = 8;
slot_v = 1;
total_slots = slot_h * slot_v;

tamanho_slot = 26 * escala;
buffer = 4 * escala;

inventario_l = sprite_get_width(spr_inventario) * escala;
inventario_a = sprite_get_height(spr_inventario) * escala;

slot_selecionado = 0;

enum Frutas{
	Laranja,
	Altura
}

enum Infos{
	Item,
	Quantidade,
	Altura
}

grid_items = ds_grid_create(Infos.Altura,total_slots);
ds_grid_set_region(grid_items,0,0,1,total_slots - 1,-1);

grid_items[# Infos.Item, 0] = Frutas.Laranja;
grid_items[# Infos.Quantidade, 0] = 2;







