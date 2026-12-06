#import "conf.typ": conf, tbl, tsr
#show: conf.with(
  title: [Turnier-Spielregeln -- Cheatsheet],
  subtitle: [
    Auszug aus den Turnier-Spielregeln (TSR) des Deutschen Doppelkopf-Verbandes e.~V. (DDV),
    Stand 21.02.2026. Die Klammerverweise nennen die zugrunde liegende TSR-Ziffer.
  ],
)

= Soli
#tbl(
  columns: (auto, 1fr, auto, auto, auto),
  align: (left, left, left, center, center),
  table.header[Soloart][Trumpf][Fehl][\#Trumpf][\#Fehl],
  [Farbsolo #tsr("2.3.5")],
  [♥~10, ♣~D, ♠~D, ♥~D, ♦~D, ♣~B, ♠~B, ♥~B,
				♦~B,
	\ Ass, 10, K, 9 der Trumpffarbe],
  [der Rest],
  [26 \ (♥: 24)], [22 \ (♥: 24)],

  [Damensolo #tsr("2.3.6")],
  [♣~D, ♠~D, ♥~D, ♦~D],
  [Ass, 10, K, B, 9],[8], [40],

  [Bubensolo #tsr("2.3.6")],
  [♣~B, ♠~B, ♥~B, ♦~B],
  [Ass, 10, K, D, 9],[8], [40],

  [Fleischloser \ (Asse-Solo) #tsr("2.3.7")],
  [---],
  [Ass, 10, K, D, B, 9],[0], [48],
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
  table.header[An-/Absage #tsr("6.2.2", "6.3.4")][
    Handkarten-Minimum (wenn keine Hochzeit angemeldet oder 1. Stich = Klärungsstich)],
  [Erstansage Re/Kontra], [11],
  [Keine 90],             [10],
  [Keine 60],             [ 9],
  [Keine 30],             [ 8],
  [Kein Stich (Schwarz)], [ 7],
  [Erwiderung Re/Kontra], [eine weniger als die entsprechende An-/Absage],
)

*Erwiderung.*
Mit Re/Kontra auf eine An-/Absage antworten ist eine Erwiderung und noch *mit einer Karte weniger*
erlaubt, als für die An-/Absage der Gegenpartei nötig war. Eine eigene Absage im Anschluss an eine
Erwiderung ist nur erlaubt, wenn die Erwiderung auch als Erstansage rechtzeitig gewesen wäre
#tsr("6.4.4").

*Angemeldete Hochzeit.*
An-/Absagen sind erst nach Beendigung des Klärungsstiches erlaubt.
Liegt dieser im 2. (3.) Stich, verringern sich alle Kartenzahlen um 1 (2) #tsr("4.4.4", "6.4.2").

= Gewinn & Punkte
#tbl(
  columns: (auto, 1fr, auto),
  align: (left, left, right),
  table.header[Spielpunkt #tsr("7.2.2")][Stufen][Wert],
  [Gespielt], [Gewonnen | u. 90 | u. 60 | u. 30 | Schwarz #sym.star.filled], [je 1],
  [Angesagt], [Re | Kontra], [je 2],
  [Abgesagt (je Partei)], [ Keine 90 | Keine 60 | Keine 30 | Schwarz], [je 1],
  [Gegen Absage Erreicht (je Partei)], [120 gg. Keine 90 | 90 gg. Keine 60 | 60 gg. Keine 30 | 30 gg. Schwarz
    #sym.star.filled], [je 1],
)
*Plus-Minus-Wertung.*
Die Siegerpartei erhält die Summe positiv, die Verliererpartei negativ #tsr("7.2.2").

*Kontra mit 121 Augen.*
Wenn *nur* Kontra angesagt wurde, braucht die Kontra-Partei 121 Augen zum Gewinnen #tsr("7.1").

*Kein Gewinner.*
Erreichen beide Parteien ihr abgesagtes Ziel nicht, hat keine Partei gewonnen.
Vergeben werden dann *nur* die mit #sym.star.filled markierten Punkte sowie die Sonderpunkte
#tsr("7.1.3"). Jeder Posten zählt für die Partei, die ihn erzielt hat; beide Seiten werden
gegeneinander verrechnet, die Differenz ist der Spielwert #tsr("7.2.3").

#tbl(
  columns: (1fr, auto),
  align: (left, right),
  table.header[Sonderpunkte (nur im Normalspiel) #tsr("7.2.3")][Wert],
  [Gegen die Alten (die Kreuz Damen) gewonnen], [1],
  [Doppelkopf -- ein Stich mit 40 oder mehr Augen], [je 1],
  [Karo Ass (Fuchs) der Gegenpartei gefangen], [je 1],
  [Kreuz Bube (Karlchen) macht den letzten Stich], [1],
)
