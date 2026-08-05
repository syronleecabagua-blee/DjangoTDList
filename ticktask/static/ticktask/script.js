// ===============================
// SmartTask Liquid Glass
// ===============================

const body = document.body;
const themeButton = document.getElementById("themeButton");

// Load saved theme
const savedTheme = localStorage.getItem("theme");

if (savedTheme === "dark") {
    body.classList.add("dark");
    if (themeButton) {
        themeButton.innerHTML = '<i class="bi bi-sun-fill"></i>';
    }
} else {
    body.classList.remove("dark");
    if (themeButton) {
        themeButton.innerHTML = '<i class="bi bi-moon-stars-fill"></i>';
    }
}

// Toggle theme
if (themeButton) {
    themeButton.addEventListener("click", () => {

        body.classList.toggle("dark");

        if (body.classList.contains("dark")) {

            localStorage.setItem("theme", "dark");

            themeButton.innerHTML =
                '<i class="bi bi-sun-fill"></i>';

        } else {

            localStorage.setItem("theme", "light");

            themeButton.innerHTML =
                '<i class="bi bi-moon-stars-fill"></i>';

        }

    });
}

// Page animation
window.addEventListener("load", () => {

    document.body.style.opacity = "1";

});

// Animate cards
const cards = document.querySelectorAll(".task-card");

cards.forEach((card, index) => {

    card.style.opacity = "0";

    card.style.transform = "translateY(40px)";

    setTimeout(() => {

        card.style.transition = ".6s";

        card.style.opacity = "1";

        card.style.transform = "translateY(0)";

    }, index * 100);

});