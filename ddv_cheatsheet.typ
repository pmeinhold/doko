#set page(paper: "a4", margin: (x: 1.8cm, y: 1.6cm), numbering: none)
#set text(lang: "de", size: 8pt, font: "DejaVu Sans", number-width: "tabular")
#set par(justify: true)

#show heading.where(level: 1): it => block(
  above: 1.4em, below: 0.7em,
  stack(
    spacing: 0.35em,
    text(size: 13pt, weight: "bold", it.body),
    line(length: 100%, stroke: 0.6pt),
  ),
)
#show heading.where(level: 2): it => block(
  above: 1.1em, below: 0.5em,
  text(size: 10.5pt, weight: "bold", it.body),
)

// Quellenverweis auf die Turnier-Spielregeln
#let tsr(..nums) = text(size: 8pt, fill: luma(40%))[(TSR #nums.pos().join(", "))]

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

#align(center)[
  #text(size: 14pt, weight: "bold")[Turnier-Spielregeln -- Cheatsheet]

  #v(-0.3em)
  #text(size: 9pt, fill: luma(35%))[
    Auszug aus den Turnier-Spielregeln (TSR) des Deutschen Doppelkopf-Verbandes e.~V. (DDV),
    Stand 21.02.2026. Die Klammerverweise nennen die zugrunde liegende TSR-Ziffer.
  ]
]

= Soli
#tbl(
  columns: (auto, 1fr, auto, auto, auto),
  align: (left, left, left, center, center),
  table.header[Soloart][Trumpf][Fehl][\#Trumpf][\#Fehl],
  [Farbsolo #tsr("2.3.5")],
  [♥~10, ♣~D, ♠~D, ♥~D, ♦~D, ♣~B, ♠~B, ♥~B,
				♦~B,
	\ As, 10, K, 9 der Trumpffarbe],
  [der Rest],
  [26 \ (♥: 24)], [22 \ (♥: 24)],

  [Damensolo #tsr("2.3.6")],
  [♣~D, ♠~D, ♥~D, ♦~D],
  [As, 10, K, B, 9],[8], [40],

  [Bubensolo #tsr("2.3.6")],
  [♣~B, ♠~B, ♥~B, ♦~B],
  [As, 10, K, D, 9],[8], [40],

  [Fleischloser \ (Asse-Solo) #tsr("2.3.7")],
  [---],
  [As, 10, K, D, B, 9],[0], [48],
)

*Pflichtsolo.*
Jeder Spieler muss pro Spielrunde (24 Spiele) ein Pflichtsolo spielen. Danach darf er Lustsoli
spielen. Wer ein Pflichtsolo spielt, hat das Aufspiel. Nach einem Pflichtsolo gibt derselbe Geber
noch einmal (außer bei Vorführung) #tsr("4.2", "4.3", "8.5.1").

*Hochzeit.*
Wer beide Kreuz Damen hält, hat eine Hochzeit.
Wer seine Hochzeit anmeldet und die ersten drei Stiche bekommt, oder sie nicht anmeldet
(Stille Hochzeit), der spielt ein Farbsolo in Karo, welches *nicht* als Pflichtsolo zählt
#tsr("4.4").

*Vorbehalte.*
Bei mehreren Vorbehalten gilt die Rangfolge 1. Pflichtsolo, 2. Lustsolo, 3. Hochzeit #tsr("4.1.5").

= An- und Absagen
#tbl(
  columns: (auto, 1fr),
  align: (left, left),
  table.header[An-/Absage][Handkarten-Minimum, wenn keine Hochzeit angemeldet ist
    oder der Klärungsstich im 1. Stich liegt #tsr("6.2.2", "6.3.4")],
  [Erstansage Re/Kontra], [11],
  [Keine 90],   [10],
  [Keine 60],   [ 9],
  [Keine 30],   [ 8],
  [schwarz],    [ 7],
  [Erwiderung Re/Kontra], [eine weniger als die entsprechende An-/Absage],
)

*Erwiderung.*
Mit Re/Kontra auf eine An-/Absage antworten ist eine Erwiderung und noch *mit einer Karte weniger*
erlaubt, als für die An-/Absage der Gegenpartei nötig war. Eine eigene Absage im Anschluss an eine
Erwiderung ist nur regelgerecht, wenn die Erwiderung auch als Erstansage rechtzeitig gewesen wäre
#tsr("6.4.4").

*Angemeldete Hochzeit.*
An-/Absagen sind erst nach Beendigung des Klärungsstiches erlaubt.
Liegt dieser im 2. (3.) Stich, verringern sich alle Kartenzahlen um 1 (2) #tsr("4.4.4", "6.4.2").

= Gewinn & Punkte
Wenn *nur* Kontra angesagt wurde, braucht die Kontra-Partei 121 Augen zum Gewinnen #tsr("7.1").
PLUS-MINUS-Wertung: die Siegerpartei erhält die Summe positiv, die Verliererpartei negativ
#tsr("7.2.2").

#tbl(
  columns: (1fr, auto),
  align: (left, right),
  table.header[Spielpunkt #tsr("7.2.2")][Wert],
  // [Gewonnen (Grundwert)], [+1],
  [Gewonnen / u. 90 / u. 60 / u. 30 / schwarz gespielt #sym.star.filled], [je +1],
  [Re / Kontra angesagt], [je +2],
  [Je Partei Keine 90 / Keine 60 / Keine 30 / schwarz abgesagt], [je +1],
  [Je Partei 120 gegen Keine 90 / 90 gegen Keine 60 / 60 gegen Keine 30 / 30 gegen schwarz erreicht
    #sym.star.filled], [je +1],
)
Erreichen beide Parteien ihr abgesagtes Ziel nicht, hat keine Partei gewonnen.
Vergeben werden dann *nur* die mit #sym.star.filled markierten Punkte sowie die Sonderpunkte
#tsr("7.1.3"). Jeder Posten zählt für die Partei, die ihn erzielt hat; beide Seiten werden
gegeneinander verrechnet, die Differenz ist der Spielwert #tsr("7.2.3").

#tbl(
  columns: (1fr, auto),
  align: (left, center),
  table.header[Sonderpunkte (nur im Normalspiel) #tsr("7.2.3")][Wert],
  [Gegen die Alten (die Kreuz Damen) gewonnen], [1],
  [Doppelkopf -- ein Stich mit 40 oder mehr Augen], [1],
  [Karo Ass (Fuchs) der Gegenpartei gefangen], [1],
  [Kreuz Bube (Karlchen) macht den letzten Stich], [1],
)

= Sonderregeln
Diese Regeln sind nicht Teil der offiziellen TSR des DDV.

*Feigheit.*
Bleibt eine Partei unter 30 (bei null) Punkten, ohne dass die Gegenpartei Keine 90 (Keine 60)
abgesagt hat, so hat sie trotz der wenigen Punkte gewonnen.
Es darf während des Spiels nicht über Feigheit gesprochen werden.
Wer eine Ansage gemacht hat oder eine Stille Hochzeit spielt, kann nicht selbst auf Feigheit
spielen. Im Solo gibt es keine Feigheit.
// Bei einer anderen Variante, falls eine Mannschaft (Re oder Kontra) mehr als 210 Punkte erzielt,
// ohne Re oder Kontra angesagt zu haben, oder spielt sie schwarz, ohne keine 90 angesagt zu haben,
// so werden die nach normaler Zählung erreichten Punkte der gegnerischen Mannschaft angerechnet.
