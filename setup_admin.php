<?php
require_once __DIR__ . '/includes/config.php';
$count=(int)db()->query('SELECT COUNT(*) FROM admins')->fetchColumn();
if($count>0){http_response_code(403);exit('Admin already exists. Delete setup_admin.php.');}
$msg='';
if($_SERVER['REQUEST_METHOD']==='POST'){
 $email=filter_var(trim($_POST['email']??''),FILTER_VALIDATE_EMAIL);$pass=$_POST['password']??'';
 if(!$email||strlen($pass)<12){$msg='Valid email and password of at least 12 characters required.';}
 else{$q=db()->prepare('INSERT INTO admins(email,password_hash,created_at) VALUES(?,?,NOW())');$q->execute([$email,password_hash($pass,PASSWORD_DEFAULT)]);$msg='Admin created. Delete setup_admin.php now, then open /admin/login.php.';}
}
?><!doctype html><html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Setup Admin</title><body style="font-family:system-ui;max-width:420px;margin:40px auto;padding:15px"><h2>LUDO QUEEN Admin Setup</h2><p><?=htmlspecialchars($msg)?></p><form method="post"><input style="width:100%;padding:12px;margin:8px 0" type="email" name="email" placeholder="Admin email" required><input style="width:100%;padding:12px;margin:8px 0" type="password" name="password" placeholder="Password (12+ characters)" required><button style="padding:12px">Create admin</button></form></body></html>
