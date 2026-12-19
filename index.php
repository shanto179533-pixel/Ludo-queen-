<?php
require_once __DIR__ . '/../includes/admin_auth.php'; require_admin();
$players = (int)db()->query('SELECT COUNT(*) FROM players')->fetchColumn();
$coins = (int)db()->query('SELECT COALESCE(SUM(coins),0) FROM players')->fetchColumn();
$matches = (int)db()->query('SELECT COUNT(*) FROM matches')->fetchColumn();
?><!doctype html><html lang="bn"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>LUDO QUEEN Admin</title>
<style>body{font-family:system-ui;background:#17152b;color:#fff;margin:0;padding:20px}.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:12px}.card{background:#30264c;border-radius:14px;padding:18px}a{color:#ffd36b}table{width:100%;border-collapse:collapse}td,th{padding:9px;border-bottom:1px solid #54466f;text-align:left}input,button{padding:9px;border-radius:7px;border:0;margin:4px}</style>
<h1>👑 LUDO QUEEN Admin</h1><p>Signed in: <?=htmlspecialchars($_SESSION['admin_email'])?> · <a href="logout.php">Logout</a></p>
<div class="grid"><div class="card"><h3>Players</h3><strong><?=$players?></strong></div><div class="card"><h3>Virtual coins</h3><strong><?=$coins?></strong></div><div class="card"><h3>Matches</h3><strong><?=$matches?></strong></div></div>
<h2>Player management</h2><p><a href="players.php">Open player list and virtual coin controls →</a></p>
<h2>Announcements</h2><p><a href="announcements.php">Create / view announcements →</a></p>
<p>Online matchmaking and live match controls require a separate realtime game server; this PHP panel is the account/admin foundation.</p></html>
