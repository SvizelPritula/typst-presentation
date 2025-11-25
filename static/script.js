document.addEventListener("DOMContentLoaded", () => {
    let image = document.querySelector(".content img");
    let nextButton = document.querySelector(".next");
    let prevButton = document.querySelector(".prev");

    async function updateImage(number) {
        image.src = `/slides/${number}.svg`;
    }

    function connect() {
        const timeoutLength = 10 * 1000;
        let socket = new WebSocket(new URL("/api/live", window.location.href));
        let timeout = setTimeout(reconnect, timeoutLength);
        let interval = setInterval(() => socket.send("ping"), timeoutLength / 2);

        function reconnect() {
            if (timeout == null) return;

            clearTimeout(timeout); timeout = null;
            clearInterval(interval); interval = null;

            socket.close();
            connect();
        }

        socket.addEventListener("message", event => {
            clearTimeout(timeout);
            timeout = setTimeout(reconnect, timeoutLength);

            if (event.data === "pong") {
                return;
            }

            let number = parseInt(event.data);

            if (isNaN(number)) {
                console.error(`Received invalid message: ${event.data}`)
            } else {
                updateImage(number)
            }
        });

        socket.addEventListener("error", event => reconnect());
    }

    async function nextSlide() {
        await fetch("/api/next", { method: "POST" });
    }

    async function prevSlide() {
        await fetch("/api/prev", { method: "POST" });
    }

    nextButton.addEventListener("click", nextSlide);
    prevButton.addEventListener("click", prevSlide);

    connect();
});
