<?php
require __DIR__ . '/inc/db.php';
$baslik = 'Raporlar';
require __DIR__ . '/inc/ust.php';

function raporTarihi(string $alan, string $varsayilan): string
{
    $deger = $_GET[$alan] ?? '';
    return is_string($deger) && preg_match('/^\d{4}-\d{2}-\d{2}$/', $deger) && strtotime($deger) ? $deger : $varsayilan;
}

// $sutunlar: alan adı => [başlık, tür]. Tür: yazi, sayi, para veya tarih
function raporTablosu(array $satirlar, array $sutunlar): void
{
    if (!$satirlar) {
        echo '<p class="bos">Kayıt yok.</p>';
        return;
    }
    $sinif = fn($tur) => in_array($tur, ['sayi', 'para']) ? ' class="sayi"' : '';
    echo '<div class="tablo"><table><thead><tr>';
    foreach ($sutunlar as [$ad, $tur]) {
        echo '<th' . $sinif($tur) . '>' . e($ad) . '</th>';
    }
    echo '</tr></thead><tbody>';
    foreach ($satirlar as $satir) {
        echo '<tr>';
        foreach ($sutunlar as $alan => [$ad, $tur]) {
            $deger = $satir[$alan] ?? '—';
            if ($deger !== '—' && $tur === 'para') {
                $deger = para($deger);
            } elseif ($deger !== '—' && $tur === 'tarih') {
                $deger = tarih($deger, true);
            }
            echo '<td' . $sinif($tur) . '>' . e($deger) . '</td>';
        }
        echo '</tr>';
    }
    echo '</tbody></table></div>';
}

// Değerleri çubuk uzunluğuyla karşılaştırır.
function cubuklar(array $satirlar, string $alan, callable $baslik, callable $yazi): void
{
    if (!$satirlar) {
        echo '<p class="bos">Kayıt yok.</p>';
        return;
    }
    $enBuyuk = max(array_column($satirlar, $alan)) ?: 1;
    echo '<div class="cubuk">';
    foreach ($satirlar as $s) {
        echo '<div><div class="cubuk-ust">' . $baslik($s) . '<b>' . e($yazi($s)) . '</b></div>'
            . '<i style="width:' . round($s[$alan] / $enBuyuk * 100) . '%"></i></div>';
    }
    echo '</div>';
}

$bas = raporTarihi('bas', date('Y') . '-01-01');
$bit = raporTarihi('bit', date('Y') . '-12-31');
?>
<div class="raporlar">
<section>
<h2>En az 2 galibiyeti olan takımlar</h2>
<?php cubuklar(cagir('sp_basarili_takimlar'), 'toplam_galibiyet', fn($s) => takim($s['takim_adi']), fn($s) => "{$s['toplam_galibiyet']} galibiyet") ?>
</section>
<section>
<h2>Ortalamanın üzerindeki transferler</h2>
<?php cubuklar(cagir('sp_pahali_transferler'), 'ucret',
    fn($s) => '<span class="takim">' . arma($s['yeni_takim']) . '<span>' . e($s['kullanici_adi']) . '</span></span>', fn($s) => para($s['ucret'])) ?>
</section>
<section class="genis">
<h2 id="tarih">Tarih aralığına göre transferler</h2>
<form method="get" action="raporlar.php#tarih" class="kart" data-izleme="yok">
    <label>Başlangıç <input type="date" name="bas" value="<?= e($bas) ?>" required></label>
    <label>Bitiş <input type="date" name="bit" value="<?= e($bit) ?>" required></label>
    <button>Göster</button>
</form>
<br>
<?php raporTablosu(cagir('sp_transfer_raporu', [$bas, $bit]), ['transfer_tarihi' => ['Tarih', 'tarih'], 'kullanici_adi' => ['Oyuncu', 'yazi'], 'yeni_takim' => ['Yeni takım', 'yazi'], 'ucret' => ['Ücret', 'para']]) ?>
</section>
<section>
<h2>Turnuvaya kaydolmamış takımlar</h2>
<?php raporTablosu(cagir('sp_turnuvasiz_takimlar'), ['takim_adi' => ['Takım', 'yazi'], 'sehir' => ['Şehir', 'yazi']]) ?>
</section>
<section>
<h2>Silinen oyuncu arşivi</h2>
<?php raporTablosu(cagir('sp_arsiv_listele'), ['kullanici_adi' => ['Kullanıcı adı', 'yazi'], 'ad_soyad' => ['Ad soyad', 'yazi'], 'son_takim' => ['Son takım', 'yazi'], 'silinme_tarihi' => ['Silinme', 'tarih']]) ?>
</section>
</div>
<?php require __DIR__ . '/inc/alt.php';
