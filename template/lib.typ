#let czech-list(values) = {
  for (i, value) in values.enumerate() {
    [#value]

    if i < values.len() - 2 {
      [, ]
    } else if i == values.len() - 2 {
      [ a ]
    }
  }
}
