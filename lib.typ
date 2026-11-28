#let setup(doc) = {
  set page(width: 8cm, height: auto, margin: 5mm)

  doc
}

#let simple-slide(notes, code) = {
  let children = if code.has("children") { code.children } else { (code,) }
  let code-block = children.find(e => e.func() == raw)
  let raw-code = if code-block != none { code-block.text } else { none }
  [#metadata(raw-code) <slide>]

  notes
  if raw-code != none {
    context line(start: (0% - page.margin, 0pt), end: (100% + page.margin, 0pt))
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
            ((j, array)) => {
              let content = if array.len() == 2 {
                let (example, comment) = array
                [#example -- #comment]
              } else {
                array.at(0)
              }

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

#let todo = text(size: 3em, highlight(fill: red)[TODO])
