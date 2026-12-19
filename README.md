# E-Spor Turnuva Platformu

MBP 203 Veri Tabanı dersi dönem sonu projesi.

## 1. Ekip ve senaryo

| Öğrenci | Numara |
|---|---|
| Deniz Acar | 20252425212 |
| Ahmet Rasim Vural | 20252425210 |

**Grup:** 3 · **Senaryo:** E-spor turnuva platformu

## 2. Senaryonun tanımı

Platform; e-spor takımlarını, oyuncularını, turnuvalarını, maçlarını ve transferlerini yönetir.

- Takımlar, kontenjan dolana kadar turnuvalara kaydolur.
- Maç sonucu girilince puan tablosu otomatik güncellenir. Sonuç düzeltilir veya silinirse puanlar da düzelir. Galibiyet 3, beraberlik 1 puandır.
- Oyuncular takımlar arasında transfer olur. Ücret yeni takımın bütçesinden düşer, eski takımın bütçesine eklenir.
- Silinen oyuncular arşive alınır.

## 3. ER diyagramı

![ER diyagramı](docs/er-diyagrami.png)

Kaynak dosya: [docs/er-diyagrami.drawio](docs/er-diyagrami.drawio)

| İlişki | Tür | Yabancı anahtar | ON DELETE |
|---|---|---|---|
| oyunlar – turnuvalar | 1:N | turnuvalar.oyun_id | RESTRICT |
| takimlar – oyuncular | 1:N | oyuncular.takim_id | SET NULL |
| turnuvalar – takimlar | M:N | ara tablo: turnuva_takimlari | turnuva CASCADE, takım RESTRICT |
| turnuva_takimlari – puan_durumu | 1:1 | puan_durumu.(turnuva_id, takim_id) | CASCADE |
| turnuvalar – maclar | 1:N | maclar.turnuva_id | CASCADE |
| takimlar – maclar | 1:N (iki kez) | maclar.takim1_id, maclar.takim2_id | RESTRICT |
| maclar – mac_sonuclari | 1:1 | mac_sonuclari.mac_id | RESTRICT |
| oyuncular – transferler | 1:N | transferler.oyuncu_id | CASCADE |
| takimlar – transferler | 1:N (iki kez) | transferler.eski_takim_id, yeni_takim_id | SET NULL |

Bütün yabancı anahtarlarda `ON UPDATE CASCADE` kullanıldı. `oyuncu_arsiv` tablosunun yabancı anahtarı yoktur, çünkü silinmiş oyuncuların bilgisini saklar.

## 4. Normalizasyon

Örnek olarak turnuva kayıtlarının tek bir tabloda tutulduğunu düşünelim:

| turnuva_id | turnuva_adi | oyun_id | oyun_adi | takimlar |
|---|---|---|---|---|
| 1 | Valorant Sonbahar Kupası | 1 | Valorant | 1-Ege Kartalları (İzmir), 2-Boğaz Esports (İstanbul) |
| 2 | CS2 Anadolu Ligi | 2 | Counter-Strike 2 | 2-Boğaz Esports (İstanbul) |

**1NF:** `takimlar` sütununda birden fazla değer var. Her hücrede tek değer olacak şekilde satırlara ayrılır. Anahtar `(turnuva_id, takim_id)` olur.

| turnuva_id | takim_id | turnuva_adi | oyun_id | oyun_adi | takim_adi | sehir | kayit_tarihi |
|---|---|---|---|---|---|---|---|
| 1 | 1 | Valorant Sonbahar Kupası | 1 | Valorant | Ege Kartalları | İzmir | 2026-09-11 |
| 1 | 2 | Valorant Sonbahar Kupası | 1 | Valorant | Boğaz Esports | İstanbul | 2026-09-12 |
| 2 | 2 | CS2 Anadolu Ligi | 2 | Counter-Strike 2 | Boğaz Esports | İstanbul | 2026-10-11 |

**2NF:** `turnuva_adi` yalnızca `turnuva_id`'ye, `takim_adi` ve `sehir` yalnızca `takim_id`'ye bağlı. Yani anahtarın bir parçasına bağlı sütunlar var. Bunlar ayrı tablolara taşınır:

- turnuvalar (**turnuva_id**, turnuva_adi, oyun_id, oyun_adi)
- takimlar (**takim_id**, takim_adi, sehir)
- turnuva_takimlari (**turnuva_id**, **takim_id**, kayit_tarihi)

**3NF:** `turnuvalar` tablosunda `oyun_adi`, anahtara değil `oyun_id`'ye bağlı (dolaylı bağımlılık). Oyunlar da ayrılır:

- oyunlar (**oyun_id**, oyun_adi, tur)
- turnuvalar (**turnuva_id**, turnuva_adi, oyun_id, ...)

Aynı nedenle `puan_durumu` tablosunda puan, averaj ve oynanan maç sayısı tutulmaz. Bunlar galibiyet, beraberlik, mağlubiyet ve skorlardan hesaplanabildiği için `vw_puan_durumu` view'ında hesaplanır. Turnuvanın durumu da (Başlamadı, Devam ediyor, Bitti) saklanmaz, tarihlerden bulunur.

## 5. Stored procedure'ler

### Parametresiz

| Procedure | Açıklama |
|---|---|
| `sp_oyun_listele()` | Oyunları listeler. |
| `sp_takim_listele()` | Takımları oyuncu sayılarıyla listeler (LEFT JOIN, GROUP BY). |
| `sp_oyuncu_listele()` | Oyuncuları takımlarıyla, serbest olanlar dahil listeler (LEFT JOIN). |
| `sp_turnuva_listele()` | Turnuvaları oyunu, takım sayısı ve durumuyla listeler (INNER ve LEFT JOIN). |
| `sp_transfer_listele()` | Transferleri yeniden eskiye listeler. |
| `sp_basarili_takimlar()` | Toplam en az 2 galibiyeti olan takımları getirir (GROUP BY, HAVING). |
| `sp_pahali_transferler()` | Ücretli transferlerin ortalamasından pahalı olanları getirir (alt sorgu). |
| `sp_turnuvasiz_takimlar()` | Hiçbir turnuvaya kaydolmamış takımları getirir (alt sorgu). |
| `sp_arsiv_listele()` | Silinen oyuncuların arşivini listeler. |

### Parametreli

| Procedure | Parametreler | Açıklama |
|---|---|---|
| `sp_takim_ekle` | takim_adi, kisa_ad, sehir, kurulus_yili, butce | Yeni takım ekler. |
| `sp_takim_guncelle` | takim_id, takim_adi, kisa_ad, sehir, kurulus_yili, butce | Takım bilgilerini günceller. |
| `sp_takim_sil` | takim_id | Takımı siler. |
| `sp_oyuncu_ekle` | kullanici_adi, ad, soyad, dogum_tarihi, rol | Serbest oyuncu ekler. |
| `sp_oyuncu_guncelle` | oyuncu_id, kullanici_adi, ad, soyad, dogum_tarihi, rol | Oyuncu bilgilerini günceller. |
| `sp_oyuncu_sil` | oyuncu_id | Oyuncuyu siler. |
| `sp_turnuva_ekle` | oyun_id, turnuva_adi, baslangic, bitis, odul, kontenjan | Tarihleri kontrol edip turnuva ekler. |
| `sp_turnuva_sil` | turnuva_id | Sonucu girilmiş maçı olmayan turnuvayı siler. |
| `sp_turnuvaya_kaydet` | turnuva_id, takim_id | Takımı turnuvaya kaydeder. |
| `sp_kayit_sil` | turnuva_id, takim_id | Takımın turnuva kaydını siler. |
| `sp_puan_durumu` | turnuva_id | Turnuvanın puan tablosunu sıralı getirir. |
| `sp_mac_listele` | turnuva_id | Turnuvanın maçlarını ve skorlarını listeler. |
| `sp_mac_ekle` | turnuva_id, takim1_id, takim2_id, mac_tarihi | Maç ekler. |
| `sp_mac_tarih_guncelle` | mac_id, mac_tarihi | Oynanmamış maçın tarihini değiştirir. |
| `sp_mac_sil` | mac_id | Sonucu girilmemiş maçı siler. |
| `sp_sonuc_kaydet` | mac_id, skor1, skor2 | Sonucu ekler, zaten varsa düzeltir. |
| `sp_sonuc_sil` | mac_id | Maç sonucunu siler. |
| `sp_puan_isle` | mac_id, skor1, skor2, yon | Skoru puan tablosuna ekler (yon = 1) veya geri alır (yon = -1). Trigger'lar çağırır. |
| `sp_transfer_yap` | oyuncu_id, yeni_takim_id, ucret | Bütçeleri ve transfer kaydını tek transaction içinde işler, hata olursa hepsini geri alır. |
| `sp_transfer_raporu` | baslangic, bitis | İki tarih arasındaki transferleri listeler. |

## 6. Trigger'lar

| Trigger | Olay | Açıklama |
|---|---|---|
| `trg_kayit_kontrol` | BEFORE INSERT, turnuva_takimlari | Kontenjanı dolu veya bitmiş turnuvaya kaydı engeller. |
| `trg_kayit_puan_ac` | AFTER INSERT, turnuva_takimlari | Kaydolan takım için puan satırı açar. |
| `trg_kayit_sil_kontrol` | BEFORE DELETE, turnuva_takimlari | Maçı olan takımın kaydının silinmesini engeller. |
| `trg_mac_kontrol` | BEFORE INSERT, maclar | Takımların farklı ve kayıtlı, tarihin turnuva içinde olmasını zorunlu kılar. |
| `trg_mac_guncelle_kontrol` | BEFORE UPDATE, maclar | Sonucu girilmiş maçın değiştirilmesini engeller. |
| `trg_sonuc_eklendi` | AFTER INSERT, mac_sonuclari | Yeni sonucu puan tablosuna işler. |
| `trg_sonuc_guncellendi` | AFTER UPDATE, mac_sonuclari | Eski skoru geri alıp yenisini işler. |
| `trg_sonuc_silindi` | AFTER DELETE, mac_sonuclari | Silinen sonucun puanlarını geri alır. |
| `trg_transfer_kontrol` | BEFORE INSERT, transferler | Eski takımı otomatik yazar, aynı takıma transferi engeller. |
| `trg_transfer_yapildi` | AFTER INSERT, transferler | Oyuncunun takımını değiştirir. |
| `trg_oyuncu_arsivle` | AFTER DELETE, oyuncular | Silinen oyuncuyu arşive yazar. |

## 7. View, index ve kullanıcılar

**View'lar**

- `vw_puan_durumu`: Puan tablosunu takım adlarıyla verir; oynanan maç, averaj ve puanı hesaplar.
- `vw_mac_detay`: Maçları turnuva ve takım adlarıyla, varsa skorlarıyla verir.

**Index'ler**

- `idx_mac_turnuva_tarih` → `maclar (turnuva_id, mac_tarihi)`: Maçlar hep bir turnuvaya göre süzülüp tarihe göre sıralanıyor (`sp_mac_listele`). İki sütun birlikte olduğu için hem süzme hem sıralama index'ten yapılır.
- `idx_transfer_tarih` → `transferler (transfer_tarihi)`: `sp_transfer_raporu` transferleri tarih aralığına göre arıyor. Transfer sayısı arttıkça bütün tabloyu taramak yerine yalnızca o aralık okunur.

Birincil anahtar, UNIQUE ve yabancı anahtar sütunlarında MySQL zaten index oluşturduğu için bunlara ayrıca index eklenmedi.

**Kullanıcılar**

- `espor_app`: Arayüzün kullanıcısı. Yalnızca `EXECUTE` yetkisi vardır; tabloları doğrudan okuyamaz ve değiştiremez.
- `espor_rapor`: Yalnızca iki view üzerinde `SELECT` yetkisi vardır.

## 8. Kurulum

1. MAMP'i açıp Apache ve MySQL'i başlatın.
2. phpMyAdmin'de `database` klasöründeki dosyaları sırayla içe aktarın: `01_schema.sql`, `02_data.sql`, `03_procedures.sql`, `04_triggers.sql`, `05_views_indexes.sql`, `06_users.sql`.
   - `01_schema.sql`, varsa eski `espor_turnuva` veri tabanını siler.
   - Alternatif olarak `backup.sql` ve ardından `06_users.sql` içe aktarılabilir.
3. `app` klasörünü MAMP'in `htdocs` klasörüne `espor` adıyla kopyalayın.
4. MySQL portu 3306 değilse `app/inc/ayar.php` içindeki portu değiştirin (MAMP Mac'te genelde 8889).
5. Tarayıcıda `http://localhost/espor` adresini açın (MAMP Mac'te genelde `http://localhost:8888/espor`).

Arayüz için PHP 8 gerekir. Aynı adımlar XAMPP'ta da geçerlidir (port 3306).

## 9. Ekran görüntüleri

**Turnuvalar**
![Turnuvalar](docs/ekran-goruntuleri/turnuvalar.png)

**Puan durumu ve maçlar**
![Turnuva detayı](docs/ekran-goruntuleri/turnuva-detay.png)

**Takımlar**
![Takımlar](docs/ekran-goruntuleri/takimlar.png)

**Oyuncular**
![Oyuncular](docs/ekran-goruntuleri/oyuncular.png)

**Transferler**
![Transferler](docs/ekran-goruntuleri/transferler.png)

**Raporlar**
![Raporlar](docs/ekran-goruntuleri/raporlar.png)

## 10. Kullanılan yapay zekâ araçları

| Araç | Kullanım |
|---|---|
| Claude Code (Anthropic) | `app` klasöründeki PHP, CSS ve JavaScript arayüzünün geliştirilmesi |
