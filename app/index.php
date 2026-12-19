<?php
require __DIR__ . '/inc/db.php';
$baslik = 'Turnuvalar';
require __DIR__ . '/inc/ust.php';
$turnuvalar = cagir('sp_turnuva_listele');
$oyunlar = cagir('sp_oyun_listele');
$siniflar = ['Başlamadı' => 'bekliyor', 'Devam ediyor' => 'suruyor', 'Bitti' => 'bitti'];
?>
<div class="tablo"><table>
    <thead><tr><th>Turnuva</th><th>Oyun</th><th>Tarih</th><th class="sayi">Ödül</th><th class="sayi">Takım</th><th>Durum</th><th></th></tr></thead>
    <tbody>
    <?php foreach ($turnuvalar as $t): ?>
        <tr>
            <td><a href="turnuva.php?id=<?= $t['turnuva_id'] ?>"><?= e($t['turnuva_adi']) ?></a></td>
            <td><?= e($t['oyun_adi']) ?></td>
            <td><?= tarih($t['baslangic_tarihi']) ?> – <?= tarih($t['bitis_tarihi']) ?></td>
            <td class="sayi"><?= para($t['odul']) ?></td>
            <td class="sayi"><?= $t['takim_sayisi'] ?> / <?= $t['kontenjan'] ?></td>
            <td><span class="durum <?= $siniflar[$t['durum']] ?>"><?= e($t['durum']) ?></span></td>
            <td class="islemler"><?= silDugmesi('turnuva_sil', 'index.php', ['turnuva_id' => $t['turnuva_id']],
                "\"{$t['turnuva_adi']}\" turnuvası, takım kayıtları ve oynanmamış maçlarıyla birlikte silinecek. Bu işlem geri alınamaz.") ?></td>
        </tr>
    <?php endforeach ?>
    </tbody>
</table></div>

<h2>Yeni turnuva</h2>
<form method="post" action="islem.php" class="kart">
    <?= gizli('turnuva_ekle', 'index.php') ?>
    <label>Turnuva adı <input name="turnuva_adi" maxlength="80" required value="<?= eski('turnuva_ekle', 'turnuva_adi') ?>"></label>
    <label>Oyun
        <select name="oyun_id" required>
            <option value="">Seçin</option>
            <?php foreach ($oyunlar as $o): ?>
                <option value="<?= $o['oyun_id'] ?>"<?= eski('turnuva_ekle', 'oyun_id') == $o['oyun_id'] ? ' selected' : '' ?>><?= e($o['oyun_adi']) ?></option>
            <?php endforeach ?>
        </select>
    </label>
    <label>Başlangıç <input type="date" name="baslangic" required value="<?= eski('turnuva_ekle', 'baslangic') ?>"></label>
    <label>Bitiş <input type="date" name="bitis" required value="<?= eski('turnuva_ekle', 'bitis') ?>"></label>
    <label>Ödül (TL) <input type="number" name="odul" min="0" required value="<?= eski('turnuva_ekle', 'odul', 0) ?>"></label>
    <label>Kontenjan <input type="number" name="kontenjan" min="2" max="64" required value="<?= eski('turnuva_ekle', 'kontenjan', 8) ?>"></label>
    <button>Turnuva ekle</button>
</form>
<?php require __DIR__ . '/inc/alt.php';
