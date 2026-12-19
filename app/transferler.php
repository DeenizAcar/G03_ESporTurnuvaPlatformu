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
<div class="tablo"><table>
    <thead><tr><th>Tarih</th><th>Oyuncu</th><th>Eski takım</th><th>Yeni takım</th><th class="sayi">Ücret</th></tr></thead>
    <tbody>
    <?php foreach ($transferler as $t): ?>
        <tr><td><?= tarih($t['transfer_tarihi'], true) ?></td><td><?= e($t['kullanici_adi']) ?></td>
            <td><?= e($t['eski_takim'] ?? '—') ?></td><td><?= e($t['yeni_takim'] ?? '—') ?></td><td class="sayi"><?= para($t['ucret']) ?></td></tr>
    <?php endforeach ?>
    </tbody>
</table></div>
<?php require __DIR__ . '/inc/alt.php';
