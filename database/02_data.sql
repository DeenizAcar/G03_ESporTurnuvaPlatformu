-- 02: Örnek veriler
USE espor_turnuva;

-- Oyunlar
INSERT INTO oyunlar (oyun_id, oyun_adi, tur) VALUES
(1, 'Valorant', 'FPS'),
(2, 'Counter-Strike 2', 'FPS'),
(3, 'League of Legends', 'MOBA'),
(4, 'Dota 2', 'MOBA'),
(5, 'Rocket League', 'Spor'),
(6, 'EA FC 26', 'Spor'),
(7, 'PUBG Mobile', 'Battle Royale'),
(8, 'Rainbow Six Siege', 'FPS'),
(9, 'Overwatch 2', 'FPS'),
(10, 'Tekken 8', 'Dövüş');

-- Takımlar (Van Gölü Gaming henüz turnuvaya katılmadı)
INSERT INTO takimlar (takim_id, takim_adi, kisa_ad, sehir, kurulus_yili, butce) VALUES
(1, 'Ege Kartalları', 'EGK', 'İzmir', 2018, 850000),
(2, 'Boğaz Esports', 'BGZ', 'İstanbul', 2016, 1200000),
(3, 'Ankara Bozkurtlar', 'ABK', 'Ankara', 2017, 640000),
(4, 'Karadeniz Fırtınası', 'KRF', 'Trabzon', 2019, 420000),
(5, 'Toros Gaming', 'TRS', 'Adana', 2020, 380000),
(6, 'Uludağ Wolves', 'ULW', 'Bursa', 2018, 510000),
(7, 'Akdeniz Sharks', 'AKS', 'Antalya', 2021, 295000),
(8, 'Kapadokya Esports', 'KPD', 'Nevşehir', 2022, 150000),
(9, 'Anadolu Phoenix', 'ANP', 'Eskişehir', 2019, 460000),
(10, 'Marmara Titans', 'MRT', 'Kocaeli', 2020, 330000),
(11, 'Van Gölü Gaming', 'VGG', 'Van', 2023, 90000);

-- Oyuncular (son iki oyuncu serbest)
INSERT INTO oyuncular (oyuncu_id, takim_id, kullanici_adi, ad, soyad, dogum_tarihi, rol) VALUES
(1, 1, 'Kero', 'Kerem', 'Aslan', '1998-01-01', 'Kaptan'),
(2, 1, 'Emirhan35', 'Emir', 'Tunç', '2005-06-12', 'Nişancı'),
(3, 1, 'BaranX', 'Baran', 'Yıldız', '2002-11-23', 'Destek'),
(4, 2, 'Ardaflash', 'Arda', 'Keskin', '1999-04-06', 'Kaptan'),
(5, 2, 'Mertcan7', 'Mert', 'Uysal', '2006-09-17', 'Nişancı'),
(6, 2, 'Kaanon', 'Kaan', 'Erdem', '2003-02-28', 'Destek'),
(7, 3, 'Ecelia', 'Ece', 'Sönmez', '2000-07-11', 'Kaptan'),
(8, 3, 'YigitGG', 'Yiğit', 'Bulut', '2007-12-22', 'Nişancı'),
(9, 3, 'Tolgahan', 'Tolga', 'Işık', '2004-05-05', 'Destek'),
(10, 4, 'Selinight', 'Selin', 'Aksoy', '2001-10-16', 'Kaptan'),
(11, 4, 'Onurus', 'Onur', 'Çetin', '1998-03-27', 'Nişancı'),
(12, 4, 'Berkster', 'Berk', 'Güneş', '2005-08-10', 'Destek'),
(13, 5, 'Doruk1', 'Doruk', 'Şen', '2002-01-21', 'Kaptan'),
(14, 5, 'AlpWolf', 'Alp', 'Kurt', '1999-06-04', 'Nişancı'),
(15, 5, 'Melisma', 'Melis', 'Duran', '2006-11-15', 'Destek'),
(16, 6, 'Erenity', 'Eren', 'Taş', '2003-04-26', 'Kaptan'),
(17, 6, 'Batuflame', 'Batuhan', 'Ateş', '2000-09-09', 'Nişancı'),
(18, 6, 'Cemo', 'Cem', 'Yalçın', '2007-02-20', 'Destek'),
(19, 7, 'Iremix', 'İrem', 'Doğan', '2004-07-03', 'Kaptan'),
(20, 7, 'Furki', 'Furkan', 'Avcı', '2001-12-14', 'Nişancı'),
(21, 7, 'OguzK', 'Oğuz', 'Kaplan', '1998-05-25', 'Destek'),
(22, 8, 'Sarpedon', 'Sarp', 'Özkan', '2005-10-08', 'Kaptan'),
(23, 8, 'Defnella', 'Defne', 'Korkmaz', '2002-03-19', 'Nişancı'),
(24, 8, 'UmutR6', 'Umut', 'Sezer', '1999-08-02', 'Destek'),
(25, 9, 'KorayTR', 'Koray', 'Bozkurt', '2006-01-13', 'Kaptan'),
(26, 9, 'Tunax', 'Tuna', 'Acar', '2003-06-24', 'Nişancı'),
(27, 9, 'Burcu9', 'Burcu', 'Ekinci', '2000-11-07', 'Destek'),
(28, 10, 'Haliloji', 'Halil', 'Toprak', '2007-04-18', 'Kaptan'),
(29, 10, 'SerkoPro', 'Serkan', 'Polat', '2004-09-01', 'Nişancı'),
(30, 10, 'Nazgul', 'Naz', 'Yavuz', '2001-02-12', 'Destek'),
(31, NULL, 'LeventG', 'Levent', 'Güler', '1998-07-23', 'Yedek'),
(32, NULL, 'Pelinka', 'Pelin', 'Arı', '2005-12-06', 'Yedek');

-- Turnuvalar
INSERT INTO turnuvalar (turnuva_id, oyun_id, turnuva_adi, baslangic_tarihi, bitis_tarihi, odul, kontenjan) VALUES
(1, 1, 'Valorant Sonbahar Kupası', '2026-10-03', '2026-10-25', 100000, 4),
(2, 2, 'CS2 Anadolu Ligi', '2026-11-02', '2026-11-29', 150000, 6),
(3, 3, 'LoL Kış Şampiyonası', '2026-12-05', '2027-01-10', 200000, 8),
(4, 5, 'Rocket League Aralık Kupası', '2026-12-12', '2026-12-30', 40000, 4),
(5, 1, 'Valorant Yeni Yıl Turnuvası', '2027-01-08', '2027-01-31', 120000, 8),
(6, 4, 'Dota 2 Ege Open', '2027-01-15', '2027-02-07', 90000, 6),
(7, 6, 'EA FC Üniversite Kupası', '2027-02-01', '2027-02-14', 25000, 8),
(8, 7, 'PUBG Mobile Türkiye Serisi', '2027-02-10', '2027-03-01', 80000, 10),
(9, 8, 'R6 Siege Bahar Ligi', '2027-03-06', '2027-04-04', 60000, 4),
(10, 10, 'Tekken 8 Ankara Masters', '2027-03-20', '2027-03-22', 20000, 8);

-- Turnuva kayıtları (9 numaralı turnuvanın kontenjanı dolu)
INSERT INTO turnuva_takimlari (turnuva_id, takim_id, kayit_tarihi) VALUES
(1, 1, '2026-09-11 10:30:00'),
(1, 2, '2026-09-12 11:30:00'),
(1, 3, '2026-09-13 12:30:00'),
(1, 4, '2026-09-14 13:30:00'),
(2, 2, '2026-10-11 10:30:00'),
(2, 3, '2026-10-12 11:30:00'),
(2, 5, '2026-10-13 12:30:00'),
(2, 6, '2026-10-14 13:30:00'),
(3, 1, '2026-11-11 10:30:00'),
(3, 2, '2026-11-12 11:30:00'),
(3, 6, '2026-11-13 12:30:00'),
(3, 9, '2026-11-14 13:30:00'),
(4, 4, '2026-11-11 10:30:00'),
(4, 7, '2026-11-12 11:30:00'),
(4, 8, '2026-11-13 12:30:00'),
(4, 10, '2026-11-14 13:30:00'),
(5, 1, '2026-12-01 10:30:00'),
(5, 3, '2026-12-02 11:30:00'),
(5, 5, '2026-12-03 12:30:00'),
(6, 2, '2026-12-01 10:30:00'),
(6, 9, '2026-12-02 11:30:00'),
(7, 7, '2026-12-01 10:30:00'),
(7, 8, '2026-12-02 11:30:00'),
(8, 5, '2026-12-01 10:30:00'),
(8, 10, '2026-12-02 11:30:00'),
(9, 1, '2026-12-01 10:30:00'),
(9, 2, '2026-12-02 11:30:00'),
(9, 6, '2026-12-03 12:30:00'),
(9, 9, '2026-12-04 13:30:00'),
(10, 3, '2026-12-01 10:30:00');

-- Maçlar
INSERT INTO maclar (mac_id, turnuva_id, takim1_id, takim2_id, mac_tarihi) VALUES
(1, 1, 1, 2, '2026-10-03 20:00:00'),
(2, 1, 3, 4, '2026-10-04 18:00:00'),
(3, 1, 1, 3, '2026-10-10 20:00:00'),
(4, 1, 2, 4, '2026-10-11 18:00:00'),
(5, 1, 1, 4, '2026-10-17 20:00:00'),
(6, 1, 2, 3, '2026-10-25 18:00:00'),
(7, 2, 2, 3, '2026-11-02 20:00:00'),
(8, 2, 5, 6, '2026-11-08 18:00:00'),
(9, 2, 2, 5, '2026-11-14 20:00:00'),
(10, 2, 3, 6, '2026-11-15 18:00:00'),
(11, 2, 2, 6, '2026-11-22 20:00:00'),
(12, 2, 3, 5, '2026-11-29 18:00:00'),
(13, 3, 1, 2, '2026-12-05 20:00:00'),
(14, 3, 6, 9, '2026-12-12 18:00:00'),
(15, 3, 1, 6, '2026-12-13 20:00:00'),
(16, 3, 2, 9, '2026-12-26 18:00:00'),
(17, 3, 1, 9, '2026-12-27 20:00:00'),
(18, 3, 2, 6, '2027-01-09 18:00:00'),
(19, 4, 4, 7, '2026-12-12 20:00:00'),
(20, 4, 8, 10, '2026-12-13 18:00:00'),
(21, 4, 4, 8, '2026-12-18 20:00:00'),
(22, 4, 7, 10, '2026-12-27 18:00:00'),
(23, 4, 4, 10, '2026-12-28 20:00:00'),
(24, 4, 7, 8, '2026-12-30 18:00:00'),
(25, 5, 1, 3, '2027-01-08 20:00:00'),
(26, 5, 1, 5, '2027-01-16 18:00:00'),
(27, 5, 3, 5, '2027-01-23 20:00:00');

-- Oynanan maçların sonuçları
INSERT INTO mac_sonuclari (mac_id, skor1, skor2, giris_zamani) VALUES
(1, 2, 1, '2026-10-03 22:15:00'),
(2, 2, 0, '2026-10-04 22:15:00'),
(3, 2, 1, '2026-10-10 22:15:00'),
(4, 0, 2, '2026-10-11 22:15:00'),
(5, 1, 1, '2026-10-17 22:15:00'),
(6, 2, 0, '2026-10-25 22:15:00'),
(7, 2, 0, '2026-11-02 22:15:00'),
(8, 1, 1, '2026-11-08 22:15:00'),
(9, 2, 1, '2026-11-14 22:15:00'),
(10, 0, 2, '2026-11-15 22:15:00'),
(11, 1, 2, '2026-11-22 22:15:00'),
(12, 2, 0, '2026-11-29 22:15:00'),
(13, 2, 1, '2026-12-05 22:15:00'),
(14, 1, 1, '2026-12-12 22:15:00'),
(15, 0, 2, '2026-12-13 22:15:00'),
(19, 1, 3, '2026-12-12 22:15:00'),
(20, 3, 2, '2026-12-13 22:15:00'),
(21, 3, 0, '2026-12-18 22:15:00');

-- Puan durumu. Trigger dosyası bu dosyadan sonra çalıştığı için
-- yukarıdaki sonuçların karşılığı burada hazır olarak girildi.
INSERT INTO puan_durumu (turnuva_id, takim_id, galibiyet, beraberlik, maglubiyet, alinan_skor, verilen_skor) VALUES
(1, 1, 2, 1, 0, 5, 3),
(1, 2, 1, 0, 2, 3, 4),
(1, 3, 1, 0, 2, 3, 4),
(1, 4, 1, 1, 1, 3, 3),
(2, 2, 2, 0, 1, 5, 3),
(2, 3, 1, 0, 2, 2, 4),
(2, 5, 0, 1, 2, 2, 5),
(2, 6, 2, 1, 0, 5, 2),
(3, 1, 1, 0, 1, 2, 3),
(3, 2, 0, 0, 1, 1, 2),
(3, 6, 1, 1, 0, 3, 1),
(3, 9, 0, 1, 0, 1, 1),
(4, 4, 1, 0, 1, 4, 3),
(4, 7, 1, 0, 0, 3, 1),
(4, 8, 1, 0, 1, 3, 5),
(4, 10, 0, 0, 1, 2, 3),
(5, 1, 0, 0, 0, 0, 0),
(5, 3, 0, 0, 0, 0, 0),
(5, 5, 0, 0, 0, 0, 0),
(6, 2, 0, 0, 0, 0, 0),
(6, 9, 0, 0, 0, 0, 0),
(7, 7, 0, 0, 0, 0, 0),
(7, 8, 0, 0, 0, 0, 0),
(8, 5, 0, 0, 0, 0, 0),
(8, 10, 0, 0, 0, 0, 0),
(9, 1, 0, 0, 0, 0, 0),
(9, 2, 0, 0, 0, 0, 0),
(9, 6, 0, 0, 0, 0, 0),
(9, 9, 0, 0, 0, 0, 0),
(10, 3, 0, 0, 0, 0, 0);

-- Transferler (eski takımı boş olanlar serbest oyuncuydu)
INSERT INTO transferler (transfer_id, oyuncu_id, eski_takim_id, yeni_takim_id, ucret, transfer_tarihi) VALUES
(1, 4, NULL, 1, 10000, '2026-07-15 14:00:00'),
(2, 1, 3, 1, 75000, '2026-08-02 14:00:00'),
(3, 5, NULL, 2, 0, '2026-08-05 14:00:00'),
(4, 8, 1, 3, 60000, '2026-08-11 14:00:00'),
(5, 12, 7, 4, 45000, '2026-08-14 14:00:00'),
(6, 13, NULL, 5, 15000, '2026-08-20 14:00:00'),
(7, 16, 2, 6, 110000, '2026-08-27 14:00:00'),
(8, 19, 5, 7, 30000, '2026-09-01 14:00:00'),
(9, 22, 6, 8, 25000, '2026-09-03 14:00:00'),
(10, 25, 10, 9, 52000, '2026-09-08 14:00:00'),
(11, 28, 9, 10, 38000, '2026-09-09 14:00:00'),
(12, 4, 1, 2, 95000, '2026-09-10 14:00:00');

-- Daha önce silinmiş iki oyuncu
INSERT INTO oyuncu_arsiv (arsiv_id, oyuncu_id, kullanici_adi, ad_soyad, son_takim, silinme_tarihi) VALUES
(1, 33, 'GhostTR', 'Volkan Er', 'Toros Gaming', '2026-09-20 11:05:00'),
(2, 34, 'Mavis', 'Buse Tekin', NULL, '2026-10-01 16:40:00');

-- Arşivdeki numaralar tekrar kullanılmasın
ALTER TABLE oyuncular AUTO_INCREMENT = 35;
