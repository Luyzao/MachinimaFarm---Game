var move = false;

if (keyboard_check(ord("W"))) {
    y -= 1;
    move = true;
}
if (keyboard_check(ord("S"))) {
    y += 1;
    move = true;
}

if (keyboard_check(ord("A"))) {
    x -= 1;
    image_xscale = -1;
    move = true;
}
if (keyboard_check(ord("D"))) {
    x += 1;
    image_xscale = 1;
    move = true;
}

if (move) {
    image_speed = 2;
} else {
    image_speed = 0;  
    image_index = 0; 
}
