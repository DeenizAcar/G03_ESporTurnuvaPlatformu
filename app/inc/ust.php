<?php
$mesaj = $_SESSION['mesaj'] ?? null;
$eskiForm = $_SESSION['form'] ?? [];
unset($_SESSION['mesaj'], $_SESSION['form']);
$menu = ['index.php' => 'Turnuvalar', 'takimlar.php' => 'Takımlar', 'oyuncular.php' => 'Oyuncular',
         'transferler.php' => 'Transferler', 'raporlar.php' => 'Raporlar'];
$sayfa = basename($_SERVER['SCRIPT_NAME']);
if ($sayfa === 'turnuva.php') {
    $sayfa = 'index.php';
}
?>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= e($baslik) ?> · E-Spor Turnuva Platformu</title>
    <link rel="stylesheet" href="stil.css">
</head>
<body>
<header>
    <a class="logo" href="index.php">E-Spor Turnuva Platformu</a>
    <nav>
        <?php foreach ($menu as $adres => $ad): ?>
            <a href="<?= $adres ?>"<?= $adres === $sayfa ? ' class="secili" aria-current="page"' : '' ?>><?= $ad ?></a>
        <?php endforeach ?>
    </nav>
</header>
<main>
    <h1><?= e($baslik) ?></h1>
    <?php if ($mesaj): ?>
        <p class="mesaj <?= $mesaj[0] ?>" role="status"><?= e($mesaj[1]) ?></p>
    <?php endif ?>
