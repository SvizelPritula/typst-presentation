#let setup(doc) = {
  set page(width: 10cm, height: auto, margin: 5mm)

  doc
}

#let slide(notes, code) = [
  #metadata(code.children.find(e => e.func() == raw).text) <slide>

  #notes
  #line(length: 100%)
  #code
  #pagebreak(weak: true)
]
