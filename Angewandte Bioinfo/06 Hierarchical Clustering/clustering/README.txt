B.Bio.113 Uebung 6 — Ersatz fuer clustering.zip
====================================================

Dies ist ein SYNTHETISCHER Datensatz, NICHT die originale Stud.IP-Datei.
Die Zahlen sind fiktive, idealisierte RNA-Seq-Genexpressionswerte.

VERWENDUNG
----------
1. ZIP entpacken.
2. In R/RStudio mit setwd(".../rnaseq") in den Ordner rnaseq wechseln.
3. Die Aufgaben 2 und 3 aus dem Blatt bearbeiten.

rnaseq/
  50 Dateien pat01.csv bis pat50.csv.
  Jeweils erste Zeile: #metainformationen mit Patientenkennung.
  Danach 160 numerische Counts, eine Zahl pro Gen; Gen001 bis Gen160
  entsprechen der Zeilenreihenfolge in allen 50 Dateien.
  Diese Form ist absichtlich kompatibel mit dem abgedruckten Loesungscode:
     as.matrix(read.table(file = this_file, sep = ";", skip = 1))
  und anschliessend cbind(), dist(), hclust(), heatmap().

rnaseq_labeled/
  Gleiche 50 Patienten und identische Counts, aber Gen-IDs explizit:
     #metainformationen: Patient "Pat01"; ...
     "Gen001";123
     "Gen002";456
     ...
  Dies entspricht genauer der Beschreibung in Teilaufgabe 2(c)
  ("GenXYZ"; Anzahl Kopien). Der Musterloesungscode funktioniert
  damit JEDOCH NICHT unveraendert: die erste Spalte ist Text.
  Zum Einlesen der Counts muss man die zweite Spalte auswaehlen, z.B.
     as.matrix(read.table("pat01.csv", sep=";", skip=1)[, 2, drop=FALSE])

WICHTIGE ABWEICHUNG ZUM UNBEKANNTEN ORIGINAL
-------------------------------------------
Eine Datei mit den zwei Spalten Gene/Count liefert mit der im Blatt
gezeigten Funktion read.table() eine nicht-numerische Matrix; deshalb
wuerde dist(mat) spaeter fehlschlagen. Die beiden Varianten erlauben
sowohl die originale Programmieraufgabe (rnaseq/) als auch das explizite
Gene/Count-Dateiformat (rnaseq_labeled/) zu erproben.

Kein realer Datensatz, keine echten medizinischen Patienten. Die Daten
enthalten absichtlich ein klares, aber nicht extern markiertes Muster
von zwei Patientengruppen, damit das Cluster-Beispiel funktioniert.
Die resultierenden Gruppengroessen sind kein Beleg fuer die Loesung
zum originalen, unbekannten Stud.IP-Datensatz.
