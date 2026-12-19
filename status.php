<?php
require_once __DIR__ . '/../includes/config.php';
header('Content-Type: application/json; charset=utf-8');
echo json_encode(['app'=>'LUDO QUEEN','status'=>'ok','message'=>'PHP API is reachable','online_multiplayer'=>'not_configured'], JSON_UNESCAPED_UNICODE);
