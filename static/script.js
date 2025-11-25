document.addEventListener("DOMContentLoaded", () => {
    let image = document.querySelector(".content img");
    let nextButton = document.querySelector(".next");
    let prevButton = document.querySelector(".prev");

    async function updateImage() {
        let response = await fetch("/api/current");
        let number = await response.json();
        image.src = `/slides/${number}.svg`;
    }

    async function nextSlide() {
        await fetch("/api/next", { method: "POST" });
        await updateImage();
    }

    async function prevSlide() {
        await fetch("/api/prev", { method: "POST" });
        await updateImage();
    }

    nextButton.addEventListener("click", nextSlide);
    prevButton.addEventListener("click", prevSlide);

    updateImage();
});
