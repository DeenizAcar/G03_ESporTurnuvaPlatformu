<?php
// Veri tabanı bağlantı ayarları.
// Port: MAMP Windows ve XAMPP'ta 3306, MAMP Mac'te genelde 8889.
return [
    'sunucu'     => '127.0.0.1',
    'port'       => getenv('ESPOR_PORT') ?: 3306,
    'veritabani' => 'espor_turnuva',
    'kullanici'  => 'espor_app',
    'sifre'      => 'Espor2026!',
];
