<?php
require __DIR__ . '/inc/db.php';
$baslik = 'Transferler';
require __DIR__ . '/inc/ust.php';
$transferler = cagir('sp_transfer_listele');
$oyuncular = cagir('sp_oyuncu_listele');
$takimlar = cagir('sp_takim_listele');
?>
<h2>Yeni transfer</h2>
<form method="post" action="islem.php" class="kart" data-onay="Ücret yeni takımın bütçesinden düşülüp eski takıma eklenecek ve oyuncunun takımı değişecek. Transfer yapılsın mı?" data-onay-dugme="Transferi yap">
    <?= gizli('transfer_yap', 'transferler.php') ?>
    <label>Oyuncu
        <select name="oyuncu_id" required>
            <option value="">Seçin</option>
            <?php foreach ($oyuncular as $o): ?><option value="<?= $o['oyuncu_id'] ?>"<?= eski('transfer_yap', 'oyuncu_id') == $o['oyuncu_id'] ? ' selected' : '' ?>><?= e($o['kullanici_adi']) ?> (<?= e($o['takim_adi'] ?? 'Serbest') ?>)</option><?php endforeach ?>
        </select>
    </label>
    <label>Yeni takım
        <select name="yeni_takim_id">
            <option value="">Serbest bırak</option>
            <?php foreach ($takimlar as $t): ?><option value="<?= $t['takim_id'] ?>"<?= eski('transfer_yap', 'yeni_takim_id') == $t['takim_id'] ? ' selected' : '' ?>><?= e($t['takim_adi']) ?> (bütçe <?= para($t['butce']) ?>)</option><?php endforeach ?>
        </select>
    </label>
    <label>Ücret (TL) <input type="number" name="ucret" min="0" required value="<?= eski('transfer_yap', 'ucret', 0) ?>"></label>
    <button>Transferi yap</button>
</form>

<h2>Transfer geçmişi</h2>
<div class="akis">
    <?php foreach ($transferler as $t): ?>
    <article class="transfer">
        <span class="tarih soluk"><?= tarih($t['transfer_tarihi']) ?></span>
        <b><?= e($t['kullanici_adi']) ?></b>
        <?= takim($t['eski_takim']) ?>
        <span class="ok" aria-label="yeni takım">→</span>
        <?= takim($t['yeni_takim']) ?>
        <span class="odul"><?= $t['ucret'] > 0 ? para($t['ucret']) : 'Bedelsiz' ?></span>
    </article>
    <?php endforeach ?>
</div>
<?php require __DIR__ . '/inc/alt.php';
