<?php
require_once __DIR__ . '/../includes/admin_auth.php'; require_admin();
$msg='';
if ($_SERVER['REQUEST_METHOD']==='POST') {
    verify_csrf();
    $id=(int)($_POST['id']??0); $delta=(int)($_POST['delta']??0);
    if ($id>0 && abs($delta)<=1000000) {
        $q=db()->prepare('UPDATE players SET coins=GREATEST(0,coins+?) WHERE id=?'); $q->execute([$delta,$id]);
        $msg='Virtual coin balance updated.';
    }
}
$rows=db()->query('SELECT id,display_name,email,coins,status,created_at FROM players ORDER BY id DESC LIMIT 200')->fetchAll();
?><!doctype html><html lang="bn"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Players</title><style>body{font-family:system-ui;background:#17152b;color:#fff;padding:16px}a{color:#ffd36b}table{width:100%;border-collapse:collapse}td,th{padding:8px;border-bottom:1px solid #54466f;text-align:left}input{width:75px;padding:7px}</style><a href="index.php">← Dashboard</a><h1>Players</h1><p><?=htmlspecialchars($msg)?></p><table><tr><th>ID</th><th>Name / Email</th><th>Coins</th><th>Adjust</th><th>Status</th></tr>
<?php foreach($rows as $r): ?><tr><td><?=$r['id']?></td><td><?=htmlspecialchars($r['display_name'])?><br><?=htmlspecialchars($r['email'])?></td><td><?=$r['coins']?></td><td><form method="post"><input type="hidden" name="csrf" value="<?=htmlspecialchars(csrf_token())?>"><input type="hidden" name="id" value="<?=$r['id']?>"><input type="number" name="delta" value="0"><button>Apply</button></form></td><td><?=htmlspecialchars($r['status'])?></td></tr><?php endforeach;?></table></html>
