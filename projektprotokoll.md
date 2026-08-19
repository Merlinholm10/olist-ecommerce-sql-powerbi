# Projekt: E-Commerce Verkaufsanalyse (Olist)

## Projektgegenstand

Analyse eines brasilianischen E-Commerce-Datensatzes (Olist) mithilfe von SQL und Power BI, um Verkaufs-, Kunden- und Produktdaten auszuwerten.

## Projektziele

- SQL-Grundlagen praktisch anwenden (Tabellenmodellierung, Joins, Aggregation)
- Ein interaktives Power BI Dashboard erstellen
- Ergebnisse für Portfolio (GitHub, LinkedIn, Lebenslauf) dokumentieren

## Ablauf Projekt

1. Datenbeschaffung (Kaggle-Datensatz)
2. Datenbankmodellierung \& Tabellenerstellung (PostgreSQL)
3. CSV-Import
4. SQL-Analysen (Aggregationen, Joins, Kennzahlen)
5. Power BI: Datenmodell \& Dashboard
6. Dokumentation \& Veröffentlichung (GitHub, README)

## Protokolle

### 04.08.2026

- Datensatz von Kaggle heruntergeladen (9 CSV-Dateien)
- Datenbank `ecommerce\_project` in PostgreSQL erstellt
- Tabellen identifiziert (7 Haupttabellen): customers, orders, order_items, products, sellers, order_payments, order_reviews
- Beginn der Tabellenerstellung

### 06.08.2026

- Alle 7 Tabellen erfolgreich in PostgreSQL erstellt (Datenbank: `ecommerce\_project`): customers, orders, order_items, products, sellers, order_payments, order_reviews

**Wichtige technische Erkenntnisse**

- Datentyp für IDs: Die IDs im Olist-Datensatz (z. B. customer_id, order_id) sind alphanumerisch ohne Bindestriche (z. B. 9ef432eb6251297304e76186b10a928d) — daher VARCHAR(32) statt UUID (UUID erwartet ein Format mit Bindestrichen)
- Zusammengesetzter Primärschlüssel (Composite Primary Key): Tabellen wie order_items, order_payments und order_reviews brauchen einen Primärschlüssel aus 

mehreren Spalten (z. B. PRIMARY KEY (order_id, order_item_id)), da eine einzelne Spalte dort nicht eindeutig ist — z. B. kann eine Bestellung mehrere Artikel oder mehrere Zahlungen haben

- DROP TABLE IF EXISTS: Vor jedem CREATE TABLE sinnvoll, um Fehler wie "relation already exists" zu vermeiden, falls die Tabelle neu erstellt werden muss
- Typische Syntaxfehler, die mir passiert sind: fehlendes Komma zwischen Spalten, überzähliges Komma nach der letzten Spalte (trailing comma), Semikolon statt Komma mitten in der Tabellendefinition, Tippfehler bei REFERENCES und bei Tabellennamen (Singular/Plural muss übereinstimmen)
- Namenskonvention: Tabellennamen konsequent im Plural (customers, nicht customer), zur Konsistenz im gesamten Projekt

### 10.08.2026

- SQL-Analysen auf den importierten Daten durchgeführt (Aggregationen, GROUP BY, JOINs)
- Erstellte Analysen:
  - Anzahl Bestellungen pro Status (order_status)
  - Anzahl Verkäufer pro Bundesstaat (seller_state)
  - Durchschnittlicher Zahlungsbetrag pro Zahlungsmethode (payment_type)
  - Gesamtumsatz (SUM aus order_payments)
  - Verknüpfung von orders und customers zur Standortanalyse
  - Top 10 Städte nach Bestellanzahl
  - Durchschnittliche Bewertung pro Produktkategorie (JOIN über order_reviews, order_items, products)
  - Monatlicher Umsatz über order_purchase_timestamp (DATE_TRUNC)
- Alle Abfragen erfolgreich ausgeführt, keine Fehler

### 13.08.2026

- Power BI Desktop mit PostgreSQL-Datenbank verbunden (Import-Modus)
- Alle 7 Tabellen geladen; fehlende Beziehungen (order_items ↔ products, order_items ↔ sellers) manuell ergänzt
- 4 DAX-Measures erstellt: Umsatz Gesamt, Anzahl Bestellungen, Durchschn. Bestellwert, Durchschn. Bewertung
- Dashboard mit 2 Seiten erstellt:
  - "Übersicht": 3 KPI-Karten (Umsatz, Bestellanzahl, Bewertung), Top-10-Städte-Diagramm, monatlicher Umsatzverlauf
  - "Produkte & Verkäufer": Top-Produktkategorien, Umsatz nach Verkäufer-Bundesstaat
- Datei als dashboard.pbix gespeichert
- Projektstruktur finalisiert: sql/create_tables.sql, sql/analysis_queries.sql, README.md erstellt
- Projekt bereit für Veröffentlichung auf GitHub

