#region Funciones scr_world_* de la logica
function scr_world_create(_max_size, _initial_size, _cell_size)
{
    // Validar parámetros.
    if (_max_size <= 0 or _initial_size <= 0 or _initial_size > _max_size or _cell_size <= 0){
		
        show_error("Error: parámetros inválidos al crear el mundo.", true);
        return undefined;
		
    }

    // Crear las tres cuadrículas.
    var _owned_grid = ds_grid_create(_max_size, _max_size); // casillas compradas
    var _structure_grid = ds_grid_create(_max_size, _max_size); // maquinas
    var _item_grid = ds_grid_create(_max_size, _max_size); // objetos
	var _cable_grid = ds_grid_create(_max_size, _max_size); // Crear cuadrícula de cables

    // Inicializar los valores.
    // 0  = casilla no comprada.
    // 1  = casilla comprada.
    // -1 = ninguna estructura u objeto.
    ds_grid_clear(_owned_grid, 0);
    ds_grid_clear(_structure_grid, -1);
    ds_grid_clear(_item_grid, -1);
	ds_grid_clear(_cable_grid, 0);

    // Centrar el terreno inicial en la cuadrícula lógica.
    var _start = floor((_max_size - _initial_size) * 0.5);

    // Comprar las casillas iniciales.
    for (var _x = 0; _x < _initial_size; _x++)
    {
        for (var _y = 0; _y < _initial_size; _y++)
        {
            var _grid_x = _start + _x;
            var _grid_y = _start + _y;

            _owned_grid[# _grid_x, _grid_y] = 1;
        }
    }

    // Construir el objeto que representa el mundo.
    var _world =
    {
        max_size: _max_size,
        cell_size: _cell_size,

        owned_grid: _owned_grid,
        structure_grid: _structure_grid,
        item_grid: _item_grid,
		cable_grid: _cable_grid,

        // Límites actuales del terreno.
        min_x: _start,
        min_y: _start,
        max_x: _start + _initial_size - 1,
        max_y: _start + _initial_size - 1
    };

    return _world;
}


/// @function scr_world_destroy(world)
/// @description Libera las estructuras de datos del mundo.

function scr_world_destroy(_world)
{
    if (ds_exists(_world.owned_grid, ds_type_grid))
    {
        ds_grid_destroy(_world.owned_grid);
    }

    if (ds_exists(_world.structure_grid, ds_type_grid))
    {
        ds_grid_destroy(_world.structure_grid);
    }

    if (ds_exists(_world.item_grid, ds_type_grid))
    {
        ds_grid_destroy(_world.item_grid);
    }
}


/// @function scr_world_is_inside(world, x, y)
/// @description Comprueba si una coordenada está dentro de la cuadrícula lógica.

function scr_world_is_inside(_world, _x, _y)
{
    return (
        _x >= 0
        and _y >= 0
        and _x < _world.max_size
        and _y < _world.max_size
    );
}


/// @function scr_world_is_owned(world, x, y)
/// @description Comprueba si una casilla pertenece al jugador.

function scr_world_is_owned(_world, _x, _y)
{
    if (!scr_world_is_inside(_world, _x, _y))
    {
        return false;
    }

    return (_world.owned_grid[# _x, _y] == 1);
}
#endregion