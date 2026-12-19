<?php
require_once __DIR__ . '/../includes/admin_auth.php';
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $q = db()->prepare('SELECT id,email,password_hash FROM admins WHERE email=? LIMIT 1');
    $q->execute([$email]); $admin = $q->fetch();
    if ($admin && password_verify($password, $admin['password_hash'])) {
        session_regenerate_id(true);
        $_SESSION['admin_id'] = (int)$admin['id'];
        $_SESSION['admin_email'] = $admin['email'];
        header('Location: index.php'); exit;
    }
    $error = 'ইমেইল অথবা পাসওয়ার্ড সঠিক নয়।';
}
?><!doctype html><html lang="bn"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>LUDO QUEEN Admin Login</title>
<style>body{font-family:system-ui;background:#17152b;color:#fff;display:grid;place-items:center;min-height:100vh;margin:0}.box{background:#292044;padding:26px;border-radius:18px;width:min(88%,360px)}input,button{box-sizing:border-box;width:100%;padding:13px;margin:8px 0;border-radius:9px;border:0}button{background:#f2c45b;font-weight:700}.err{color:#ff9b9b}</style>
<div class="box"><h2>👑 LUDO QUEEN</h2><h3>Admin Login</h3><?php if($error) echo '<p class="err">'.htmlspecialchars($error).'</p>';?><form method="post"><input name="email" type="email" placeholder="Admin email" required><input name="password" type="password" placeholder="Password" required><button>Login</button></form></div></html>
