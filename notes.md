# Notizen — SQL + Power BI Projekt (E-Commerce Olist)

## Kernkonzepte
- **Primärschlüssel (Primary Key)**: Spalte, die eine Zeile eindeutig identifiziert
- **Fremdschlüssel (Foreign Key)**: Spalte, die auf den Primärschlüssel einer anderen Tabelle verweist
- **Composite Primary Key**: nötig, wenn eine einzelne Spalte nicht eindeutig ist (z. B. order_id + order_item_id)
## SQL-Analysen: Aggregations- und Verknüpfungskonzepte
- **Aggregatfunktionen**: COUNT() zählt Zeilen, SUM() summiert Werte, AVG() berechnet den Durchschnitt, MAX()/MIN() finden den höchsten/niedrigsten Wert
- **GROUP BY**: gruppiert Zeilen nach einer Spalte und wendet die Aggregatfunktion pro Gruppe an (z. B. Anzahl Bestellungen pro Status). Jede Spalte im SELECT muss entweder im GROUP BY stehen oder in einer Aggregatfunktion
- **WHERE vs. GROUP BY**: WHERE liefert einen einzelnen Wert für eine bekannte, feste Bedingung; GROUP BY liefert die Verteilung über alle möglichen Werte einer Spalte
- **ORDER BY**: sortiert das Ergebnis (DESC = absteigend, ASC = aufsteigend)
- **JOIN**: verknüpft zwei (oder mehr) Tabellen über eine gemeinsame Spalte (meist Primär-/Fremdschlüssel), z. B. orders + customers über customer_id
- **Tabellen-Alias** (z. B. `orders o`, `customers c`): kürzt Tabellennamen ab, damit Spalten eindeutig referenziert werden können (o.order_id vs. c.customer_id)
- **DATE_TRUNC('month', ...)**: rundet ein Datum auf den Monatsanfang, nützlich um Werte pro Monat zu gruppieren
- **ROUND(..., 2)**: rundet ein Zahlenergebnis auf 2 Nachkommastellen

## Häufige Datentyp-Entscheidungen
- Alphanumerische IDs ohne Bindestriche → VARCHAR(32), nicht UUID
- Beträge mit Dezimalstellen → NUMERIC(10,2)
- Freitext variabler Länge → TEXT statt VARCHAR

## Typische Syntaxfehler
- Fehlendes Komma zwischen Spalten
- Trailing comma nach der letzten Spalte
- Semikolon statt Komma mitten in der Definition
- Tabellenname muss bei DROP und CREATE übereinstimmen (Singular/Plural)

## Power BI: Kernkonzepte
- **Datenmodell / Beziehungen**: Power BI erkennt Beziehungen meist automatisch anhand von Fremdschlüsseln; fehlende Beziehungen lassen sich per Drag & Drop zwischen zwei Spalten manuell erstellen (Kardinalität meist "Viele-zu-Eins", Kreuzfilterrichtung "Einzeln")
- **DAX-Measures**: wiederverwendbare Berechnungen im Datenmodell (wie Excel-Formeln, aber für das ganze Modell). Werden über "Neues Measure" auf einer Tabelle erstellt
- **Tabellennamen mit Leerzeichen in DAX**: müssen in einfache Anführungszeichen gesetzt werden, z. B. `'public order_payments'[payment_value]`, da PostgreSQL-Tabellen mit Schema-Präfix (public) importiert werden
- **Wichtige DAX-Funktionen verwendet**:
  - `SUM(tabelle[spalte])` — Summe
  - `DISTINCTCOUNT(tabelle[spalte])` — eindeutige Anzahl
  - `AVERAGE(tabelle[spalte])` — Durchschnitt
  - `DIVIDE([measure1], [measure2])` — sichere Division (vermeidet Fehler bei Division durch 0)
- **Datumshierarchie**: Power BI erstellt bei Datumsfeldern automatisch eine Hierarchie (Jahr/Quartal/Monat/Tag); für monatliche Trends muss die Ebene "Monat" gewählt werden (Jahr/Quartal/Tag über das X entfernen)
- **Visualisierungstypen verwendet**: Kartenvisual (Karte, für einzelne KPIs), Balkendiagramm (Kategorien vergleichen), Liniendiagramm (zeitlicher Verlauf)

## Projektstruktur (Repo)

OLIST-ECOMMERCE-SQL-POWE.../
├── archive/          (tes CSV)
├── sql/
│   ├── analysis_queries.sql
│   └── create_tables.sql
├── dashboard.pbix
├── notes.md
├── projektprotokoll.md
└── README.md
- Rohdaten (CSV) werden nicht auf GitHub hochgeladen (Dateigrößenlimit 100 MB) — stattdessen Verweis auf die Kaggle-Quelle im README