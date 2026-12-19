<?php
require __DIR__ . '/inc/db.php';

// Formdaki işlem adı => [çağrılacak procedure, parametre sırası, başarı mesajı]
$islemler = [
    'takim_ekle'      => ['sp_takim_ekle', ['takim_adi', 'kisa_ad', 'sehir', 'kurulus_yili', 'butce'], 'Takım eklendi.'],
    'takim_guncelle'  => ['sp_takim_guncelle', ['takim_id', 'takim_adi', 'kisa_ad', 'sehir', 'kurulus_yili', 'butce'], 'Takım güncellendi.'],
    'takim_sil'       => ['sp_takim_sil', ['takim_id'], 'Takım silindi, oyuncuları serbest kaldı.'],
    'oyuncu_ekle'     => ['sp_oyuncu_ekle', ['kullanici_adi', 'ad', 'soyad', 'dogum_tarihi', 'rol'], 'Oyuncu serbest olarak eklendi.'],
    'oyuncu_guncelle' => ['sp_oyuncu_guncelle', ['oyuncu_id', 'kullanici_adi', 'ad', 'soyad', 'dogum_tarihi', 'rol'], 'Oyuncu güncellendi.'],
    'oyuncu_sil'      => ['sp_oyuncu_sil', ['oyuncu_id'], 'Oyuncu silindi ve arşive alındı.'],
    'turnuva_ekle'    => ['sp_turnuva_ekle', ['oyun_id', 'turnuva_adi', 'baslangic', 'bitis', 'odul', 'kontenjan'], 'Turnuva eklendi.'],
    'turnuva_sil'     => ['sp_turnuva_sil', ['turnuva_id'], 'Turnuva silindi.'],
    'kayit_ekle'      => ['sp_turnuvaya_kaydet', ['turnuva_id', 'takim_id'], 'Takım turnuvaya kaydedildi.'],
    'kayit_sil'       => ['sp_kayit_sil', ['turnuva_id', 'takim_id'], 'Turnuva kaydı silindi.'],
    'mac_ekle'        => ['sp_mac_ekle', ['turnuva_id', 'takim1_id', 'takim2_id', 'mac_tarihi'], 'Maç eklendi.'],
    'mac_tarih'       => ['sp_mac_tarih_guncelle', ['mac_id', 'mac_tarihi'], 'Maç tarihi değiştirildi.'],
    'mac_sil'         => ['sp_mac_sil', ['mac_id'], 'Maç silindi.'],
    'sonuc_kaydet'    => ['sp_sonuc_kaydet', ['mac_id', 'skor1', 'skor2'], 'Sonuç kaydedildi, puan tablosu güncellendi.'],
    'sonuc_sil'       => ['sp_sonuc_sil', ['mac_id'], 'Sonuç silindi, puanlar geri alındı.'],
    'transfer_yap'    => ['sp_transfer_yap', ['oyuncu_id', 'yeni_takim_id', 'ucret'], 'Transfer tamamlandı.'],
];

$don = $_POST['don'] ?? '';
if (!preg_match('/^(index|takimlar|oyuncular|transferler|turnuva)\.php(\?(id|duzenle)=\d+)?$/', $don)) {
    $don = 'index.php';
}

$islem = $islemler[$_POST['islem'] ?? ''] ?? null;
if ($islem === null || !hash_equals($_SESSION['anahtar'] ?? 'yok', $_POST['anahtar'] ?? '')) {
    $_SESSION['mesaj'] = ['hata', 'Form geçersiz, lütfen tekrar deneyin.'];
    header("Location: $don");
    exit;
}

[$procedure, $alanlar, $basarili] = $islem;
$degerler = [];
foreach ($alanlar as $alan) {
    $deger = trim($_POST[$alan] ?? '');
    $degerler[] = $deger === '' ? null : $deger;
}

try {
    cagir($procedure, $degerler);
    $_SESSION['mesaj'] = ['basari', $basarili];
    $don = preg_replace('/\?duzenle=\d+$/', '', $don);
} catch (PDOException $h) {
    $_SESSION['mesaj'] = ['hata', hataMesaji($h)];
    $_SESSION['form'] = $_POST;
}
header("Location: $don");
