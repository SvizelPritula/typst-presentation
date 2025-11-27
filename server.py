from typing import Callable
from sanic import Sanic, Request, json, empty, Websocket
from multiprocessing import Value
from subprocess import run
from os import makedirs
from os.path import join
from json import loads
from pyperclip import copy
from pynput.keyboard import Listener, Key, KeyCode

app = Sanic("TypstPaster")
app.config.SLIDE_SOURCE = "slides.typ"
app.config.SLIDES_DIR = "slides"
app.config.NEXT_KEY_VKS = (269025201,)

app.static("/", "static", index="index.html", name="static")
app.static("/slides/", app.config.SLIDES_DIR, name="slides")


@app.main_process_start
async def build_images(app: Sanic):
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


@app.before_server_start
@app.main_process_start
async def get_slide_metadata(app: Sanic):
    makedirs(app.config.SLIDES_DIR, exist_ok=True)
    result = run(
        [
            "typst",
            "query",
            "--field",
            "value",
            "--",
            app.config.SLIDE_SOURCE,
            "<slide>",
        ],
        check=True,
        capture_output=True,
    )
    app.ctx.slides = loads(result.stdout)


@app.main_process_start
async def add_state(app: Sanic):
    app.shared_ctx.slide = Value("i", 1)


def process_slide(slide: str | None):
    if slide is not None:
        copy(slide)


def change_slide(app: Sanic, func: Callable[[int], int]):
    shared = app.shared_ctx.slide
    slides = app.ctx.slides

    with shared.get_lock():
        new_value = func(shared.value)

        if 1 <= new_value <= len(slides):
            shared.value = new_value
        else:
            return

    process_slide(slides[new_value - 1])


@app.main_process_start
async def setup_keyboard(app: Sanic):
    def on_press(key: Key | KeyCode | None):
        if isinstance(key, KeyCode) and key.vk in app.config.NEXT_KEY_VKS:
            change_slide(app, lambda s: s + 1)

    listener = Listener(on_press=on_press)
    listener.start()


@app.main_process_start
async def copy_first(app):
    process_slide(app.ctx.slides[0])


@app.post("/api/next")
async def next_slide(request: Request):
    change_slide(request.app, lambda s: s + 1)
    return empty()


@app.post("/api/prev")
async def prev_slide(request: Request):
    change_slide(request.app, lambda s: s - 1)
    return empty()


@app.get("/api/current")
async def index(request: Request):
    slide = request.app.shared_ctx.slide.value
    return json(slide)


@app.websocket("/api/live")
async def feed(request: Request, ws: Websocket):
    prev_value = None

    while True:
        value = app.shared_ctx.slide.value
        if value != prev_value:
            await ws.send(str(value))
            prev_value = value

        data = await ws.recv(timeout=1 / 100)

        if data == "ping":
            await ws.send("pong")
