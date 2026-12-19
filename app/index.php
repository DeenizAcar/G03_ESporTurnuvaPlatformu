<?php
require __DIR__ . '/inc/db.php';
$baslik = 'Turnuvalar';
require __DIR__ . '/inc/ust.php';
$turnuvalar = cagir('sp_turnuva_listele');
$oyunlar = cagir('sp_oyun_listele');
$gruplar = ['Devam ediyor' => [], 'Başlamadı' => [], 'Bitti' => []];
foreach ($turnuvalar as $t) {
    $gruplar[$t['durum']][] = $t;
}

// Devam eden turnuvalar içinde sıradaki ilk maç öne çıkarılır.
$siradaki = null;
foreach ($gruplar['Devam ediyor'] as $t) {
    foreach (cagir('sp_mac_listele', [$t['turnuva_id']]) as $m) {
        if ($m['skor1'] === null && (!$siradaki || $m['mac_tarihi'] < $siradaki['mac_tarihi'])) {
            $siradaki = $m + ['turnuva' => $t];
        }
    }
}
$basliklar = ['Devam ediyor' => 'Devam edenler', 'Başlamadı' => 'Yaklaşanlar', 'Bitti' => 'Tamamlananlar'];
?>
<?php if ($siradaki): $t = $siradaki['turnuva']; ?>
<section class="sahne">
    <div class="sahne-sol">
        <p>Sıradaki maç</p>
        <h2 style="margin:0;font-size:46px"><?= e($t['turnuva_adi']) ?></h2>
        <p><?= e($t['oyun_adi']) ?>, <?= para($t['odul']) ?> ödül</p>
        <a class="dugme" href="turnuva.php?id=<?= $t['turnuva_id'] ?>">Puan durumunu gör</a>
    </div>
    <div class="sahne-sag">
        <div class="karsilasma">
            <div><?= arma($siradaki['takim1'], 'buyuk') ?><?= e($siradaki['takim1']) ?></div>
            <b>vs</b>
            <div><?= arma($siradaki['takim2'], 'buyuk') ?><?= e($siradaki['takim2']) ?></div>
        </div>
        <p><?= tarih($siradaki['mac_tarihi'], true) ?></p>
    </div>
</section>
<?php endif ?>

<?php foreach ($gruplar as $durum => $liste): if (!$liste) continue; ?>
<h2><?= $basliklar[$durum] ?></h2>
<div class="izgara">
    <?php foreach ($liste as $t): $bas = strtotime($t['baslangic_tarihi']); ?>
    <article class="turnuva" style="--r:<?= oyunRengi($t['oyun_adi']) ?>">
        <div class="takvim"><b><?= date('d', $bas) ?></b><span><?= AYLAR[date('n', $bas) - 1] ?> <?= date('Y', $bas) ?></span></div>
        <div class="turnuva-ic">
            <h3><a href="turnuva.php?id=<?= $t['turnuva_id'] ?>"><?= e($t['turnuva_adi']) ?></a></h3>
            <p><?= e($t['oyun_adi']) ?>, bitiş <?= tarih($t['bitis_tarihi']) ?></p>
            <div class="doluluk" aria-hidden="true"><?php for ($i = 0; $i < $t['kontenjan']; $i++): ?><i<?= $i < $t['takim_sayisi'] ? ' class="dolu"' : '' ?>></i><?php endfor ?></div>
            <p><?= $t['takim_sayisi'] ?> / <?= $t['kontenjan'] ?> takım kayıtlı</p>
            <div class="alt-satir">
                <span class="odul"><?= para($t['odul']) ?></span>
                <?= silDugmesi('turnuva_sil', 'index.php', ['turnuva_id' => $t['turnuva_id']],
                    "\"{$t['turnuva_adi']}\" turnuvası, takım kayıtları ve oynanmamış maçlarıyla birlikte silinecek. Bu işlem geri alınamaz.") ?>
            </div>
        </div>
    </article>
    <?php endforeach ?>
</div>
<?php endforeach ?>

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
