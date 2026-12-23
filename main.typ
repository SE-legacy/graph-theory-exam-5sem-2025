#set page(paper: "a4", columns: 2, margin: 1cm)
#set text(lang: "ru", size: 8pt, top-edge: 1em)
#set par(leading: 2pt, spacing: 3pt)

#show heading: it => block(above: 0pt, below: 3pt)[
  #set align(center)
  #set text(size: 9pt, weight: "bold")
  #set par(leading: 0pt)
  #smallcaps(it.body)
]

#for num in range(1, 4) {
  let filename = "sections/" + if num < 10 { "0" + str(num) } else { str(num) }
  block(breakable: false, below: 10pt)[#include (filename + ".typ")]
}
