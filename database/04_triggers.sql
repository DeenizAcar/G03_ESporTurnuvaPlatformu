-- 04: Trigger'lar
USE espor_turnuva;

DELIMITER $$

-- 1) Kontenjanı dolan veya bitmiş turnuvaya takım kaydedilemez
CREATE TRIGGER trg_kayit_kontrol
BEFORE INSERT ON turnuva_takimlari
FOR EACH ROW
BEGIN
    DECLARE v_kontenjan INT;
    DECLARE v_bitis DATE;
    DECLARE v_kayitli INT;

    SELECT kontenjan, bitis_tarihi INTO v_kontenjan, v_bitis
    FROM turnuvalar WHERE turnuva_id = NEW.turnuva_id;

    SELECT COUNT(*) INTO v_kayitli
    FROM turnuva_takimlari WHERE turnuva_id = NEW.turnuva_id;

    IF v_bitis < CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bitmiş turnuvaya takım kaydedilemez.';
    END IF;
    IF v_kayitli >= v_kontenjan THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Turnuvanın kontenjanı dolu.';
    END IF;
END $$

-- 2) Turnuvaya kaydolan takım için puan satırı otomatik açılır
CREATE TRIGGER trg_kayit_puan_ac
AFTER INSERT ON turnuva_takimlari
FOR EACH ROW
BEGIN
    INSERT INTO puan_durumu (turnuva_id, takim_id) VALUES (NEW.turnuva_id, NEW.takim_id);
END $$

-- 3) Maçı olan takımın turnuva kaydı silinemez
CREATE TRIGGER trg_kayit_sil_kontrol
BEFORE DELETE ON turnuva_takimlari
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM maclar
               WHERE turnuva_id = OLD.turnuva_id
                 AND (takim1_id = OLD.takim_id OR takim2_id = OLD.takim_id)) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bu takımın turnuvada maçı var, kaydı silinemez.';
    END IF;
END $$

-- 4) Maç eklenirken takımlar ve tarih kontrol edilir
CREATE TRIGGER trg_mac_kontrol
BEFORE INSERT ON maclar
FOR EACH ROW
BEGIN
    DECLARE v_kayitli INT;

    IF NEW.takim1_id = NEW.takim2_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bir takım kendisiyle maç yapamaz.';
    END IF;

    SELECT COUNT(*) INTO v_kayitli
    FROM turnuva_takimlari
    WHERE turnuva_id = NEW.turnuva_id AND takim_id IN (NEW.takim1_id, NEW.takim2_id);

    IF v_kayitli < 2 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'İki takım da bu turnuvaya kayıtlı olmalı.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM turnuvalar
                   WHERE turnuva_id = NEW.turnuva_id
                     AND DATE(NEW.mac_tarihi) BETWEEN baslangic_tarihi AND bitis_tarihi) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Maç tarihi turnuva tarihleri arasında olmalı.';
    END IF;
END $$

-- 5) Sonucu girilmiş maç değiştirilemez, yeni tarih de turnuva içinde olmalıdır
CREATE TRIGGER trg_mac_guncelle_kontrol
BEFORE UPDATE ON maclar
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM mac_sonuclari WHERE mac_id = OLD.mac_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sonucu girilmiş maç değiştirilemez.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM turnuvalar
                   WHERE turnuva_id = NEW.turnuva_id
                     AND DATE(NEW.mac_tarihi) BETWEEN baslangic_tarihi AND bitis_tarihi) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Maç tarihi turnuva tarihleri arasında olmalı.';
    END IF;
END $$

-- 6) Maç sonucu girilince puan tablosu güncellenir
CREATE TRIGGER trg_sonuc_eklendi
AFTER INSERT ON mac_sonuclari
FOR EACH ROW
BEGIN
    CALL sp_puan_isle(NEW.mac_id, NEW.skor1, NEW.skor2, 1);
END $$

-- 7) Sonuç düzeltilince eski skor geri alınır, yenisi işlenir
CREATE TRIGGER trg_sonuc_guncellendi
AFTER UPDATE ON mac_sonuclari
FOR EACH ROW
BEGIN
    CALL sp_puan_isle(OLD.mac_id, OLD.skor1, OLD.skor2, -1);
    CALL sp_puan_isle(NEW.mac_id, NEW.skor1, NEW.skor2, 1);
END $$

-- 8) Sonuç silinince puanlar geri alınır
CREATE TRIGGER trg_sonuc_silindi
AFTER DELETE ON mac_sonuclari
FOR EACH ROW
BEGIN
    CALL sp_puan_isle(OLD.mac_id, OLD.skor1, OLD.skor2, -1);
END $$

-- 9) Transferde eski takım otomatik yazılır, aynı takıma transfer engellenir
CREATE TRIGGER trg_transfer_kontrol
BEFORE INSERT ON transferler
FOR EACH ROW
BEGIN
    DECLARE v_takim INT;

    SELECT takim_id INTO v_takim FROM oyuncular WHERE oyuncu_id = NEW.oyuncu_id;

    -- <=> iki taraf da NULL olduğunda da eşit sayar
    IF v_takim <=> NEW.yeni_takim_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Oyuncu zaten bu durumda, transfer yapılamaz.';
    END IF;

    SET NEW.eski_takim_id = v_takim;
END $$

-- 10) Transfer kaydı açılınca oyuncunun takımı değişir
CREATE TRIGGER trg_transfer_yapildi
AFTER INSERT ON transferler
FOR EACH ROW
BEGIN
    UPDATE oyuncular SET takim_id = NEW.yeni_takim_id WHERE oyuncu_id = NEW.oyuncu_id;
END $$

-- 11) Silinen oyuncu arşive yazılır
CREATE TRIGGER trg_oyuncu_arsivle
AFTER DELETE ON oyuncular
FOR EACH ROW
BEGIN
    INSERT INTO oyuncu_arsiv (oyuncu_id, kullanici_adi, ad_soyad, son_takim)
    VALUES (OLD.oyuncu_id, OLD.kullanici_adi, CONCAT(OLD.ad, ' ', OLD.soyad),
            (SELECT takim_adi FROM takimlar WHERE takim_id = OLD.takim_id));
END $$

DELIMITER ;
