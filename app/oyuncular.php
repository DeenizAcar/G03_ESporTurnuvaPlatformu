<?php
require __DIR__ . '/inc/db.php';
$baslik = 'Oyuncular';
require __DIR__ . '/inc/ust.php';
$oyuncular = cagir('sp_oyuncu_listele');
$duzenle = null;
foreach ($oyuncular as $o) {
    if ($o['oyuncu_id'] == ($_GET['duzenle'] ?? 0)) {
        $duzenle = $o;
    }
}
$form = $duzenle ? 'oyuncu_guncelle' : 'oyuncu_ekle';
$secili = eski($form, 'rol', $duzenle['rol'] ?? 'Yedek');
?>
<div class="tablo"><table>
    <thead><tr><th>Kullanıcı adı</th><th>Ad soyad</th><th>Doğum tarihi</th><th>Rol</th><th>Takım</th><th></th></tr></thead>
    <tbody>
    <?php foreach ($oyuncular as $o): ?>
        <tr>
            <td><strong><?= e($o['kullanici_adi']) ?></strong></td><td><?= e("{$o['ad']} {$o['soyad']}") ?></td>
            <td><?= tarih($o['dogum_tarihi']) ?></td><td><span class="rol <?= e($o['rol']) ?>"><?= e($o['rol']) ?></span></td>
            <td><?= takim($o['takim_adi']) ?></td>
            <td class="islemler"><a class="dugme ikincil" href="oyuncular.php?duzenle=<?= $o['oyuncu_id'] ?>#form">Düzenle</a>
                <?= silDugmesi('oyuncu_sil', 'oyuncular.php', ['oyuncu_id' => $o['oyuncu_id']],
                    "\"{$o['kullanici_adi']}\" ({$o['ad']} {$o['soyad']}) ve transfer geçmişi silinecek. Oyuncunun adı arşive yazılacak.") ?></td>
        </tr>
    <?php endforeach ?>
    </tbody>
</table></div>

<h2 id="form"><?= $duzenle ? 'Oyuncuyu düzenle: ' . e($duzenle['kullanici_adi']) : 'Yeni oyuncu' ?></h2>
<form method="post" action="islem.php" class="kart">
    <?= gizli($form, $duzenle ? "oyuncular.php?duzenle={$duzenle['oyuncu_id']}" : 'oyuncular.php', $duzenle ? ['oyuncu_id' => $duzenle['oyuncu_id']] : []) ?>
    <label>Kullanıcı adı <input name="kullanici_adi" maxlength="30" required value="<?= eski($form, 'kullanici_adi', $duzenle['kullanici_adi'] ?? '') ?>"></label>
    <label>Ad <input name="ad" maxlength="50" required value="<?= eski($form, 'ad', $duzenle['ad'] ?? '') ?>"></label>
    <label>Soyad <input name="soyad" maxlength="50" required value="<?= eski($form, 'soyad', $duzenle['soyad'] ?? '') ?>"></label>
    <label>Doğum tarihi <input type="date" name="dogum_tarihi" max="<?= date('Y-m-d') ?>" required value="<?= eski($form, 'dogum_tarihi', $duzenle['dogum_tarihi'] ?? '') ?>"></label>
    <label>Rol
        <select name="rol">
            <?php foreach (['Kaptan', 'Nişancı', 'Destek', 'Yedek'] as $rol): ?><option<?= $secili === $rol ? ' selected' : '' ?>><?= $rol ?></option><?php endforeach ?>
        </select>
    </label>
    <button><?= $duzenle ? 'Kaydet' : 'Oyuncu ekle' ?></button>
    <?php if ($duzenle): ?><a class="dugme ikincil" href="oyuncular.php">İptal</a><?php endif ?>
</form>
<?php if (!$duzenle): ?><p class="aciklama">Yeni oyuncu serbest eklenir. Takıma katmak için <a href="transferler.php">transfer yapın</a>.</p><?php endif ?>
<?php require __DIR__ . '/inc/alt.php';
