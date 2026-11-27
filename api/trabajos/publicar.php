<?php
require_once __DIR__ . '/../../core/auth.php';
require_once __DIR__ . '/repo.php';

// POST ?id=N {"publicado": true|false}. Solo se publica un trabajo completo, con sus dos PDF
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    metodoNoPermitido();
}
$usuario = requireAuth();
$id = idParam();
$t = obtenerTrabajo($id) ?? json(['error' => 'Trabajo no encontrado'], 404);
if (!puedeGestionarCarrera($usuario, $t['carrera_id'])) {
    json(['error' => 'Sin permiso sobre este trabajo'], 403);
}
$publicado = (bool) (body()['publicado'] ?? false);
if ($publicado && $t['faltantes']) {
    json(['error' => 'Para publicarlo falta: ' . implode(', ', $t['faltantes'])], 400);
}
marcarPublicado($id, $publicado);
json(['id' => $id, 'publicado' => $publicado]);
