// 2211102352|Brian Farrel Arkana
let centerAlign = false;
let boxColor = false;
const box1 = document.querySelector('.grid .box');

function toggleTextAlignment() {
    const boxes = document.querySelectorAll('.box');
    boxes.forEach(box => {
        if (!centerAlign) {
            box.classList.add('centered-text');
        } else {
            box.classList.remove('centered-text');
        }
    });
    centerAlign = !centerAlign;
}

function toggleBoxColor() {
    if (!boxColor) {
        box1.style.backgroundColor = 'purple';
    } else {
        box1.style.backgroundColor = 'limegreen';
    }
    boxColor = !boxColor;
}