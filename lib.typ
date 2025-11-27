#let setup(doc) = {
  set page(width: 10cm, height: auto, margin: 5mm)

  doc
}

#let simple-slide(notes, code) = {
  let children = if code.has("children") { code.children } else { (code,) }
  let code-block = children.find(e => e.func() == raw)
  let raw-code = if code-block != none { code-block.text } else { none }
  [#metadata(raw-code) <slide>]

  notes
  if raw-code != none {
    line(length: 100%)
    code
  }
  pagebreak(weak: true)
}

#let slide(notes, ..codes) = {
  let codes = codes.pos()
  if codes.len() == 0 { codes = ([],) }

  for code in codes {
    simple-slide(notes, code)
  }
}

#let example-list(title, ..content) = {
  let examples = content.pos()

  for i in range(examples.len()) {
    slide(
      [
        #title

        #list(..examples
          .enumerate()
          .map(
            ((j, (example, comment))) => {
              let content = [#example -- #comment]

              if i == j [
                *#content*
              ] else [
                #set text(fill: black.lighten(50%))
                #set raw(theme: none)
                #content
              ]
            },
          ))
      ],
      examples.at(i).at(0),
    )
  }
}
