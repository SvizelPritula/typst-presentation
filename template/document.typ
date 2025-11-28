#set page("a6", height: auto, margin: 5mm)
#set text(lang: "cs")

#text(size: 12pt, emoji.floppy)
= #text(size: 12pt)[38-Z2-1 Kontrola vagónů]
8 bodů

#stack(
  dir: ltr,
  emoji.floppy,
  [= #text(size: 12pt)[38-Z2-1 Kontrola vagónů]],
  [8 bodů],
)

#stack(
  dir: ltr,
  emoji.floppy,
  align(bottom)[= #text(size: 12pt)[38-Z2-1 Kontrola vagónů]],
  align(bottom)[8 bodů],
)

#stack(
  dir: ltr,
  emoji.floppy,
  0.5em,
  align(bottom)[= #text(size: 12pt)[38-Z2-1 Kontrola vagónů]],
  1fr,
  align(bottom)[8 bodů],
)

#stack(
  line(length: 100%),
  line(length: 100%),
  stack(
    dir: ltr,
    emoji.floppy,
    0.5em,
    align(bottom)[= #text(size: 12pt)[38-Z2-1 Kontrola vagónů]],
    1fr,
    align(bottom)[8 bodů],
  ),
  line(length: 100%),
  line(length: 100%),
)

#stack(
  spacing: 2pt,
  line(length: 100%),
  line(length: 100%),
  stack(
    dir: ltr,
    emoji.floppy,
    0.5em,
    align(bottom)[= #text(size: 12pt)[38-Z2-1 Kontrola vagónů]],
    1fr,
    align(bottom)[8 bodů],
  ),
  4pt,
  line(length: 100%),
  line(length: 100%),
)
