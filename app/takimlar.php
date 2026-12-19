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
<div class="izgara">
    <?php foreach ($takimlar as $t): ?>
    <article class="takim-karti<?= $duzenle && $duzenle['takim_id'] == $t['takim_id'] ? ' secili-kart' : '' ?>" style="--r:<?= renk((int) $t['takim_id'] - 1) ?>">
        <div class="takim-bas"><?= arma($t['takim_adi'], 'buyuk') ?>
            <div><h3><?= e($t['takim_adi']) ?></h3><p><?= e($t['sehir']) ?>, <?= $t['kurulus_yili'] ?></p></div>
        </div>
        <dl class="kunye">
            <div><dt>Oyuncu</dt><dd><?= $t['oyuncu_sayisi'] ?></dd></div>
            <div><dt>Bütçe</dt><dd><?= para($t['butce']) ?></dd></div>
        </dl>
        <div class="eylem"><a class="dugme ikincil kucuk" href="takimlar.php?duzenle=<?= $t['takim_id'] ?>#form">Düzenle</a>
            <?= silDugmesi('takim_sil', 'takimlar.php', ['takim_id' => $t['takim_id']],
                "\"{$t['takim_adi']}\" takımı silinecek, {$t['oyuncu_sayisi']} oyuncusu serbest kalacak. Bu işlem geri alınamaz.") ?></div>
    </article>
    <?php endforeach ?>
</div>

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
