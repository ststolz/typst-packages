#set page(paper: "a4", margin: 2cm)
#set text(size: 11pt)

= bhs-school-bundle – Start here / Hier starten

This file is only a guide. Open the file you need from the table below, then delete `START_HERE.typ` from your project.

Diese Datei ist nur eine Orientierungshilfe. Öffne die passende Datei aus der Tabelle und lösche danach `START_HERE.typ` aus deinem Projekt.

#table(
  columns: (1.3fr, 1.4fr, 1.4fr),
  inset: 6pt,
  table.header[*What do you need? / Was brauchst du?*][*English*][*Deutsch*],
  [Diploma thesis with example content \ Diplomarbeit mit Beispielinhalt],
  raw("thesis_template_content/main_en.typ"),
  raw("thesis_template_content/main_de.typ"),
  [Diploma thesis, empty \ Diplomarbeit, leer],
  raw("thesis_template_en.typ"),
  raw("thesis_template_de.typ"),
  [Report \ Bericht],
  raw("report_template_en.typ"),
  raw("report_template_de.typ"),
  [Letter (DIN 5008) \ Brief (DIN 5008)],
  raw("letter_template_en.typ"),
  raw("letter_template_de.typ"),
)

== Notes / Hinweise

- *EN:* Kolleg instead of HAK: replace `hak` with `kolleg` in the thesis templates. The language of all labels and default texts is set by `lang: "en"` or `lang: "de"`.
- *DE:* Kolleg statt HAK: In den Diplomarbeits-Vorlagen `hak` durch `kolleg` ersetzen. Die Sprache aller Beschriftungen und Standardtexte wird mit `lang: "de"` bzw. `lang: "en"` festgelegt.
