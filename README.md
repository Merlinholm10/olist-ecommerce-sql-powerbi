# 📊 E-Commerce Verkaufsanalyse — Olist (SQL + Power BI)

Analyse eines echten brasilianischen E-Commerce-Datensatzes (Olist) mit PostgreSQL und Power BI, um Verkaufs-, Kunden- und Produktdaten auszuwerten.

## 🎯 Projektziele
- SQL-Grundlagen praktisch anwenden (Datenbankmodellierung, Joins, Aggregationen)
- Ein interaktives Power BI Dashboard mit Kennzahlen erstellen
- End-to-End-Datenanalyse-Workflow demonstrieren: Rohdaten → relationale Datenbank → Business-Insights

## 🛠️ Verwendete Technologien
- **PostgreSQL** — Datenbankmodellierung, Datenimport, SQL-Abfragen
- **pgAdmin** — Datenbankverwaltung
- **Power BI Desktop** — Datenmodellierung (DAX), Dashboard-Erstellung

## 📂 Datensatz
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle) — ~100.000 Bestellungen zwischen 2016–2018, mit Kunden-, Produkt-, Zahlungs- und Bewertungsdaten.

## 🗄️ Datenbankmodell
7 relationale Tabellen: `customers`, `orders`, `order_items`, `products`, `sellers`, `order_payments`, `order_reviews` — verknüpft über Primär- und Fremdschlüssel.

SQL-Skripte: [`sql/create_tables.sql`](sql/create_tables.sql)

## 🔍 Durchgeführte Analysen
- Bestellstatus-Verteilung (GROUP BY)
- Verkäuferverteilung nach Bundesstaat
- Durchschnittlicher Bestellwert nach Zahlungsmethode
- Umsatz nach Kundenstandort (JOIN orders + customers)
- Top 10 Städte nach Bestellanzahl
- Durchschnittliche Produktbewertung nach Kategorie (JOIN über 3 Tabellen)
- Monatlicher Umsatzverlauf

SQL-Skripte: [`sql/analysis_queries.sql`](sql/analysis_queries.sql)

## 📈 Power BI Dashboard
2 interaktive Seiten:
- **Übersicht**: Gesamtumsatz, Bestellanzahl, Durchschnittsbewertung, Top-Städte, Umsatzverlauf
- **Produkte & Verkäufer**: Top-Produktkategorien, Umsatz nach Verkäufer-Bundesstaat

📁 [`dashboard.pbix`](dashboard.pbix)

## 🚀 Nächste Schritte
- Geodaten-Integration für Kartenvisualisierung
- Kategorienübersetzung (PT → EN) einbinden
- RFM-Segmentierung der Kunden

## 👤 Autor
Meuyou Kamgang Merlin — [LinkedIn](https://linkedin.com/in/merlin-meuyou) — [GitHub](https://github.com/Merlinholm10)