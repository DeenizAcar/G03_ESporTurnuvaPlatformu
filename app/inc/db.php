<?php
session_start();
date_default_timezone_set('Europe/Istanbul');

function baglan(): PDO
{
    static $pdo = null;
    if ($pdo === null) {
        $a = require __DIR__ . '/ayar.php';
        $pdo = new PDO(
            "mysql:host={$a['sunucu']};port={$a['port']};dbname={$a['veritabani']};charset=utf8mb4",
            $a['kullanici'],
            $a['sifre'],
            [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]
        );
    }
    return $pdo;
}

// Arayüz veri tabanına sadece bu fonksiyonla, CALL göndererek ulaşır.
function cagir(string $procedure, array $parametreler = []): array
{
    $isaretler = implode(', ', array_fill(0, count($parametreler), '?'));
    $sorgu = baglan()->prepare("CALL $procedure($isaretler)");
    $sorgu->execute($parametreler);
    $satirlar = $sorgu->columnCount() > 0 ? $sorgu->fetchAll() : [];
    $sorgu->closeCursor();
    return $satirlar;
}

// MySQL hatasını kullanıcının anlayacağı bir cümleye çevirir.
function hataMesaji(PDOException $h): string
{
    if (($h->errorInfo[0] ?? '') === '45000') {
        return $h->errorInfo[2]; // trigger ve procedure'lerdeki SIGNAL mesajı
    }
    $mesajlar = [
        1062 => 'Bu kayıt zaten var. Ad, kısa ad ve kullanıcı adı benzersiz olmalı.',
        1451 => 'Bu kayda bağlı maç, sonuç veya turnuva kaydı olduğu için silinemez.',
        1452 => 'Seçilen kayıt bulunamadı.',
        1406 => 'Girilen metin çok uzun.',
        1264 => 'Girilen sayı çok büyük.',
        1292 => 'Girilen tarih geçersiz.',
        1366 => 'Girilen değer geçersiz.',
        1048 => 'Zorunlu alanlar boş bırakılamaz.',
    ];
    return $mesajlar[$h->errorInfo[1] ?? 0] ?? 'İşlem yapılamadı. Veri tabanı bağlantısını kontrol edin.';
}

function e($deger): string
{
    return htmlspecialchars((string) $deger, ENT_QUOTES, 'UTF-8');
}

function para($tutar): string
{
    return number_format((float) $tutar, 0, ',', '.') . ' TL';
}

function tarih($deger, bool $saatli = false): string
{
    return date($saatli ? 'd.m.Y H:i' : 'd.m.Y', strtotime($deger));
}

// Hatalı gönderimden sonra formun boşalmaması için önceki değeri verir.
function eski(string $form, string $alan, $varsayilan = ''): string
{
    global $eskiForm;
    return e(($eskiForm['islem'] ?? '') === $form ? ($eskiForm[$alan] ?? '') : $varsayilan);
}

function gizli(string $islem, string $don, array $alanlar = []): string
{
    $_SESSION['anahtar'] ??= bin2hex(random_bytes(16));
    $html = '';
    foreach (['islem' => $islem, 'don' => $don, 'anahtar' => $_SESSION['anahtar']] + $alanlar as $ad => $deger) {
        $html .= '<input type="hidden" name="' . e($ad) . '" value="' . e($deger) . '">';
    }
    return $html;
}

// Onay sorusu soran silme düğmesi
function silDugmesi(string $islem, string $don, array $alanlar, string $soru, string $yazi = 'Sil'): string
{
    return '<form method="post" action="islem.php" class="satir-ici" data-onay="' . e($soru) . '" data-onay-dugme="Sil">'
        . gizli($islem, $don, $alanlar) . '<button class="sil">' . e($yazi) . '</button></form>';
}

set_exception_handler(function ($h) {
    http_response_code(500);
    $mesaj = $h instanceof PDOException ? hataMesaji($h) : 'Beklenmeyen bir hata oluştu.';
    echo '<p class="mesaj hata">' . e($mesaj) . '</p>';
});
