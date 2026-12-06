// Gemeinsame Formatierung und Makros für die Doppelkopf-Dokumente.
//
// Verwendung:
//   #import "conf.typ": conf, tbl, tsr
//   #show: conf.with(title: [...], subtitle: [...])
//
// title und subtitle sind optional; ohne title wird kein Kopf gesetzt.

// Quellenverweis auf die Turnier-Spielregeln, z. B. #tsr("4.1.5", "8.6")
#let tsr(..nums) = text(size: 8pt, fill: luma(40%))[(TSR #nums.pos().join(", "))]

// Tabelle ohne Senkrechte: Kopfzeile grau, darunter eine kräftigere Trennlinie
#let tbl(..args) = table(
  stroke: (x, y) => (
    top: if y == 0 { 0.8pt } else if y == 1 { 0.5pt } else { 0.3pt },
    bottom: 0.8pt,
    x: none,
  ),
  fill: (x, y) => if y == 0 { luma(92%) },
  inset: (x: 6pt, y: 4.5pt),
  ..args,
)

#let conf(title: none, subtitle: none, body) = {
  set page(paper: "a4", margin: (x: 1.8cm, y: 1.6cm), numbering: none)
  set text(lang: "de", size: 8pt, font: "DejaVu Sans", number-width: "tabular")
  set par(justify: true)

  show heading.where(level: 1): it => block(
    above: 1.4em, below: 0.7em,
    stack(
      spacing: 0.35em,
      text(size: 13pt, weight: "bold", it.body),
      // line(length: 100%, stroke: 0.6pt),
    ),
  )
  show heading.where(level: 2): it => block(
    above: 1.1em, below: 0.5em,
    text(size: 10.5pt, weight: "bold", it.body),
  )

  if title != none {
    align(center, {
      text(size: 14pt, weight: "bold", title)
      if subtitle != none {
        parbreak()
        v(-0.3em)
        text(size: 9pt, fill: luma(35%), subtitle)
      }
    })
  }

  body
}
