#import "@preview/bhs-school-bundle:0.3.4": *

// For the Kolleg variant: replace "hak" with "kolleg"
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
  supervisors: (
    [Claudio Landerer],
    [Stefan Stolz],
  ),
  date: [Imst, 2026-06-08],
  //font: "New Computer Modern",
  //fontsize: 12.5pt,
  sectionnumbering: "1.1.1",
  responsible-default: [Jane Doe],
  vorwort-text: [Notes on how the topic was found, as well as acknowledgements for supervision and support.],
  kurzfassung-text: [Short description of the task and its solution.],
  abstract-text: [Abstract in a second language.],
  project-partner-logo: image("typst_media/logos/Logo_Projektpartner.png"),
  school-logo: image("typst_media/logos/Logo_Schule.png"),
)

#include "thesis_content_en.typ"
