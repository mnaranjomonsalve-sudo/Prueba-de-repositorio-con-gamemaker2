#region Funciones scr_world_* de la reprecentacion
/// @function scr_world_get_draw_origin(world, room_width, room_height)
/// @description Calcula dónde debe dibujarse el terreno para centrarlo.

function scr_world_get_draw_origin(_world, _room_width, _room_height)
{
    var _bounds_width = _world.max_x - _world.min_x + 1;
    var _bounds_height = _world.max_y - _world.min_y + 1;

    var _origin_x = floor(
        (_room_width - _bounds_width * _world.cell_size) * 0.5
    ) - _world.min_x * _world.cell_size;

    var _origin_y = floor(
        (_room_height - _bounds_height * _world.cell_size) * 0.5
    ) - _world.min_y * _world.cell_size;

    return
    {
        x: _origin_x,
        y: _origin_y
    };
}


/// @function scr_world_draw(world, room_width, room_height)
/// @description Dibuja únicamente las casillas compradas.

function scr_world_draw(_world, _room_width, _room_height)
{
    var _origin = scr_world_get_draw_origin(
        _world,
        _room_width,
        _room_height
    );

    var _cell_size = _world.cell_size;

    var _color_fill = make_color_rgb(58, 66, 70);
    var _color_border = make_color_rgb(105, 119, 122);

    for (var _x = _world.min_x; _x <= _world.max_x; _x++)
    {
        for (var _y = _world.min_y; _y <= _world.max_y; _y++)
        {
            // Ignorar las casillas que no pertenecen al terreno.
            if (_world.owned_grid[# _x, _y] == 0)
            {
                continue;
            }

            // Convertir coordenadas de cuadrícula a coordenadas de habitación.
            var _left = _origin.x + _x * _cell_size;
            var _top = _origin.y + _y * _cell_size;

            // Dibujar superficie.
            draw_set_color(_color_fill);

            draw_rectangle(
                _left,
                _top,
                _left + _cell_size - 1,
                _top + _cell_size - 1,
                false
            );

            // Dibujar borde.
            draw_set_color(_color_border);

            draw_rectangle(
                _left,
                _top,
                _left + _cell_size - 1,
                _top + _cell_size - 1,
                true
            );
        }
    }

    // Restaurar el color de dibujo.
    draw_set_color(c_white);
}
#endregion