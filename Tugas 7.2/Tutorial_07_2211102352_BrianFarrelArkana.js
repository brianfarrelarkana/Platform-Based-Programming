// 2211102352|Brian Farrel Arkana
function jmlBilGanjil(min, max) {
    let jml = 0;
    let bilGanjil = [];

    for (let i = min; i <= max; i++) {
        if (i % 2 !== 0) {
            jml += i;
            bilGanjil.push(i);
        }
    }
    return {
        jml: jml,
        bilGanjil: bilGanjil
    };
}

document.getElementById('formJmlBilGanjil').addEventListener('submit', function (event) {
    event.preventDefault();

    const min = parseInt(document.getElementById('min').value, 10);
    const max = parseInt(document.getElementById('max').value, 10);

    const divHasil = document.getElementById('hasil');

    if (isNaN(min) || isNaN(max)) {
        divHasil.textContent = "Bilangan tidak valid";
        return;
    }

    if (min > max) {
        divHasil.textContent = "Bilangan min harus kurang dari atau sama dengan max";
        return;
    }

    const hasil = jmlBilGanjil(min, max);
    const rincianBilGanjil = hasil.bilGanjil.join(" + ");
    divHasil.textContent = `Hasil penjumlahan bilangan ganjil antara ${min} dan ${max} adalah: ${hasil.jml} (${rincianBilGanjil})`;
});