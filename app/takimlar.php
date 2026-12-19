<?php
require __DIR__ . '/inc/db.php';
$baslik = 'Takımlar';
require __DIR__ . '/inc/ust.php';
$takimlar = cagir('sp_takim_listele');
$duzenle = null;
foreach ($takimlar as $t) {
    if ($t['takim_id'] == ($_GET['duzenle'] ?? 0)) {
        $duzenle = $t;
    }
}
$form = $duzenle ? 'takim_guncelle' : 'takim_ekle';
?>
<div class="tablo"><table>
    <thead><tr><th>Takım</th><th>Kısa ad</th><th>Şehir</th><th class="sayi">Kuruluş</th><th class="sayi">Oyuncu</th><th class="sayi">Bütçe</th><th></th></tr></thead>
    <tbody>
    <?php foreach ($takimlar as $t): ?>
        <tr>
            <td><?= e($t['takim_adi']) ?></td><td><?= e($t['kisa_ad']) ?></td><td><?= e($t['sehir']) ?></td>
            <td class="sayi"><?= $t['kurulus_yili'] ?></td><td class="sayi"><?= $t['oyuncu_sayisi'] ?></td>
            <td class="sayi"><?= para($t['butce']) ?></td>
            <td class="islemler"><a class="dugme ikincil" href="takimlar.php?duzenle=<?= $t['takim_id'] ?>#form">Düzenle</a>
                <?= silDugmesi('takim_sil', 'takimlar.php', ['takim_id' => $t['takim_id']],
                    "\"{$t['takim_adi']}\" takımı silinecek, {$t['oyuncu_sayisi']} oyuncusu serbest kalacak. Bu işlem geri alınamaz.") ?></td>
        </tr>
    <?php endforeach ?>
    </tbody>
</table></div>

<h2 id="form"><?= $duzenle ? 'Takımı düzenle: ' . e($duzenle['takim_adi']) : 'Yeni takım' ?></h2>
<form method="post" action="islem.php" class="kart">
    <?= gizli($form, $duzenle ? "takimlar.php?duzenle={$duzenle['takim_id']}" : 'takimlar.php', $duzenle ? ['takim_id' => $duzenle['takim_id']] : []) ?>
    <label>Takım adı <input name="takim_adi" maxlength="60" required value="<?= eski($form, 'takim_adi', $duzenle['takim_adi'] ?? '') ?>"></label>
    <label>Kısa ad <input name="kisa_ad" maxlength="5" required value="<?= eski($form, 'kisa_ad', $duzenle['kisa_ad'] ?? '') ?>"></label>
    <label>Şehir <input name="sehir" maxlength="50" required value="<?= eski($form, 'sehir', $duzenle['sehir'] ?? '') ?>"></label>
    <label>Kuruluş yılı <input type="number" name="kurulus_yili" min="1990" max="<?= date('Y') ?>" required value="<?= eski($form, 'kurulus_yili', $duzenle['kurulus_yili'] ?? date('Y')) ?>"></label>
    <label>Bütçe (TL) <input type="number" name="butce" min="0" step="0.01" required value="<?= eski($form, 'butce', $duzenle['butce'] ?? 0) ?>"></label>
    <button><?= $duzenle ? 'Kaydet' : 'Takım ekle' ?></button>
    <?php if ($duzenle): ?><a class="dugme ikincil" href="takimlar.php">İptal</a><?php endif ?>
</form>
<?php require __DIR__ . '/inc/alt.php';
