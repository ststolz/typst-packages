#import "@preview/bhs-school-bundle:0.3.4": *

#show: letter.with(
  lang: "en",
  title: [Subject of the letter],
  recipient: (
    [Example Company Ltd.],
    [Ms. Jane Doe],
    [Example Street 1],
    [6460 Imst],
  ),
  sender: ([School Imst], [School Street 2], [6460 Imst]),
  author: "John Smith",
  location: "Imst",
  date: [2026-06-08],
  info: (
    "Your reference": "JD/2026",
    "Our reference": "JS/2026",
    "Contact person": "John Smith",
    "Email": "john.smith@example.com",
  ),
  //salutation: [Dear Ms. Doe,],
  //closing: [Yours sincerely,],
  //enclosures: ([Enclosure 1], [Enclosure 2]),
  //footer-text: [School Imst · School Street 2 · 6460 Imst],
  font: "New Computer Modern",
  fontsize: 11pt,
  school-logo: image("thesis_template_content/typst_media/logos/Logo_Schule.png"),
  //project-partner-logo: image("thesis_template_content/typst_media/logos/Logo_Projektpartner.png"),
)

The body of the letter starts here ...
