#let setup(doc) = {
  set page(width: 10cm, height: auto, margin: 5mm)

  doc
}

#let simple-slide(notes, code) = {
  let code-block = if code.has("children") { code.children.find(e => e.func() == raw) } else { none }
  let raw-code = if code-block != none { code-block.text } else { none }
  [#metadata(raw-code) <slide>]

  notes
  line(length: 100%)
  code
  pagebreak(weak: true)
}

#let slide(notes, ..codes) = {
  let codes = codes.pos()
  if codes.len() == 0 { codes = ([],) }

  for code in codes {
    simple-slide(notes, code)
  }
}
