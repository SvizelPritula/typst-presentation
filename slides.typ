#import "lib.typ": example-list, setup, slide
#set text(lang: "cs")
#show: setup

#slide[
  = Úvod

  - Všechny pozdravit, představit se.
  - Zeptat se, kdo o Typstu už slyšel.
  - Budu používat VS Code extention
  - Typst akceptuje text, napsat:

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
  ```typ
  #set page("a6", height: auto, margin: 5mm)
  ```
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
  = Základní elementy

  - Na rozdíl od Markdownu nemáme syntaxi pro cokoliv.
  - Používáme `#`.
]

#example-list(
  [= Základní elementy],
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
][
  ```typ
  ```
]

#slide[
  = Kód

  - Druhý mód Typstu
][
  ```typ
  ```
]

#slide[
  = Matematika
][
  ```typ
  ```
]

#slide[
  = Show, set
][
  ```typ
  ```
]

#slide[
  = Labely, reference
][
  ```typ
  ```
]

#slide[
  = Stav, kontext
][
  ```typ
  ```
]

#slide[
  = Layout, measure
][
  ```typ
  ```
]

#slide[
  = Pluginy
][
  ```typ
  ```
]
