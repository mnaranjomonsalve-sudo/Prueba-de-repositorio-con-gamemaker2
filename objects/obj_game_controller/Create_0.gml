/// Controlador principal del juego.

// Indica si esta instancia es responsable de liberar el mundo.
owns_world = false;

// Evitar controladores duplicados.
if (instance_number(obj_game_controller) > 1)
{
    instance_destroy();
    exit;
}

// Crear el mundo.
global.world = scr_world_create(
    100, // Tamaño máximo de la cuadrícula.
    8,   // Tamaño inicial del terreno.
    64   // Tamaño visual de cada casilla.
);

owns_world = true;