from sanic import Sanic, Request, text
from subprocess import run
from os import makedirs
from os.path import join

app = Sanic("TypstPaster")
app.config.SLIDE_SOURCE = "slides.typ"
app.config.SLIDES_DIR = "slides"


@app.main_process_start
async def build_images(app):
    makedirs(app.config.SLIDES_DIR, exist_ok=True)
    run(
        [
            "typst",
            "compile",
            "--format",
            "svg",
            "--",
            app.config.SLIDE_SOURCE,
            join(app.config.SLIDES_DIR, "{p}.svg"),
        ],
        check=True,
    )


@app.get("/")
async def hello_world(request: Request):
    return text(f"Hello, {request.client_ip}.")
