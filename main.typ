#set page(paper: "a4", columns: 2, margin: 1cm)
#set text(lang: "ru", size: 8pt, top-edge: 1em)
#set par(leading: 2pt, spacing: 3pt)

#show heading: it => block(above: 0pt, below: 3pt)[
  #set text(size: 9pt, weight: "bold")
  #set par(leading: 0pt)
  #align(center, smallcaps(it.body))
]

#for num in range(1, 19) {
  let filename = "sections/" + if num < 10 { "0" + str(num) } else { str(num) }
  block(breakable: num == 16, below: 10pt)[#include (filename + ".typ")]
}
