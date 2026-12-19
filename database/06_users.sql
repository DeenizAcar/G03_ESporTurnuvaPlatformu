-- 06: Sınırlı yetkili kullanıcılar (root ile çalıştırılmalıdır)

DROP USER IF EXISTS 'espor_app'@'localhost';
DROP USER IF EXISTS 'espor_rapor'@'localhost';

-- Arayüzün kullanıcısı: tablolara doğrudan erişemez, sadece procedure çağırır
CREATE USER 'espor_app'@'localhost' IDENTIFIED BY 'Espor2026!';
GRANT EXECUTE ON espor_turnuva.* TO 'espor_app'@'localhost';

-- Rapor kullanıcısı: sadece iki view'ı okuyabilir
CREATE USER 'espor_rapor'@'localhost' IDENTIFIED BY 'Rapor2026!';
GRANT SELECT ON espor_turnuva.vw_puan_durumu TO 'espor_rapor'@'localhost';
GRANT SELECT ON espor_turnuva.vw_mac_detay TO 'espor_rapor'@'localhost';
