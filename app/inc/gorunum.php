<?php
// Sayfaların ortak görsel parçaları

const RENKLER = ['#ff7a45', '#f5c95c', '#7fd8a4', '#6cc5e8', '#f29bb7', '#c5dc6a', '#b7a8f0', '#5fd0c5', '#e8b48a', '#ff9c93', '#a9c4d6'];
const AYLAR = ['Oca', 'Şub', 'Mar', 'Nis', 'May', 'Haz', 'Tem', 'Ağu', 'Eyl', 'Eki', 'Kas', 'Ara'];

function renk(int $no): string
{
    return RENKLER[$no % count(RENKLER)];
}

// Takım adına göre kısa ad ve renk bulur, takımın armasını çizer.
function arma(?string $takimAdi, string $sinif = ''): string
{
    static $takimlar = null;
    $takimlar ??= array_column(cagir('sp_takim_listele'), null, 'takim_adi');
    $t = $takimlar[$takimAdi] ?? null;
    if (!$t) {
        return '<span class="arma bos-arma ' . $sinif . '" aria-hidden="true">–</span>';
    }
    return '<span class="arma ' . $sinif . '" style="--r:' . renk((int) $t['takim_id'] - 1) . '" aria-hidden="true">' . e($t['kisa_ad']) . '</span>';
}

function takim(?string $takimAdi, string $bos = 'Serbest'): string
{
    return '<span class="takim">' . arma($takimAdi) . '<span>' . e($takimAdi ?? $bos) . '</span></span>';
}

// Aynı oyunun turnuvaları aynı renkte görünür.
function oyunRengi(string $oyunAdi): string
{
    static $sira = null;
    $sira ??= array_column(cagir('sp_oyun_listele'), 'oyun_id', 'oyun_adi');
    return renk((int) ($sira[$oyunAdi] ?? 1) - 1);
}
