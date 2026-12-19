<?php
require_once __DIR__ . '/../includes/config.php';
header('Content-Type: application/json; charset=utf-8');
try {
  $rows=db()->query("SELECT display_name, wins, coins FROM players WHERE status='active' ORDER BY wins DESC, coins DESC LIMIT 50")->fetchAll();
  echo json_encode(['ok'=>true,'players'=>$rows],JSON_UNESCAPED_UNICODE);
} catch(Throwable $e) {
  http_response_code(500); echo json_encode(['ok'=>false,'error'=>'Database unavailable']);
}
