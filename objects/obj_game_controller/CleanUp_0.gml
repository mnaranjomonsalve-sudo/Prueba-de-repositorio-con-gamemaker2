/// Liberar los datos del mundo.

if (owns_world
&& variable_global_exists("world")
&& is_struct(global.world))
{
    scr_world_destroy(global.world);

    global.world = undefined;
}
