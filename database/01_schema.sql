-- E-Spor Turnuva Platformu
-- 01: Veri tabanı ve tablolar
-- DİKKAT: espor_turnuva veri tabanı varsa silinip yeniden kurulur.

DROP DATABASE IF EXISTS espor_turnuva;
CREATE DATABASE espor_turnuva CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;
USE espor_turnuva;

-- Turnuvası düzenlenen oyunlar
CREATE TABLE oyunlar (
    oyun_id   INT AUTO_INCREMENT PRIMARY KEY,
    oyun_adi  VARCHAR(50) NOT NULL UNIQUE,
    tur       VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE takimlar (
    takim_id      INT AUTO_INCREMENT PRIMARY KEY,
    takim_adi     VARCHAR(60) NOT NULL UNIQUE,
    kisa_ad       VARCHAR(5) NOT NULL UNIQUE,
    sehir         VARCHAR(50) NOT NULL,
    kurulus_yili  INT NOT NULL,
    butce         DECIMAL(12,2) NOT NULL DEFAULT 0
) ENGINE=InnoDB;

-- takim_id boş ise oyuncu serbesttir. Takım silinince oyuncu silinmez, serbest kalır.
CREATE TABLE oyuncular (
    oyuncu_id      INT AUTO_INCREMENT PRIMARY KEY,
    takim_id       INT NULL,
    kullanici_adi  VARCHAR(30) NOT NULL UNIQUE,
    ad             VARCHAR(50) NOT NULL,
    soyad          VARCHAR(50) NOT NULL,
    dogum_tarihi   DATE NOT NULL,
    rol            VARCHAR(30) NOT NULL DEFAULT 'Yedek',
    FOREIGN KEY (takim_id) REFERENCES takimlar(takim_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE turnuvalar (
    turnuva_id        INT AUTO_INCREMENT PRIMARY KEY,
    oyun_id           INT NOT NULL,
    turnuva_adi       VARCHAR(80) NOT NULL UNIQUE,
    baslangic_tarihi  DATE NOT NULL,
    bitis_tarihi      DATE NOT NULL,
    odul              DECIMAL(12,2) NOT NULL DEFAULT 0,
    kontenjan         INT NOT NULL DEFAULT 8,
    FOREIGN KEY (oyun_id) REFERENCES oyunlar(oyun_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Ara tablo: turnuvalar N-M takimlar
CREATE TABLE turnuva_takimlari (
    turnuva_id    INT NOT NULL,
    takim_id      INT NOT NULL,
    kayit_tarihi  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (turnuva_id, takim_id),
    FOREIGN KEY (turnuva_id) REFERENCES turnuvalar(turnuva_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (takim_id) REFERENCES takimlar(takim_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Her turnuva kaydının bir puan satırı vardır (1:1). Bu tabloyu trigger'lar günceller.
-- Puan, averaj ve oynanan maç sayısı diğer sütunlardan hesaplandığı için
-- burada tutulmaz (3NF), vw_puan_durumu içinde hesaplanır.
CREATE TABLE puan_durumu (
    turnuva_id   INT NOT NULL,
    takim_id     INT NOT NULL,
    galibiyet    INT NOT NULL DEFAULT 0,
    beraberlik   INT NOT NULL DEFAULT 0,
    maglubiyet   INT NOT NULL DEFAULT 0,
    alinan_skor  INT NOT NULL DEFAULT 0,
    verilen_skor INT NOT NULL DEFAULT 0,
    PRIMARY KEY (turnuva_id, takim_id),
    FOREIGN KEY (turnuva_id, takim_id) REFERENCES turnuva_takimlari(turnuva_id, takim_id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE maclar (
    mac_id      INT AUTO_INCREMENT PRIMARY KEY,
    turnuva_id  INT NOT NULL,
    takim1_id   INT NOT NULL,
    takim2_id   INT NOT NULL,
    mac_tarihi  DATETIME NOT NULL,
    FOREIGN KEY (turnuva_id) REFERENCES turnuvalar(turnuva_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (takim1_id) REFERENCES takimlar(takim_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (takim2_id) REFERENCES takimlar(takim_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Her maçın en fazla bir sonucu olur (1:1).
-- CASCADE ile silinen satırlarda trigger çalışmadığı için RESTRICT kullanıldı:
-- önce sonuç silinir, puan tablosu düzelir, sonra maç silinebilir.
CREATE TABLE mac_sonuclari (
    mac_id         INT PRIMARY KEY,
    skor1          INT NOT NULL,
    skor2          INT NOT NULL,
    giris_zamani   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (mac_id) REFERENCES maclar(mac_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE transferler (
    transfer_id      INT AUTO_INCREMENT PRIMARY KEY,
    oyuncu_id        INT NOT NULL,
    eski_takim_id    INT NULL,
    yeni_takim_id    INT NULL,
    ucret            DECIMAL(12,2) NOT NULL DEFAULT 0,
    transfer_tarihi  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (oyuncu_id) REFERENCES oyuncular(oyuncu_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (eski_takim_id) REFERENCES takimlar(takim_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (yeni_takim_id) REFERENCES takimlar(takim_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Silinen oyuncuların kaydı. Oyuncu ve takım silinmiş olabileceği için
-- yabancı anahtar yok, o andaki bilgiler yazı olarak saklanır.
CREATE TABLE oyuncu_arsiv (
    arsiv_id        INT AUTO_INCREMENT PRIMARY KEY,
    oyuncu_id       INT NOT NULL,
    kullanici_adi   VARCHAR(30) NOT NULL,
    ad_soyad        VARCHAR(101) NOT NULL,
    son_takim       VARCHAR(60) NULL,
    silinme_tarihi  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
