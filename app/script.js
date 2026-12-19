const pencere = document.getElementById('onay');
const evet = document.getElementById('onay-evet');
let degisti = false;    // kaydedilmemiş form değişikliği var mı
let icGecis = false;    // uygulama içinde sayfa değiştiriliyor mu

function onayIste(metin, dugme, devam) {
    document.getElementById('onay-metin').textContent = metin;
    evet.textContent = dugme;
    evet.className = dugme === 'Sil' ? 'sil dolu' : '';
    evet.onclick = () => { pencere.close(); devam(); };
    pencere.showModal();
}
document.getElementById('onay-hayir').onclick = () => pencere.close();

document.addEventListener('input', (olay) => {
    const form = olay.target.closest('form');
    if (form && form.dataset.izleme !== 'yok') degisti = true;
});

document.addEventListener('submit', (olay) => {
    const form = olay.target;
    if (form.dataset.onay) {
        olay.preventDefault();
        onayIste(form.dataset.onay, form.dataset.onayDugme, () => { icGecis = true; form.submit(); });
    } else {
        icGecis = true;
    }
});

document.addEventListener('click', (olay) => {
    const link = olay.target.closest('a[href]');
    if (!link || olay.ctrlKey || olay.metaKey || olay.shiftKey) return;
    if (degisti) {
        olay.preventDefault();
        onayIste('Kaydetmeden çıkılsın mı? Formdaki değişiklikler kaybolacak.', 'Kaydetmeden çık', () => {
            icGecis = true;
            location.href = link.href;
        });
    } else {
        icGecis = true;
    }
});

// Sekme kapatılırken tarayıcı kendi çıkış onayını gösterir.
window.addEventListener('beforeunload', (olay) => {
    if (!icGecis) olay.preventDefault();
});
window.addEventListener('pageshow', () => { icGecis = false; });
