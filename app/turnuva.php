<?php
require __DIR__ . '/inc/db.php';
$id = (int) ($_GET['id'] ?? 0);
$turnuva = null;
foreach (cagir('sp_turnuva_listele') as $t) {
    if ((int) $t['turnuva_id'] === $id) {
        $turnuva = $t;
    }
}
if (!$turnuva) {
    $_SESSION['mesaj'] = ['hata', 'Turnuva bulunamadı.'];
    header('Location: index.php');
    exit;
}
$baslik = $turnuva['turnuva_adi'];
require __DIR__ . '/inc/ust.php';
$puanlar = cagir('sp_puan_durumu', [$id]);
$maclar = cagir('sp_mac_listele', [$id]);
$kayitli = array_column($puanlar, 'takim_id');
$adaylar = array_filter(cagir('sp_takim_listele'), fn($t) => !in_array($t['takim_id'], $kayitli));
$don = "turnuva.php?id=$id";
?>
<p class="aciklama"><?= e($turnuva['oyun_adi']) ?> · <?= tarih($turnuva['baslangic_tarihi']) ?> – <?= tarih($turnuva['bitis_tarihi']) ?> ·
    <?= para($turnuva['odul']) ?> ödül · <?= e($turnuva['durum']) ?> · <?= $turnuva['takim_sayisi'] ?> / <?= $turnuva['kontenjan'] ?> takım</p>

<h2>Puan durumu</h2>
<?php if (!$puanlar): ?><p class="bos">Bu turnuvaya henüz takım kaydolmadı.</p><?php else: ?>
<div class="tablo"><table>
    <thead><tr><th>#</th><th>Takım</th><th class="sayi">O</th><th class="sayi">G</th><th class="sayi">B</th><th class="sayi">M</th><th class="sayi">Skor</th><th class="sayi">Av.</th><th class="sayi">Puan</th><th></th></tr></thead>
    <tbody>
    <?php foreach ($puanlar as $i => $p): ?>
        <tr>
            <td><?= $i + 1 ?></td><td><?= e($p['takim_adi']) ?></td>
            <td class="sayi"><?= $p['oynanan'] ?></td><td class="sayi"><?= $p['galibiyet'] ?></td>
            <td class="sayi"><?= $p['beraberlik'] ?></td><td class="sayi"><?= $p['maglubiyet'] ?></td>
            <td class="sayi"><?= $p['alinan_skor'] ?>:<?= $p['verilen_skor'] ?></td>
            <td class="sayi"><?= $p['averaj'] ?></td><td class="sayi"><strong><?= $p['puan'] ?></strong></td>
            <td class="islemler"><?= silDugmesi('kayit_sil', $don, ['turnuva_id' => $id, 'takim_id' => $p['takim_id']],
                "\"{$p['takim_adi']}\" takımının \"{$turnuva['turnuva_adi']}\" kaydı silinecek.", 'Kaydı sil') ?></td>
        </tr>
    <?php endforeach ?>
    </tbody>
</table></div>
<?php endif ?>

<h2>Maçlar</h2>
<?php if (!$maclar): ?><p class="bos">Henüz maç eklenmedi.</p><?php else: ?>
<div class="tablo"><table>
    <thead><tr><th>Tarih</th><th>Maç</th><th>Sonuç</th><th></th></tr></thead>
    <tbody>
    <?php foreach ($maclar as $m): $oynandi = $m['skor1'] !== null; $ad = "{$m['takim1']} - {$m['takim2']}"; ?>
        <tr>
            <td>
                <?php if ($oynandi): ?><?= tarih($m['mac_tarihi'], true) ?><?php else: ?>
                <form method="post" action="islem.php" class="satir-ici">
                    <?= gizli('mac_tarih', $don, ['mac_id' => $m['mac_id']]) ?>
                    <input type="datetime-local" name="mac_tarihi" aria-label="<?= e($ad) ?> maç tarihi" required value="<?= date('Y-m-d\TH:i', strtotime($m['mac_tarihi'])) ?>">
                    <button class="ikincil">Değiştir</button>
                </form>
                <?php endif ?>
            </td>
            <td><?= e($ad) ?></td>
            <td>
                <form method="post" action="islem.php" class="satir-ici"<?php if ($oynandi): ?> data-onay="<?= e("$ad maçının kayıtlı sonucu ({$m['skor1']}-{$m['skor2']}) değiştirilecek ve puan tablosu yeniden hesaplanacak.") ?>" data-onay-dugme="Değiştir"<?php endif ?>>
                    <?= gizli('sonuc_kaydet', $don, ['mac_id' => $m['mac_id']]) ?>
                    <input type="number" class="skor" name="skor1" min="0" max="99" required aria-label="<?= e($m['takim1']) ?> skoru" value="<?= $m['skor1'] ?>">
                    <span>-</span>
                    <input type="number" class="skor" name="skor2" min="0" max="99" required aria-label="<?= e($m['takim2']) ?> skoru" value="<?= $m['skor2'] ?>">
                    <button class="ikincil"><?= $oynandi ? 'Düzelt' : 'Sonucu gir' ?></button>
                </form>
            </td>
            <td class="islemler"><?= $oynandi
                ? silDugmesi('sonuc_sil', $don, ['mac_id' => $m['mac_id']], "$ad maçının {$m['skor1']}-{$m['skor2']} sonucu silinecek ve puanlar geri alınacak.", 'Sonucu sil')
                : silDugmesi('mac_sil', $don, ['mac_id' => $m['mac_id']], "$ad maçı (" . tarih($m['mac_tarihi'], true) . ') silinecek.', 'Maçı sil') ?></td>
        </tr>
    <?php endforeach ?>
    </tbody>
</table></div>
<?php endif ?>

<div class="yan-yana">
    <section>
        <h2>Takım kaydet</h2>
        <form method="post" action="islem.php" class="kart">
            <?= gizli('kayit_ekle', $don, ['turnuva_id' => $id]) ?>
            <label>Takım
                <select name="takim_id" required>
                    <option value="">Seçin</option>
                    <?php foreach ($adaylar as $t): ?><option value="<?= $t['takim_id'] ?>"><?= e($t['takim_adi']) ?></option><?php endforeach ?>
                </select>
            </label>
            <button>Turnuvaya kaydet</button>
        </form>
    </section>
    <section>
        <h2>Maç ekle</h2>
        <form method="post" action="islem.php" class="kart">
            <?= gizli('mac_ekle', $don, ['turnuva_id' => $id]) ?>
            <?php foreach (['takim1_id' => '1. takım', 'takim2_id' => '2. takım'] as $alan => $yazi): ?>
            <label><?= $yazi ?>
                <select name="<?= $alan ?>" required>
                    <option value="">Seçin</option>
                    <?php foreach ($puanlar as $p): ?><option value="<?= $p['takim_id'] ?>"<?= eski('mac_ekle', $alan) == $p['takim_id'] ? ' selected' : '' ?>><?= e($p['takim_adi']) ?></option><?php endforeach ?>
                </select>
            </label>
            <?php endforeach ?>
            <label>Tarih ve saat <input type="datetime-local" name="mac_tarihi" required value="<?= eski('mac_ekle', 'mac_tarihi') ?>"></label>
            <button>Maç ekle</button>
        </form>
    </section>
</div>
<?php require __DIR__ . '/inc/alt.php';
