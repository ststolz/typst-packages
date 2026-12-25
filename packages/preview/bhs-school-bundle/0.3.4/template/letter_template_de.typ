#import "@preview/bhs-school-bundle:0.3.4": *

#show: letter.with(
  lang: "de",
  title: [Betreff des Briefes],
  recipient: (
    [Firma Mustermann GmbH],
    [Frau Susanne Sorglos],
    [Musterstraße 1],
    [6460 Imst],
  ),
  sender: ([Schule Imst], [Schulstraße 2], [6460 Imst]),
  author: "Max Mustermann",
  location: "Imst",
  date: [2026-06-08],
  info: (
    "Ihr Zeichen": "SO/2026",
    "Unser Zeichen": "MM/2026",
    "Ansprechpartner": "Max Mustermann",
    "E-Mail": "max.mustermann@example.com",
  ),
  //salutation: [Sehr geehrte Frau Sorglos,],
  //closing: [Mit freundlichen Grüßen],
  //enclosures: ([Anlage 1], [Anlage 2]),
  //footer-text: [Schule Imst · Schulstraße 2 · 6460 Imst],
  font: "New Computer Modern",
  fontsize: 11pt,
  school-logo: image("thesis_template_content/typst_media/logos/Logo_Schule.png"),
  //project-partner-logo: image("thesis_template_content/typst_media/logos/Logo_Projektpartner.png"),
)

Hier beginnt der Brieftext ...
