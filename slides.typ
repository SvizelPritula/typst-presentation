#import "lib.typ": example-list, setup, slide, todo
#set text(lang: "cs")
#show: setup

#let header = [
  ```typ
  #set page("a6", height: auto, margin: 5mm)
  #set text(lang: "cs")
  ```
]

// Úvod

#slide[
  = Úvod

  Vložit a ukázat.
  - Typst se vyslovuje "Tajpst".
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
  [
    = Jak sehnat Typst

    Ukazovat mimo editor.
  ],
  ([```url https://typst.app/play/```], [Webová aplikace (proprietární)]),
  ([```sh cargo install typst-cli```], [CLI překladač (Cargo)]),
  ([```url https://repology.org/project/typst/versions```], [Balíčky (Snap, nix, ...)]),
  ([```url https://github.com/typst/typst/releases/tag/v0.15.1```], [Binárky z GitHubu]),
  (
    [```url https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist```],
    [VS Code extention (zabudovaný překladač)],
  ),
)

#slide[
  = Odkazy

  Nechat prostor na stažení a dotazy.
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

// Základní formátování

#slide[
  = Základní formátování

  Začneme hlavičkou, více o ní později.
][#header]

#slide[
  = Základní formátování

  - Typst je na první pohled podobný Markdownu.
  - Ukázat `*`, `_`, `=`.

  Cíl:
  ```typ
  = Úvod přednášky

  Vítejte na *Smršti*!
  Během této přednášky si ukážeme, jak pracovat s jazykem _Typst_.
  ```
  #sym.dots
][
  ```typ
  Úvod přednášky

  Vítejte na Smršti!
  Během této přednášky si ukážeme, jak pracovat s jazykem Typst.
  Ukážeme si, jak s ním vysázet jednoduchý dokument,
  jak přizpůsobit jeho vzhled vaším představám,
  jak během sázení zpracovat data
  nebo jak nakreslit obrázek pomocí kódu.
  ```
]

#slide[
  = Další syntaktické prvky
][
  ```typ
  == Prerekvizity

  + Umět zapnout počítač
  + Umět používat klávesnici
  + Znát základy pravopisu
    - Znát písmena
    - Znát věty
    - Znát odstavce
  ```
][
  ````typ
  == Ukázka kódu

  ```typ
  #set page("a6", height: auto, margin: 5mm)
  #set text(lang: "cs")

  Vítejte na *Smršti*!
  ```

  ````
]

// Elementy

#slide[
  = Elementy -- obrázek

  Na rozdíl od Markdownu nemáme syntaxi pro každou situaci.
  Ukazujeme na obrázku.
][
  ```typ
  == Logo
  ```
][
  ```typ
  #image("typst.svg")
  ```
][
  ```typc
  , width: 7cm
  ```
]

#slide[
  = Elementy -- figure

  Elementy můžeme skládat.
][
  ```typ
  #figure(
    image("typst.svg", width: 7cm),
  )
  ```
]

#slide[
  = Elementy -- figure

  Ukazujeme, jak předat obsah jako parametr.
][
  ```typc
  caption: [Logo *Typstu*],
  ```
]

// Todo: Zmínit grid?

#slide[
  = Elementy -- inline

  Chceme ukázat syntaktickou zkratku pro předání contentu.
][
  ```typ
  == Důležité informace

  *Typst* je systém na sázení dokumentů s mocným integrovaným #highlight([skriptovacím jazykem]).
  ```
][
  ```typc
  (fill: red)
  ```
]

#slide[
  = Elementy -- všechno jsou elementy

  ```typ #strong[Typst]``` = ```typ *Typst*```.
][
  ```typ
  #strong[Typst]
  ```
]

// Módy

#slide[
  = Módy
][
  ````typ
  #set page("a6", height: auto, margin: 5mm)
  #set text(lang: "cs")

  #import "@preview/cetz:0.5.3"

  #align(center, cetz.canvas({
    import cetz.draw: *

    content((0, 0), name: "markup", align(center)[
      *Markup mode*
      ```typ
      = Přednáška

      Vítejte
      na *Smršti*!
      ```
    ])


  }))
  ````
][
  ````typc
    content((5, 0), name: "code", align(center)[
      *Code mode*
      ```typc
      image(
        "typst.svg",
        width: 7cm,
      )    
      ```
    ])
  ````
][
  ````typc
    line(
      (to: "markup.east", rel: (0, 0.5)),
      (to: "code.west", rel: (-0.25, 0.5)),
      mark: (end: ">", fill: black),
      stroke: (cap: "round"),
      name: "to-code",
    )
    content((to: "to-code", rel: (0, 0.25)), [`#`])
  ````
][
  ````typc
    line(
      (to: "code.west", rel: (-0.25, -0.5)),
      (to: "markup.east", rel: (0, -0.5)),
      mark: (end: ">", fill: black),
      stroke: (cap: "round"),
      name: "to-markup",
    )
    content((to: "to-markup", rel: (0, 0.25)), [`[]`])
  ````
]

// Programování

#slide[
  = Kód -- úvod

  Všechno smažeme.

  Ukážeme si, na co všichni čekají -- jak v Typstu programovat.
][#header]

#slide[
  = Kód -- počáteční kód

  Text, ze kterého budeme vycházet.
][
  ```typ
  = #emoji.floppy 39-3-1 Průměr (14 bodů)

  Kevin na půdě našel dvě čísla $a$ a $b$.
  Chtěl si je pověsit na zeď ve svém pokoji --
  jenže po pár pokusech zjistil, že se mu tam vejde jen jedno.
  Rozhodl se proto, že si na zeď pověsí číslo $c$,
  které leží přesně uprostřed mezi $a$ a $b$,
  tedy takové, aby $|a - c| = |b - c|$.

  Toto je praktická open-data úloha.
  V #underline(link("https://ksp.mff.cuni.cz/h/odevzdavatko/")[odevzdávátku])
  si necháte vygenerovat vstupy a odevzdáte příslušné výstupy.
  Záleží jen na vás, jak výstupy vyrobíte.
  ```
]

#slide[
  = Kód -- proměnné

  - Motivace: Kus dokumentu se opakuje.
  - Do bloku vložíme poslední odstavec.
][
  ```typ
  #let theoretical-info = [
    
  ]
  ```
][```typ #theoretical-info```]

#slide[
  = Kód -- proměnné

  - Proměnná nemusí obsahovat jen content.
][
  ```typ
  #let submit-link = "https://ksp.mff.cuni.cz/h/odevzdavatko/"
  ```
][```typc submit-link```]

#slide[
  = Kód -- typy

  - Základí typy, co najdeme v každém jazyce
  - Typy důležité pro sazbu dokumentů
  - Složené typy - pole, slovník

  Pak smazat.
][
  ```typ
  #42                     // Celé číslo
  #3.1415                 // Reálné číslo
  #"Hello, world!"        // Řetězec
  #true                   // Booleovská hodnota
  #none                   // Speciální značka
  ```
][
  ```typ
  #red                    // Barva
  #5cm                    // Velikost
  #[*Text*: #lorem(5)]    // Obsah
  ```
][
  ```typ
  #(1, 2, 3)              // Pole
  #(name: "Ben", age: 22) // Slovník
  ```
]

#slide[
  = Kód -- funkce
][
  ```typ
  #let task-header(code, name, points) = [
    
  ]
  ```
][
  ```typ
  = #emoji.floppy #code #name (#points bodů)
  ```
][
  ```typ
  #task-header("39-3-1", [Průměr], 14)
  ```
][
  ```typ
  #task-header("39-3-2", [Prefixové součty], 12)
  #task-header("39-3-3", [Délky palindromů], 10)
  #task-header("39-3-4", [Postův korespondenční problém], 9)
  ```
]

#slide[
  = Kód -- další funkce

  - Funkce, co nevrací content. (Asi netřeba zdůrazňovat.)
  - Funkce s blokem.

  Na konec drobný dopředný odkaz kvůli grid.
][
  ```typ #let average(a, b) = (a + b) / 2```
][
  ```typ`average(20, 26)` = #average(20, 26)```
][
  ```typ
  #let average-example(a, b) = {

  }
  ```
][
  ```typc
    let input = str(a) + " " + str(b)
    let output = str(average(a, b))

    return grid(
      columns: (1fr, 1fr),
      [
        _Ukázkový vstup_:
        #raw(input, block: true)
      ],
      [
        _Ukázkový výstup_:
        #raw(output, block: true)
      ],
    )
  ```
]

#slide[
  = Kód - seznamy a control flow
][
  ```typ
  #task-header("39-3-2", [Prefixové součty], 12)

  Sára si nedávno našla brigádu v Hroší bance.
  Bude pracovat na částečný úvazek, v různé dny jinak dlouho --
  v $i$-tý den vydělá $p_i$ hrochdolarů.
  Zajímalo by jí, kolik hrochdolarů bude mít na konci každého dne.
  Pomůžete jí?
  ```
][
  ```typ
  #let prefix-sum(values) = {

  }
  ```
][
  ```typc
    let result = ()
    let cumulative-sum = 0
  ```
][
  ```typc
    for value in values {

    }
  ```
][
  ```typc
      cumulative-sum += value
      result.push(cumulative-sum)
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
    [Vstupní pole:], [#values],
    [Prefixový součet:], [#prefix-sum(values)],
  )
  ```
]

#slide[
  = Purita

  - Nahradíme obsah `prefix-sum`.
  - Ukážeme alternativní implementaci, co mění pole.
  - `range`, `len` -- podobné Pythonu.
  - `at` je super speciální.
  - Funkce jsou čisté, ukazuje copy on write.
  - Výsledky se cachují.
][
  ```typc
    let cumulative-sum = 0

    return values
  ```
][
  ```typc
    for i in range(values.len()) {

    }
  ```
][
  ```typc
      cumulative-sum += values.at(i)
  ```
][
  ```typc
      values.at(i) = cumulative-sum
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
  #task-header("39-3-3", [Délky palindromů], 10)

  Petr si šetří na nový počítač.
  Aby získal nějaké peníze, rozhodl se, že prodá svoji množinu slov.
  Kousek od školy našel bazar, který vykupuje palindromy --
  za palindrom délky $ell$ nabízí $ell$ korun.
  Kolik korun může Kevin získat?
  ```
][
  ```typ
  _Ukázkový vstup_:

  #let array = ("radar", "hroch", "oko", "nepotopen", "polep")
  #array

  _Ukázkový výstup_:

  #array
  ```
][
  ```typc .filter(s => s == s.rev())```
][
  ```typc .map(s => s.len())```
][
  ```typc .sum()```
]

#slide[
  = Spojování
][
  ```typ
  #let explain(words) = {
    let result = [Máme slova #words.map(emph).join([, ]). ]
    let total = 0

    for word in words {
      if word.rev() == word {
        result += [Slovo _#(word)_ je palindrom, dostaneme za něj tedy *#word.len()* korun. ]
        total += word.len()
      } else {
        result += [Slovo _#(word)_ není palindrom, prodat jej tedy nemůžeme. ]
      }
    }

    result += [Celkem jsme tedy získali *#total* korun.]
    return result
  }

  #explain(array)
  ```
][
  ```typc
    [Máme slova #words.map(emph).join([, ]). ]
    let total = 0

    for word in words {
      if word.rev() == word {
        [Slovo _#(word)_ je palindrom, dostaneme za něj tedy *#word.len()* korun. ]
        total += word.len()
      } else {
        [Slovo _#(word)_ není palindrom, prodat jej tedy nemůžeme. ]
      }
    }

    [Celkem jsme tedy získali *#total* korun.]
  ```
]

// set, show

#slide[
  = Styly -- `set`

  - Smazat vše.
  - Ukážeme nastavování vlastností.
  - Pak i na implicitních elementech.
  - Pak ukázat `page`.
][#header][
  ```typ
  = 39-4-1 Zvýrazňovač (9 bodů)

  Kevin si při řešení KSP rád důležité části zadání #highlight[zvýrazňuje],
  aby si snáze vytvořil přehled o celé úloze.
  Bohužel mu právě dopsal jeho oblíbený žlutý #highlight[zvýrazňovač].
  Naštěstí má ale v penále pestrou zásobu zvýrazňovačů různých jiných barev.
  Zajímalo by ho, která z dostupných #highlight[barev]
  je nejpodobnější jeho oblíbené žluté.
  Pomůžete mu?

  Toto je teoretická úloha.
  Není nutné ji programovat,
  #link("https://ksp.mff.cuni.cz/h/odevzdavatko/")[odevzdává] se
  pouze slovní popis algoritmu.
  Více informací #link("https://ksp.mff.cuni.cz/viz/tinfo")[zde].

  _Formát vstupu_:
  Na každém řádku najdete #highlight[tři čísla],
  která po řadě odpovádají obsahu červené, zelené a modré.
  ```
][
  ```typ #set highlight(fill: red.lighten(20%))```
][
  ```typ #set par(justify: true)```
]

#slide[
  = Styly -- `show`
][
  ```typ #show heading: set text(font: "Noto Sans")```
][
  ```typ #show link: underline```
][
  ```typ #show heading: it => [#emoji.lightbulb #it.body]```
]

#slide[
  = Styly -- Scope

  - Můžeme si vytvořit scope.
  - Ukázka s `#greeting`, vložíme dovnitř a vně --
    styly se aplikují dle místa použití, ne deklarace.
][
  ```typ
  #[
    #set text(style: "oblique")

    Toto je teoretická úloha.
    Není nutné ji programovat,
    #link("https://ksp.mff.cuni.cz/h/odevzdavatko/")[odevzdává] se
    pouze slovní popis algoritmu.
    Více informací #link("https://ksp.mff.cuni.cz/viz/tinfo")[zde].
  ]
  ```
][
  ```typ #let greeting = [Zdar KSP!]```
][
  ```typ #greeting```
]

// Layout
// Možná stačí ukázat?

#slide(
  [
    = `block`

    - Začínáme s layoutem.
    - Slouží k oddělení obashu.
  ],
  [#header],
  [
    ```typ
    #block()[
      #lorem(20)
    ]
    ```
  ],
  [```typc width: 5cm```],
  [```typc , fill: blue.lighten(20%)```],
  [```typc , inset: 5mm```],
  [```typc , radius: 5mm```],
)

#slide(
  [
    = `stack`

    - Úvod do sekce o umísťování obsahu.
    - Ukážeme cíl.
    - Nejprve ukážeme dílky, nejsou na jednom řádku.
    - Pak přidáme `stack`.
    - Pak nastavíme směr.
    - Pak dáme posledním dvoum prvkům zarovnání.
    - Pak vložíme mezery, po řadě `0.5em` a `1fr`.
    - Pak zabalíme `stack` do dalšího `stack`u.
    - Čáry splynou, přidáme spacing.
    - Mezery ve vnitřním `stack`u nahradíme voláním `h`.
  ],
  [#header],
  [```url https://ksp.mff.cuni.cz/z/ulohy/38/ksp38-z2.pdf```],
  [```typ #text(size: 12pt, emoji.floppy)```],
  [```typ = #text(size: 12pt)[38-Z2-1 Kontrola vagónů]```],
  [```typ 8 bodů```],
  [
    ```typ
    #stack(
      emoji.floppy,
      [= #text(size: 12pt)[38-Z2-1 Kontrola vagónů]],
      [8 bodů],
    )
    ```
  ],
  [```typc dir: ltr,```],
  [```typc align(bottom)```],
  [```typc 0.5em,```],
  [```typc 1fr,```],
  [
    ```typ
    #stack(
      line(length: 100%),
      line(length: 100%),
    ```
  ],
  [
    ```typc
    ,
      line(length: 100%),
      line(length: 100%),
    )
    ```
  ],
  [```typc spacing: 2pt,```],
  [```typc 4pt,```],
)

#slide[
  = Makra

  - Vložit kód.
  - Smazat `return`.
  - Použít návratovou hodnotu `if`.
][#header][
  ```typ
  #let task(name, points, opendata) = {
    let icon
    if opendata {
      icon = emoji.floppy
    } else {
      icon = emoji.lightbulb
    }

    let content = stack(
      dir: ltr,
      icon,
      0.5em,
      align(bottom)[= #text(size: 12pt)[#name]],
      1fr,
      align(bottom)[#points bodů],
    )

    return stack(
      spacing: 2pt,
      line(length: 100%),
      line(length: 100%),
      content,
      4pt,
      line(length: 100%),
      line(length: 100%),
    )
  }
  ```
][
  ```typ
  #task("38-Z2-1 Kontrola vagónů", 8, true)
  #task("38-Z2-2 Dýně", 10, true)
  #task("38-Z2-3 Písmenková polévka", 12, true)
  #task("38-Z2-4 Těžká raketa", 14, false)
  ```
][
  ```typc
  let icon = if opendata {
    emoji.floppy
  } else {
    emoji.lightbulb
  }
  ```
]

#slide[
  = `h`

  Mezi název a cenu postupně napíšeme:
  - ```typ #h(1cm)```
  - ```typ #h(1fr)```
][#header][
  ```typ
  = Mlsník
  Papita   *8 Kč* \
  Čokoláda *25 Kč* \
  Popcorn  *13 Kč* \
  Tyčinky  *13 Kč* \
  ```
][```typ #h(1cm)```][```typ #h(1fr)```]

#slide[
  = `box`

  - Pokusíme se vložit obrázek do titluku, nefunguje.
  - Zabalíme do ```typ #box(...)```.
  - ```typ #h(1fr)``` nahradíme ```typ #box(width: 1fr)```.
  - Přidáme ```typ [#repeat[.]]```
  - Přidáme mezeru mezi nadpis a seznam.
][
  ```typ
  #image("papita.svg", height: 0.65em)
  ```
][
  ```typ
  #box(width: 1fr)
  ```
][
  ```typ
  [#repeat[.]]
  ```
][
  ```typ
  #v(1cm)
  ```
]

#slide(
  [
    = `grid`

    - Sázíme ukázkový vstup a výstup.
    - Stack moc nefunguje.
    - Použijeme `grid`.
    - Musíme nastavit `columns`.
    - Můžeme nastavit `rows`, ukázat zvětšení hlavičky.
    - Nastavíme `gutter`.
    - Můžeme zvětšit obsah.
    - Změnit na `table`, odstranit `gutter`.
  ],
  [#header],
  [
    ```typ
    #stack(
      spacing: 1em,
      stack(
        dir: ltr,
        spacing: 1em,
        [_Ukázkový vstup_],
        [_Ukázkový výstup_],
      ),
      stack(
        dir: ltr,
        spacing: 1em,
        block(fill: white.darken(20%), inset: 3mm, raw("3\n1 2\n9 11\n3 -5\n")),
        block(fill: white.darken(20%), inset: 3mm, raw("3\n20\n-2\n")),
      ),
    )
    ```
  ],
  [
    ```typ
    #grid(
      [_Ukázkový vstup_], [_Ukázkový výstup_],
      block(fill: white.darken(20%), inset: 3mm, raw("3\n1 2\n9 11\n3 -5\n")),
      block(fill: white.darken(20%), inset: 3mm, raw("3\n20\n-2\n")),
    )
    ```
  ],
  [```typc columns: (1fr, 1fr),```],
  [```typc rows: (auto, auto),```],
  [```typc gutter: 1em,```],
  [```typc width: 100%, ```],
)

#slide[
  = `grid` -- span

  Existuje `grid.cell` podporující `colspan` a `rowspan`.
][
  ```typ
  #grid(
    columns: (1fr,) * 3,
    rows: (1cm,) * 3,
    gutter: 1em,
    grid.cell()[#block(fill: red, width: 100%, height: 100%)],
    grid.cell(colspan: 2)[#block(fill: green, width: 100%, height: 100%)],
    grid.cell(rowspan: 2, colspan: 2)[#block(fill: blue, width: 100%, height: 100%)],
    grid.cell()[#block(fill: yellow, width: 100%, height: 100%)],
    grid.cell()[#block(fill: purple, width: 100%, height: 100%)],
  )
  ```
]

#slide(
  [
    = `place`

    Umisťujeme:
    - Do rohu
    - Na souřadnice
    - Ke straně s offsetem
  ],
  [#header],
  [
    ```typ
    #block(width: 100%, height: 5cm, stroke: black, inset: 1mm)[

    ]
    ```
  ],
  [```typ #place(top + right)[Vpravo nahoře]```],
  [```typ #place(dx: 1cm, dy: 2cm)[1 cm doprava, 2 cm dolů]```],
  [```typ #place(center + bottom, dy: -5mm)[5 mm odspodu]```],
)

// include

#slide[
  = `include`

  - Otevřít `introduction.typ`.
  - Vložit použití.
  - Otevřít `lib.typ`.
  - Vložit `import` a kostru.
  - Vložit použití.
  - *Změnit `import` na `import: `.*
][#header][
  ```typ #title[Přednáška na Smršti]```
][
  ```typ #include "introduction.typ"```
][
  ```typ #import "lib.typ"```
][
  ```typ
  == Prerekvizity
  Musíte umět .
  ```
][
  ```typ #lib.czech-list(("zapnout počítač", "používat klávesnici", "základy pravopisu"))```
]

#slide[
  = Balíčky
][#header][
  ```typ
  #import "@preview/tiaoma:0.3.0": qrcode

  #qrcode("Smršť")
  ```
][
  ```typ
  #import "@preview/lilaq:0.5.0" as lq

  #let x = lq.linspace(-10, 10)
  #lq.diagram(
    lq.plot(x, x => calc.sin(x) * x),
  )
  ```
][
  ```typ
  #import "@preview/wrap-it:0.1.1": wrap-content
  #set par(justify: true)

  #wrap-content(
    image("cats.jpg", width: 4cm),
    lorem(200),
    align: top + right,
    column-gutter: 2em,
  )
  ```
]

// Matematika
// TODO: Není úplně jasné, kam dát.

#slide[
  = Matematika

  - Inline
  - Block
][#header][
  ```typ
  Spočítáme $1 + 1 = 2$.
  ```
][
  ```typ
  $
    24 x + 11 = 17 y^2
  $
  ```
]

#slide[
  = Math mode

  - Napsat `a b`, napsat `gamma`.
  - Vložit proměnné.
  - Ukázat alternativní možnosti.
  - Ukázat zlomky, závorky.
  - Ukázat subskript, superskript.
  - Ukázat funkce: `sin`, `sqrt`.
  - Ukázat vnořené funkce.
  - Vložit `sumones`.
  - Ukázat volání funkcí s typovanými parametry s `sumones`.
  - Ukázat zarovnání.
][
  ```typ
  #let x = 1
  #let number = 2
  ```
][
  ```typm
  x = #x \
  ```
][
  ```typm
  "number" = number \
  ```
][
  ```typ
  #let sumones(count) = {
    range(count).map(i => [$1$]).join([$+$])
  }
  ```
]

// Model

#let cat-document = ```typ
= Úvod

V této disertační práci se podíváme zblízka na kočku domácí.

= Stať

Kočka domácí je domestikovaná forma kočky plavé.

= Závěr

V této disertační práci jsme se podívali zblízka na kočku domácí.
```

#slide(
  [
    = Labely, reference
  ],
  [#header],
  [```typ #set heading(numbering: "1.")```],
  [
    #cat-document
  ],
  [```typ  <úvod>```],
  [```typ  <stať>```],
  [```typ  <závěr>```],
  [
  ],
  [```typ Viz @stať.```],
  [
    ```typ
    #figure(
      image("cats.jpg", width: 8cm),
      caption: "Kočky domácí"
    ) <kočky>
    ```
  ],
  [```typ Jak zachycuje @kočky, tak kočka domácí tráví většinu dne spánkem.```],
  [```typ #footnote[Latinsky _Felis catus_.]```],
  [```typ #outline()```],
)

#slide(
  [
    = Čítače a makra

    Jak mohou čítače fungovat, když jsou funkce čisté?
  ],
  [```typ #let attachment = [= Příloha]```],
  [```typ #attachment```],
)

#slide[
  = Stav
][#header][#cat-document][
  ```typ #let chapter = state("chapter")```
][
  ```typ #chapter.update("Úvod")```
][
  ```typ #chapter.update("Stať")```
][
  ```typ #chapter.update("Závěr")```
][
  ```typ #let chapter = state("chapter")```
][
  ```typ Kapitola: *#chapter*```
][
  ```typc .get()```
][
  ```typc context ```
][
  ```typ #let show-chapter = [Kapitola: *#context chapter.get()*]```
][
  ```typ #show-chapter```
][
  ```typ #let start-intro = chapter.update("Úvod")```
][
  ```typ #start-intro```
][
  ```typ #chapter.update(name => name + "!")```
]

#slide(
  [= Footer],
  [
    ```typ
    #set page("a6", height: 5cm, margin: 10mm)
    #set text(lang: "cs")
    #set page(footer: align(center)[
      Jste na stránce #context counter(page).get().at(0)
    ])

    #lorem(1000)
    ```
  ],
)

#slide[
  = `query`
][#header][#cat-document][
  ```typ #context query(heading)```
]

// Data loading

#slide[
  = Data loading
][#header][
  ```typ
  #let pid-stop-data = json("stops.json")
  ```
][
  ```typ
  = Zastávky v PID

  #for stop in pid-stop-data.stopGroups [
    - #stop.name
  ]
  ```
]

// Vstupy a výstupy
// TODO: Jen zmínit, že existuje.

#slide(
  [= Vstupy a výstupy],
  [#header],
  [
    ```typ
    #let result = sys.inputs.a + sys.inputs.b

    #result
    ```
  ],
  [```sh typst compile ./document.typ --input a=10 --input b=15```],
  [```sh typst query ./document.typ --input a=10 --input b=15 "<result>" --one --field value```],
  [```typ #metadata(result) <result>```],
)

// Konec

#slide[
  = Improvizace
][#header][
  ```typ
  #text(size: 4em)[Co vás zajímá?]
  ```
]
