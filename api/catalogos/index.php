<?php
require_once __DIR__ . '/../../core/auth.php';

// Catálogos simples: tabla, campos editables (largo máximo; 0 = id de otra tabla), orden y qué los usa.
// "padres": tabla donde debe existir cada id; "opcionales": ids que pueden venir vacíos
const CATALOGOS = [
    'facultades' => [
        'tabla' => 'facultades',
        'campos' => ['facultad' => 100, 'siglas' => 20],
        'orden' => 'facultad',
        'en_uso' => 'SELECT COUNT(*) FROM carreras WHERE facultad_id = ?',
    ],
    'carreras' => [
        'tabla' => 'carreras',
        'campos' => ['carrera' => 100, 'facultad_id' => 0],
        'padres' => ['facultad_id' => 'facultades'],
        'orden' => 'carrera',
        'en_uso' => 'SELECT COUNT(*) FROM tet WHERE id_carrera = ?',
    ],
    // Líneas de investigación: matriz → ámbito → potencial → operativa (los trabajos usan la operativa)
    'matrices' => [
        'tabla' => 'lineas_matrices',
        'campos' => ['nombre' => 150],
        'orden' => 'id',
        'en_uso' => 'SELECT (SELECT COUNT(*) FROM lineas_ambitos WHERE matriz_id = ?) + (SELECT COUNT(*) FROM lineas_potenciales WHERE matriz_id = ?)',
    ],
    'ambitos' => [
        'tabla' => 'lineas_ambitos',
        'campos' => ['matriz_id' => 0, 'nombre' => 100],
        'padres' => ['matriz_id' => 'lineas_matrices'],
        'orden' => 'matriz_id, id',
        'en_uso' => 'SELECT COUNT(*) FROM lineas_potenciales WHERE ambito_id = ?',
    ],
    'potenciales' => [
        'tabla' => 'lineas_potenciales',
        'campos' => ['matriz_id' => 0, 'ambito_id' => 0, 'nombre' => 255],
        'padres' => ['matriz_id' => 'lineas_matrices', 'ambito_id' => 'lineas_ambitos'],
        'opcionales' => ['ambito_id'],
        'orden' => 'matriz_id, id',
        'en_uso' => 'SELECT COUNT(*) FROM lineas_operativas WHERE potencial_id = ?',
    ],
    'operativas' => [
        'tabla' => 'lineas_operativas',
        'campos' => ['potencial_id' => 0, 'nombre' => 255],
        'padres' => ['potencial_id' => 'lineas_potenciales'],
        'orden' => 'potencial_id, id',
        'en_uso' => 'SELECT COUNT(*) FROM tet_lineas WHERE linea_id = ?',
    ],
    // Los roles están atados a CONFIG['rol_facultad']: solo lectura
    'roles' => ['tabla' => 'roles', 'campos' => [], 'orden' => 'id', 'en_uso' => null],
];

$cat = CATALOGOS[$_GET['tipo'] ?? ''] ?? json(['error' => 'Catálogo no válido'], 404);
$tabla = $cat['tabla'];

function datosCatalogo(array $cat): array
{
    $d = body();
    $opcionales = $cat['opcionales'] ?? [];
    requireFields($d, array_diff(array_keys($cat['campos']), $opcionales));
    $valores = [];
    foreach ($cat['campos'] as $campo => $max) {
        if (in_array($campo, $opcionales, true) && empty($d[$campo])) {
            $valores[$campo] = null;
            continue;
        }
        if ($max === 0) {
            $valores[$campo] = filter_var($d[$campo], FILTER_VALIDATE_INT) ?: json(['error' => "\"$campo\" inválido"], 400);
            continue;
        }
        $valores[$campo] = trim($d[$campo]);
        if ($valores[$campo] === '' || mb_strlen($valores[$campo]) > $max) {
            json(['error' => "\"$campo\" es obligatorio y admite máximo $max caracteres"], 400);
        }
    }
    // Los nombres de tabla vienen de CATALOGOS, nunca del cliente
    foreach ($cat['padres'] ?? [] as $campo => $tablaPadre) {
        if ($valores[$campo] === null) {
            continue;
        }
        $st = db()->prepare("SELECT 1 FROM $tablaPadre WHERE id = ?");
        $st->execute([$valores[$campo]]);
        $st->fetchColumn() ?: json(['error' => "\"$campo\" no existe"], 400);
    }
    // El ámbito elegido para una línea potencial debe ser de la misma línea matriz
    if (isset($valores['ambito_id'], $valores['matriz_id'])) {
        $st = db()->prepare('SELECT 1 FROM lineas_ambitos WHERE id = ? AND matriz_id = ?');
        $st->execute([$valores['ambito_id'], $valores['matriz_id']]);
        $st->fetchColumn() ?: json(['error' => 'El ámbito no pertenece a esa línea matriz'], 400);
    }
    return $valores;
}

function existe(string $tabla, int $id): void
{
    $st = db()->prepare("SELECT 1 FROM $tabla WHERE id = ?");
    $st->execute([$id]);
    $st->fetchColumn() ?: json(['error' => 'Registro no encontrado'], 404);
}

$metodo = $_SERVER['REQUEST_METHOD'];
if ($metodo !== 'GET') {
    requireAdmin();
    if (!$cat['campos']) {
        json(['error' => 'Este catálogo es de solo lectura'], 405);
    }
}

switch ($metodo) {
    case 'GET':
        if ($tabla === 'carreras' && ($facultad = filter_var($_GET['facultad_id'] ?? null, FILTER_VALIDATE_INT))) {
            $st = db()->prepare('SELECT * FROM carreras WHERE facultad_id = ? ORDER BY carrera');
            $st->execute([$facultad]);
            json($st->fetchAll());
        }
        json(db()->query("SELECT * FROM $tabla ORDER BY {$cat['orden']}")->fetchAll());
    case 'POST':
        $v = datosCatalogo($cat);
        $columnas = implode(', ', array_keys($v));
        $marcas = implode(', ', array_fill(0, count($v), '?'));
        db()->prepare("INSERT INTO $tabla ($columnas) VALUES ($marcas)")->execute(array_values($v));
        json(['id' => (int) db()->lastInsertId()] + $v, 201);
    case 'PUT':
        $id = idParam();
        existe($tabla, $id);
        $v = datosCatalogo($cat);
        // Mover un ámbito con potenciales a otra matriz dejaría esas potenciales mezcladas
        if ($tabla === 'lineas_ambitos') {
            $st = db()->prepare('SELECT COUNT(*) FROM lineas_potenciales WHERE ambito_id = ? AND matriz_id <> ?');
            $st->execute([$id, $v['matriz_id']]);
            if ((int) $st->fetchColumn() > 0) {
                json(['error' => 'Este ámbito tiene líneas potenciales: no se puede cambiar de línea matriz'], 409);
            }
        }
        $set = implode(', ', array_map(fn($c) => "$c = ?", array_keys($v)));
        db()->prepare("UPDATE $tabla SET $set WHERE id = ?")->execute([...array_values($v), $id]);
        json(['id' => $id] + $v);
    case 'DELETE':
        $id = idParam();
        existe($tabla, $id);
        if ($cat['en_uso']) {
            $st = db()->prepare($cat['en_uso']);
            $st->execute(array_fill(0, substr_count($cat['en_uso'], '?'), $id));
            if ((int) $st->fetchColumn() > 0) {
                json(['error' => 'No se puede eliminar: está en uso'], 409);
            }
        }
        db()->prepare("DELETE FROM $tabla WHERE id = ?")->execute([$id]);
        json(['ok' => true]);
    default:
        metodoNoPermitido();
}
