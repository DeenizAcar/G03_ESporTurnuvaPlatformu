-- 03: Stored procedure'ler
USE espor_turnuva;

DELIMITER $$

-- ---------- PARAMETRESİZ PROCEDURE'LER ----------

CREATE PROCEDURE sp_oyun_listele()
BEGIN
    SELECT oyun_id, oyun_adi, tur FROM oyunlar ORDER BY oyun_adi;
END $$

-- LEFT JOIN: oyuncusu olmayan takım da 0 ile listelenir
CREATE PROCEDURE sp_takim_listele()
BEGIN
    SELECT t.takim_id, t.takim_adi, t.kisa_ad, t.sehir, t.kurulus_yili, t.butce,
           COUNT(o.oyuncu_id) AS oyuncu_sayisi
    FROM takimlar t
    LEFT JOIN oyuncular o ON o.takim_id = t.takim_id
    GROUP BY t.takim_id, t.takim_adi, t.kisa_ad, t.sehir, t.kurulus_yili, t.butce
    ORDER BY t.takim_adi;
END $$

CREATE PROCEDURE sp_oyuncu_listele()
BEGIN
    SELECT o.oyuncu_id, o.kullanici_adi, o.ad, o.soyad, o.dogum_tarihi, o.rol,
           o.takim_id, t.takim_adi
    FROM oyuncular o
    LEFT JOIN takimlar t ON t.takim_id = o.takim_id
    ORDER BY o.kullanici_adi;
END $$

-- INNER JOIN (oyun) + LEFT JOIN (kayıtlar). Durum tarihlerden hesaplanır.
CREATE PROCEDURE sp_turnuva_listele()
BEGIN
    SELECT tu.turnuva_id, tu.turnuva_adi, oy.oyun_adi, tu.baslangic_tarihi, tu.bitis_tarihi,
           tu.odul, tu.kontenjan, COUNT(k.takim_id) AS takim_sayisi,
           CASE
               WHEN CURDATE() < tu.baslangic_tarihi THEN 'Başlamadı'
               WHEN CURDATE() > tu.bitis_tarihi THEN 'Bitti'
               ELSE 'Devam ediyor'
           END AS durum
    FROM turnuvalar tu
    INNER JOIN oyunlar oy ON oy.oyun_id = tu.oyun_id
    LEFT JOIN turnuva_takimlari k ON k.turnuva_id = tu.turnuva_id
    GROUP BY tu.turnuva_id, tu.turnuva_adi, oy.oyun_adi, tu.baslangic_tarihi,
             tu.bitis_tarihi, tu.odul, tu.kontenjan
    ORDER BY tu.baslangic_tarihi;
END $$

CREATE PROCEDURE sp_transfer_listele()
BEGIN
    SELECT tr.transfer_id, o.kullanici_adi, e.takim_adi AS eski_takim,
           y.takim_adi AS yeni_takim, tr.ucret, tr.transfer_tarihi
    FROM transferler tr
    INNER JOIN oyuncular o ON o.oyuncu_id = tr.oyuncu_id
    LEFT JOIN takimlar e ON e.takim_id = tr.eski_takim_id
    LEFT JOIN takimlar y ON y.takim_id = tr.yeni_takim_id
    ORDER BY tr.transfer_tarihi DESC, tr.transfer_id DESC;
END $$

-- GROUP BY + HAVING: tüm turnuvalarda toplam en az 2 galibiyeti olan takımlar
CREATE PROCEDURE sp_basarili_takimlar()
BEGIN
    SELECT t.takim_adi, COUNT(*) AS turnuva_sayisi,
           SUM(p.galibiyet) AS toplam_galibiyet,
           SUM(p.alinan_skor) AS toplam_skor
    FROM puan_durumu p
    INNER JOIN takimlar t ON t.takim_id = p.takim_id
    GROUP BY t.takim_id, t.takim_adi
    HAVING SUM(p.galibiyet) >= 2
    ORDER BY toplam_galibiyet DESC, toplam_skor DESC;
END $$

-- Alt sorgu: ücreti, ücretli transferlerin ortalamasından yüksek olanlar
CREATE PROCEDURE sp_pahali_transferler()
BEGIN
    SELECT o.kullanici_adi, y.takim_adi AS yeni_takim, tr.ucret
    FROM transferler tr
    INNER JOIN oyuncular o ON o.oyuncu_id = tr.oyuncu_id
    LEFT JOIN takimlar y ON y.takim_id = tr.yeni_takim_id
    WHERE tr.ucret > (SELECT AVG(ucret) FROM transferler WHERE ucret > 0)
    ORDER BY tr.ucret DESC;
END $$

-- Alt sorgu: hiçbir turnuvaya kaydolmamış takımlar
CREATE PROCEDURE sp_turnuvasiz_takimlar()
BEGIN
    SELECT takim_adi, sehir
    FROM takimlar
    WHERE takim_id NOT IN (SELECT takim_id FROM turnuva_takimlari)
    ORDER BY takim_adi;
END $$

CREATE PROCEDURE sp_arsiv_listele()
BEGIN
    SELECT kullanici_adi, ad_soyad, son_takim, silinme_tarihi
    FROM oyuncu_arsiv
    ORDER BY silinme_tarihi DESC;
END $$

-- ---------- TAKIM VE OYUNCU İŞLEMLERİ ----------

CREATE PROCEDURE sp_takim_ekle(
    IN p_takim_adi VARCHAR(60), IN p_kisa_ad VARCHAR(5), IN p_sehir VARCHAR(50),
    IN p_kurulus_yili INT, IN p_butce DECIMAL(12,2)
)
BEGIN
    INSERT INTO takimlar (takim_adi, kisa_ad, sehir, kurulus_yili, butce)
    VALUES (p_takim_adi, p_kisa_ad, p_sehir, p_kurulus_yili, p_butce);
END $$

CREATE PROCEDURE sp_takim_guncelle(
    IN p_takim_id INT, IN p_takim_adi VARCHAR(60), IN p_kisa_ad VARCHAR(5),
    IN p_sehir VARCHAR(50), IN p_kurulus_yili INT, IN p_butce DECIMAL(12,2)
)
BEGIN
    UPDATE takimlar
    SET takim_adi = p_takim_adi, kisa_ad = p_kisa_ad, sehir = p_sehir,
        kurulus_yili = p_kurulus_yili, butce = p_butce
    WHERE takim_id = p_takim_id;
END $$

CREATE PROCEDURE sp_takim_sil(IN p_takim_id INT)
BEGIN
    DELETE FROM takimlar WHERE takim_id = p_takim_id;
END $$

-- Yeni oyuncu serbest olarak eklenir, takıma transferle girer
CREATE PROCEDURE sp_oyuncu_ekle(
    IN p_kullanici_adi VARCHAR(30), IN p_ad VARCHAR(50), IN p_soyad VARCHAR(50),
    IN p_dogum_tarihi DATE, IN p_rol VARCHAR(30)
)
BEGIN
    INSERT INTO oyuncular (kullanici_adi, ad, soyad, dogum_tarihi, rol)
    VALUES (p_kullanici_adi, p_ad, p_soyad, p_dogum_tarihi, p_rol);
END $$

CREATE PROCEDURE sp_oyuncu_guncelle(
    IN p_oyuncu_id INT, IN p_kullanici_adi VARCHAR(30), IN p_ad VARCHAR(50),
    IN p_soyad VARCHAR(50), IN p_dogum_tarihi DATE, IN p_rol VARCHAR(30)
)
BEGIN
    UPDATE oyuncular
    SET kullanici_adi = p_kullanici_adi, ad = p_ad, soyad = p_soyad,
        dogum_tarihi = p_dogum_tarihi, rol = p_rol
    WHERE oyuncu_id = p_oyuncu_id;
END $$

CREATE PROCEDURE sp_oyuncu_sil(IN p_oyuncu_id INT)
BEGIN
    DELETE FROM oyuncular WHERE oyuncu_id = p_oyuncu_id;
END $$

-- ---------- TURNUVA VE KAYIT İŞLEMLERİ ----------

CREATE PROCEDURE sp_turnuva_ekle(
    IN p_oyun_id INT, IN p_turnuva_adi VARCHAR(80), IN p_baslangic DATE,
    IN p_bitis DATE, IN p_odul DECIMAL(12,2), IN p_kontenjan INT
)
BEGIN
    IF p_bitis < p_baslangic THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bitiş tarihi başlangıçtan önce olamaz.';
    END IF;

    INSERT INTO turnuvalar (oyun_id, turnuva_adi, baslangic_tarihi, bitis_tarihi, odul, kontenjan)
    VALUES (p_oyun_id, p_turnuva_adi, p_baslangic, p_bitis, p_odul, p_kontenjan);
END $$

CREATE PROCEDURE sp_turnuva_sil(IN p_turnuva_id INT)
BEGIN
    DELETE FROM turnuvalar WHERE turnuva_id = p_turnuva_id;
END $$

CREATE PROCEDURE sp_turnuvaya_kaydet(IN p_turnuva_id INT, IN p_takim_id INT)
BEGIN
    INSERT INTO turnuva_takimlari (turnuva_id, takim_id) VALUES (p_turnuva_id, p_takim_id);
END $$

CREATE PROCEDURE sp_kayit_sil(IN p_turnuva_id INT, IN p_takim_id INT)
BEGIN
    DELETE FROM turnuva_takimlari
    WHERE turnuva_id = p_turnuva_id AND takim_id = p_takim_id;
END $$

-- Puan hesabı vw_puan_durumu içinde yapılır (05_views_indexes.sql)
CREATE PROCEDURE sp_puan_durumu(IN p_turnuva_id INT)
BEGIN
    SELECT takim_id, takim_adi, oynanan, galibiyet, beraberlik, maglubiyet,
           alinan_skor, verilen_skor, averaj, puan
    FROM vw_puan_durumu
    WHERE turnuva_id = p_turnuva_id
    ORDER BY puan DESC, averaj DESC, alinan_skor DESC, takim_adi;
END $$

-- ---------- MAÇ VE SONUÇ İŞLEMLERİ ----------

CREATE PROCEDURE sp_mac_listele(IN p_turnuva_id INT)
BEGIN
    SELECT mac_id, mac_tarihi, takim1, takim2, skor1, skor2
    FROM vw_mac_detay
    WHERE turnuva_id = p_turnuva_id
    ORDER BY mac_tarihi;
END $$

CREATE PROCEDURE sp_mac_ekle(
    IN p_turnuva_id INT, IN p_takim1_id INT, IN p_takim2_id INT, IN p_mac_tarihi DATETIME
)
BEGIN
    INSERT INTO maclar (turnuva_id, takim1_id, takim2_id, mac_tarihi)
    VALUES (p_turnuva_id, p_takim1_id, p_takim2_id, p_mac_tarihi);
END $$

CREATE PROCEDURE sp_mac_tarih_guncelle(IN p_mac_id INT, IN p_mac_tarihi DATETIME)
BEGIN
    UPDATE maclar SET mac_tarihi = p_mac_tarihi WHERE mac_id = p_mac_id;
END $$

CREATE PROCEDURE sp_mac_sil(IN p_mac_id INT)
BEGIN
    DELETE FROM maclar WHERE mac_id = p_mac_id;
END $$

-- Sonuç yoksa ekler, varsa düzeltir
CREATE PROCEDURE sp_sonuc_kaydet(IN p_mac_id INT, IN p_skor1 INT, IN p_skor2 INT)
BEGIN
    IF p_skor1 < 0 OR p_skor2 < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Skor negatif olamaz.';
    END IF;

    IF EXISTS (SELECT 1 FROM mac_sonuclari WHERE mac_id = p_mac_id) THEN
        UPDATE mac_sonuclari SET skor1 = p_skor1, skor2 = p_skor2 WHERE mac_id = p_mac_id;
    ELSE
        INSERT INTO mac_sonuclari (mac_id, skor1, skor2) VALUES (p_mac_id, p_skor1, p_skor2);
    END IF;
END $$

CREATE PROCEDURE sp_sonuc_sil(IN p_mac_id INT)
BEGIN
    DELETE FROM mac_sonuclari WHERE mac_id = p_mac_id;
END $$

-- Sonuç trigger'larının ortak işi: bir maçın skorunu puan tablosuna işler.
-- p_yon = 1 ise sonucu ekler, p_yon = -1 ise geri alır.
CREATE PROCEDURE sp_puan_isle(IN p_mac_id INT, IN p_skor1 INT, IN p_skor2 INT, IN p_yon INT)
BEGIN
    DECLARE v_turnuva INT;
    DECLARE v_takim1 INT;
    DECLARE v_takim2 INT;

    SELECT turnuva_id, takim1_id, takim2_id INTO v_turnuva, v_takim1, v_takim2
    FROM maclar WHERE mac_id = p_mac_id;

    UPDATE puan_durumu
    SET galibiyet    = galibiyet  + IF(p_skor1 > p_skor2, p_yon, 0),
        beraberlik   = beraberlik + IF(p_skor1 = p_skor2, p_yon, 0),
        maglubiyet   = maglubiyet + IF(p_skor1 < p_skor2, p_yon, 0),
        alinan_skor  = alinan_skor  + p_skor1 * p_yon,
        verilen_skor = verilen_skor + p_skor2 * p_yon
    WHERE turnuva_id = v_turnuva AND takim_id = v_takim1;

    UPDATE puan_durumu
    SET galibiyet    = galibiyet  + IF(p_skor2 > p_skor1, p_yon, 0),
        beraberlik   = beraberlik + IF(p_skor2 = p_skor1, p_yon, 0),
        maglubiyet   = maglubiyet + IF(p_skor2 < p_skor1, p_yon, 0),
        alinan_skor  = alinan_skor  + p_skor2 * p_yon,
        verilen_skor = verilen_skor + p_skor1 * p_yon
    WHERE turnuva_id = v_turnuva AND takim_id = v_takim2;
END $$

-- ---------- TRANSFER (TRANSACTION) ----------

-- Ücret yeni takımdan düşer, eski takıma eklenir, transfer kaydı açılır.
-- Adımlardan biri hata verirse hepsi geri alınır.
-- p_yeni_takim_id NULL gönderilirse oyuncu serbest bırakılır.
CREATE PROCEDURE sp_transfer_yap(
    IN p_oyuncu_id INT, IN p_yeni_takim_id INT, IN p_ucret DECIMAL(12,2)
)
BEGIN
    DECLARE v_eski_takim INT;
    DECLARE v_butce DECIMAL(12,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_ucret < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Transfer ücreti negatif olamaz.';
    END IF;
    IF p_yeni_takim_id IS NULL AND p_ucret > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Serbest bırakılan oyuncu için ücret girilemez.';
    END IF;

    START TRANSACTION;

    SELECT takim_id INTO v_eski_takim
    FROM oyuncular WHERE oyuncu_id = p_oyuncu_id FOR UPDATE;

    IF p_yeni_takim_id IS NOT NULL THEN
        SELECT butce INTO v_butce
        FROM takimlar WHERE takim_id = p_yeni_takim_id FOR UPDATE;

        IF v_butce < p_ucret THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Takımın bütçesi bu transfer için yetersiz.';
        END IF;

        UPDATE takimlar SET butce = butce - p_ucret WHERE takim_id = p_yeni_takim_id;
        UPDATE takimlar SET butce = butce + p_ucret WHERE takim_id = v_eski_takim;
    END IF;

    INSERT INTO transferler (oyuncu_id, yeni_takim_id, ucret)
    VALUES (p_oyuncu_id, p_yeni_takim_id, p_ucret);

    COMMIT;
END $$

-- Verilen iki tarih arasındaki transferler (idx_transfer_tarih index'ini kullanır)
CREATE PROCEDURE sp_transfer_raporu(IN p_baslangic DATE, IN p_bitis DATE)
BEGIN
    SELECT tr.transfer_tarihi, o.kullanici_adi, y.takim_adi AS yeni_takim, tr.ucret
    FROM transferler tr
    INNER JOIN oyuncular o ON o.oyuncu_id = tr.oyuncu_id
    LEFT JOIN takimlar y ON y.takim_id = tr.yeni_takim_id
    WHERE tr.transfer_tarihi >= p_baslangic
      AND tr.transfer_tarihi < p_bitis + INTERVAL 1 DAY
    ORDER BY tr.transfer_tarihi;
END $$

DELIMITER ;
