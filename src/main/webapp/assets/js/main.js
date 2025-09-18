document.addEventListener("DOMContentLoaded", function() {
    const logoLink = document.querySelector("header .logo img");
    const acercaLink = document.querySelector("nav ul li:nth-child(1) a");
    const productosLink = document.querySelector("nav ul li:nth-child(2) a");
    if (!logoLink || !acercaLink || !productosLink) {
        return;
    }

    function smoothScroll(target) {
        const element = document.querySelector(target);
        if (element) {
            element.scrollIntoView({ behavior: "smooth" });
        }
    }

    logoLink.addEventListener("click", function(event) {
        event.preventDefault();
        smoothScroll(".hero");
    });

    acercaLink.addEventListener("click", function(event) {
        event.preventDefault();
        smoothScroll(".hero");
    });

    productosLink.addEventListener("click", function(event) {
        event.preventDefault();
        smoothScroll(".features");
    });

    window.addEventListener("scroll", function() {
        const header = document.querySelector("header");
        if (header) {
            header.classList.toggle("sticky", window.scrollY > 0);
        }
    });
});
