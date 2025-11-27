#import "lib.typ": example-list, setup, slide, todo
#set text(lang: "cs")
#show: setup

#let header = [```typ #set page("a6", height: auto, margin: 5mm)```]

#slide[
  = Úvod

  - Všechny pozdravit, představit se.
  - Zeptat se, kdo o Typstu už slyšel.
][
  ```typ
  #set page("a5", flipped: true, margin: 5mm)
  #set text(lang: "cs")

  #align(center + horizon, image("typst.svg", width: 100%))
  ```
]

#example-list(
  [= Jak sehnat Typst],
  ([```url https://typst.app/play/```], [Webová aplikace (proprietární)]),
  ([```sh cargo install typst-cli```], [CLI překladač (Cargo)]),
  ([```url https://repology.org/project/typst/versions```], [Balíčky (Snap, nix, ...)]),
  ([```url https://github.com/typst/typst/releases/tag/v0.14.0```], [Binárky z GitHubu]),
  (
    [```url https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist```],
    [VS Code extention (zabudovaný překladač)],
  ),
)

#slide[
  = Odkazy

  Nechat prostor na stažení dotazy.
  Já budu používat rozšíření Tinymist.
][
  ```typ
  #import "@preview/tiaoma:0.3.0": qrcode
  #set page("a5", flipped: true, margin: 5mm)
  #set text(lang: "cs")

  #let links = (
    (name: "Webová aplikace", url: "https://typst.app/play/"),
    (name: "GitHub", url: "https://github.com/typst/typst/"),
    (name: "Tinymist (VS Code)", url: "https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist"),
  )

  #grid(
    columns: (1fr,) * links.len(),
    rows: (auto, auto, auto),
    align: center,
    gutter: 10mm,
    ..links.map(l => text(size: 6.5mm, weight: "bold", l.name)),
    ..links.map(l => qrcode(l.url, width: 100%)),
    ..links.map(l => text(size: 7mm, underline(l.url))),
  )
  ```
]

#slide[
  = Text

  Typst akceptuje text, napsat:

  ```
  Vítejte na Smršti!
  ```
][
  ```typ
  Během této přednášky si ukážeme, jak pracovat s jazykem Typst.
  Ukážeme si, jak s ním vysázet jednoduchý dokument,
  jak přizpůsobit jeho vzhled vaším představám,
  jak během sázení zpracovat data
  nebo jak nakreslit obrázek pomocí kódu.
  ```
]

#slide[
  = Základní formátování

  Nejprve dopředný odkaz, zvětšit stránku.

  Cíl:
  ```typ
  = Úvod přednášky

  Vítejte na *Smršti*!
  Během této přednášky si ukážeme, jak pracovat s jazykem _Typst_.
  ```
][
  #header
][
  ```typ
  Úvod přednášky
  ```
]

#slide[
  = Seznamy

  Napsat:
  ```typ
  + Znát počítače
  ```
][
  ```typ
  == Prerekvizity
  ```
][
  ```typ
  + Umět zapnout počítač
  + Umět používat klávesnici
  + Znát základy pravopisu
  ```
][
  ```typ
    - Znát písmena
    - Znát věty
    - Znát odstavce
  ```
]

#slide[
  = Kód

  Syntax highlighting v mnoha jazycích.
  Vložit titulek, napsat #raw("```py").
][
  ```py
  def build_trie(file: IO[str]) -> TrieNode:
    root = TrieNode(0, None)
    next_id = 1

    for line in file:
        line = line.strip().lower()
        if not line:
            continue

        node = root
        for char in line:
            if char in node.next_nodes:
                node = node.next_nodes[char]
            else:
                new_node = TrieNode(next_id, char)
                next_id += 1
                node.next_nodes[char] = new_node
                node = new_node

        node.is_word_end = True

    return root
  ```
]

#slide[
  = Elementy

  - Na rozdíl od Markdownu nemáme syntaxi pro cokoliv.
  - Používáme `#`.
]

#example-list(
  [= Elementy],
  ([```typ #image("cats.jpg")```], [Obrázek, první příklad]),
  ([```typ #lorem(50)```], [Parametr není text]),
  ([```typ #square(size: 3em, stroke: purple)```], [Pojmenované parametry]),
  ([```typ #strike[Přeškrtnutý text.]```], [Obsah jako parametr]),
  ([```typ #highlight(fill: red)[Zvýrazněný text.]```], [Více druhů parametrů]),
  ([```typ #emoji.hippo```], [Bez parametrů]),
  ([```typ #emph[Text kurzívou.]```], [I elementy se syntaxí mají jméno.]),
)

#slide[
  = Layoutové funkce

  - `block`
  - `stack`
  - `grid` (+ span)
  - `align`
  - `place` (+ float)
  - `box`
  - `v`, `h`
  - `repeat`
  - Praktická ukázka?

  #todo
][]

#slide[
  = Kód
  Konečně se podíváme na kód. #emoji.face.smile
][#header]

#example-list(
  [= Proměnné],
  ([```typ #let event = "Smršť"```],),
  ([```typ `event` = #event```], [Až na konec]),
  ([```typ #let year = 2025```],),
  ([```typ #let event = event + " " + str(year)```],),
  ([```typ #let event = [*Smršť*]```], [Nahradit první]),
)

#example-list(
  [= Inline funkce],
  ([```typ #let average(a, b) = (a + b) / 2```],),
  (
    [```typ
    `average(1, 3)` = #average(1, 3) \
    `average(4, 7)` = #average(4, 7) \
    ```],
  ),
)

#slide[
  = Funkce s blokem

  - Zmínit kebab-case
  - Napsat `{}`
  - Nahradit vše až na `let d = `...
  - Zmínit významy `-`
][
  ```typ
  #let solve-quadratic(a, b, c) =
  ```
][
  ```typc
    let d = calc.pow(b, 2) - 4 * a * c
    let x-1 = (-b + calc.sqrt(d)) / (2 * a)
    let x-2 = (-b - calc.sqrt(d)) / (2 * a)

    return (x-1, x-2)
  ```
][
  ```typ
  `solve-quadratic(1, 0, -2)` = #solve-quadratic(1, 0, -2) \
  `solve-quadratic(1, 0, 0)` = #solve-quadratic(1, 0, 0) \
  ```
][
  ```typc
    if d < 0 {
      return ()
    } else if d == 0 {
      return (-b / (2 * a),)
    } else {
      let x-1 = (-b + calc.sqrt(d)) / (2 * a)
      let x-2 = (-b - calc.sqrt(d)) / (2 * a)

      return (x-1, x-2)
    }
  ```
]

#slide[
  = Typy

  Nejprve nahradit obsah.
][#header]

#example-list(
  [= Typy],
  ([```typ - #42```],),
  ([```typ - #3.1415```],),
  ([```typ - #decimal("3.1415")```],),
  ([```typ - #"Hello, world!"```],),
  ([```typ - #true```],),
  ([```typ - #(1, 2, 3)```],),
  ([```typ - #(name: "Ben", age: 22)```],),
  ([```typ - #[*Text*: #lorem(5)]```],),
  ([```typ - #none```],),
  ([```typ - #red```],),
  ([```typ - #5cm```],),
  ([```typ - #(1cm + 20%)```],),
  ([```typ - #auto```],),
  ([```typ - #datetime.today()```],),
  ([```typ - #regex("[0-9]+(\\.[0-9]+)?")```],),
)

#slide[
  = Seznamy

  - Nejprve nahradit obsah.
  - Deklarace
  - Iterace
  - Modifikace
][#header][
  ```typ
  #let prefix-sum(values) = {

  }
  ```
][
  ```typc
    let result = (0,)
  ```
][
  ```typc
    for value in values {

    }
  ```
][
  ```typc
      result.push(result.last() + value)
  ```
][
  ```typc
    return result
  ```
][
  ```typ
  #let values = (1, 2, 3, 4, 5)

  #grid(
    columns: (auto, auto),
    gutter: 0.5em,
    [Pole:], [#values],
    [Prefixový součet:], [#prefix-sum(values)],
  )
  ```
]

#slide[
  = Purita

  - Vkládáme na konec.
  - `range`
  - `at`
  - Funkce jsou čisté.
  - Výsledky se cachují.
][
  ```typ
  #let clamp(values) = {

  }
  ```
][
  ```typc
    for i in range(values.len()) {

    }
  ```
][
  ```typc
      if values.at(i) > 2 {

      }
  ```
][
  ```typc
        values.at(i) = 2
  ```
][
  ```typc
    return values
  ```
][
  ```typ
  #let values = (1, 2, 3, 4, 5)

  #grid(
    columns: (auto, auto),
    gutter: 0.5em,
    [Původní pole:], [#values],
    [Omezené pole:], [#clamp(values)],
  )
  ```
][
  ```typc
    [Původní pole:], [#values],
  ```
]

#slide[
  = Lambdy
][
  ```typ
  #let values = (1, 8, 3, 4, 7)
  #let transformed = values.map(v => v * 10).filter(v => v <= 40)

  #grid(
    columns: (auto, auto),
    gutter: 0.5em,
    [Původní pole:], [#values],
    [Transformované pole:], [#transformed],
  )
  ```
]

#slide[
  = Content, spojování

  #todo
]

#slide[
  = Více souborů

  #todo
]

#slide[
  = Data loading

  #todo
]

#slide[
  = Balíčky

  #todo
][]

#slide[
  = Matematika

  #todo
][]

#slide[
  = Show, set

  #todo
][]

#slide[
  = Labely, reference

  #todo
][]

#slide[
  = Cetz

  #todo
][]

#slide[
  = Stav, kontext

  #todo
][]

#slide[
  = Layout, measure

  #todo
][]

#slide[
  = Pluginy

  #todo
][]
