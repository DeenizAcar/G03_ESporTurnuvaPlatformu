-- 05: View'lar ve index'ler
USE espor_turnuva;

-- Puan tablosu: galibiyet 3, beraberlik 1 puan
CREATE VIEW vw_puan_durumu AS
SELECT p.turnuva_id, p.takim_id, t.takim_adi,
       p.galibiyet + p.beraberlik + p.maglubiyet AS oynanan,
       p.galibiyet, p.beraberlik, p.maglubiyet,
       p.alinan_skor, p.verilen_skor,
       p.alinan_skor - p.verilen_skor AS averaj,
       p.galibiyet * 3 + p.beraberlik AS puan
FROM puan_durumu p
INNER JOIN takimlar t ON t.takim_id = p.takim_id;

-- Maçlar, takım adları ve varsa skorlarıyla (oynanmamış maçta skor NULL)
CREATE VIEW vw_mac_detay AS
SELECT m.mac_id, m.turnuva_id, tu.turnuva_adi, m.mac_tarihi,
       t1.takim_adi AS takim1, t2.takim_adi AS takim2,
       s.skor1, s.skor2
FROM maclar m
INNER JOIN turnuvalar tu ON tu.turnuva_id = m.turnuva_id
INNER JOIN takimlar t1 ON t1.takim_id = m.takim1_id
INNER JOIN takimlar t2 ON t2.takim_id = m.takim2_id
LEFT JOIN mac_sonuclari s ON s.mac_id = m.mac_id;

-- sp_mac_listele: turnuvaya göre filtreler, tarihe göre sıralar
CREATE INDEX idx_mac_turnuva_tarih ON maclar (turnuva_id, mac_tarihi);

-- sp_transfer_raporu: transferleri tarih aralığına göre süzer
CREATE INDEX idx_transfer_tarih ON transferler (transfer_tarihi);
