#import "@preview/bhs-school-bundle:0.3.4": *

// For the Kolleg variant: replace "hak" with "kolleg"
// For a report see report_template_en.typ
#show: hak.with(
  lang: "en",
  title: [The Title of the Work],
  subtitle: [Subtitle of the Work],
  projecttype: [Diploma Thesis],
  team: (
    (name: [John Smith], responsibility: [Responsible for IT: HTML, CSS, Business: Sales Contract]),
    (name: [Jane Doe], responsibility: [Responsible for IT: HTML, CSS, Business: Sales Contract]),
    (name: [Joe Bloggs], responsibility: [Responsible for IT: HTML, CSS, Business: Sales Contract]),
  ),
  responsible-default: "Jane Doe",
  supervisors: (
    [Claudio Landerer],
    [Stefan Stolz],
  ),
  date: [Imst, 2026-06-08],
  font: "New Computer Modern",
  fontsize: 12.5pt,
  sectionnumbering: "1.1.1",
  // project-partner-logo: image("thesis_template_content/typst_media/logos/Logo_Projektpartner.png"),
  // school-logo: image("thesis_template_content/typst_media/logos/Logo_Schule.png"),
  // eidesstattliche-erklaerung-text: none,
  // abnahmeerklaerung-text: none,
  vorwort-text: [preface_text],
  kurzfassung-text: [summary_text],
  abstract-text: [abstract_text],
)

= First-Level Heading

== Second-Level Heading

The document starts here
