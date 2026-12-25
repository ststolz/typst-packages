// ──────────────────────────────────────────────────────────────────────────────
// Paket:  hak-imst
// Zweck:  Diplomarbeits-Vorlage für HAK/HAS und Kolleg Imst
//
// Exportierte Symbole:
//   hak            – Template-Funktion für die HAK-Variante
//   kolleg         – Template-Funktion für die Kolleg-Variante
//   report         – Template-Funktion für einen Bericht
//   letter         – Template-Funktion für einen Brief nach DIN 5008 (Form B)
//
// Sprache: Alle Beschriftungen und Standardtexte hängen von `lang` ("de" oder "en") ab.
//   running-header – Kopfzeile mit aktuellem Kapitel/Abschnitt
//   set-responsible – Verantwortliche Person für Footer umschalten
// ──────────────────────────────────────────────────────────────────────────────

// ── Laufende Kopfzeile ────────────────────────────────────────────────────────

// = Package imports
#import "@preview/merman:0.3.0": mermaid

// ── Übersetzungen ─────────────────────────────────────────────────────────────

#let _strings = (
  de: (
    header-fallback: [Projektarbeit],
    bibliography: [Literaturverzeichnis],
    page: [Seite],
    responsible: [Verantwortlich für den Inhalt],
    projecttype-thesis: [Diplomarbeit],
    projecttype-report: [Bericht],
    team-kolleg: [Ausgearbeitet von],
    supervisors-kolleg: [Betreut durch],
    team-hak: [Eingereicht von],
    supervisors-hak: [Eingereicht bei],
    declaration-title: [Eidesstattliche Erklärung],
    declaration-text: [Ich erkläre an Eides statt, dass ich die vorliegende Diplomarbeit selbst verfasst und keine anderen als die angeführten Behelfe verwendet habe. Alle Stellen, die wörtlich oder inhaltlich den angegebenen Quellen entnommen wurden, sind als solche kenntlich gemacht. Diese Versicherung umfasst auch verwendete bildliche Darstellungen, Tabellen, Skizzen und Zeichnungen. Etwaig verwendete Behelfe generativer KI-Tools wurden vollständig und wahrheitsgetreu inkl. Produktversion und Prompt ausgewiesen. Ich bin damit einverstanden, dass meine Arbeit öffentlich zugänglich gemacht wird.],
    acceptance-title: [Abnahmeerklärung],
    acceptance-text: [Hiermit bestätigt der Auftraggeber, dass das übergebene Produkt dieser Diplomarbeit den dokumentierten Vorgaben entspricht. Des Weiteren verzichtet der Auftraggeber auf unentgeltliche Wartung und Weiterentwicklung des Produktes durch die Projektmitglieder bzw. die Schule.],
    place-date: [Ort, Datum],
    signature: [Unterschrift],
    client: [Auftraggeber],
    preface-title: [Vorwort],
    preface-text: [Hinweise, wie das bearbeitete Thema gefunden wurde, sowie Danksagungen für Betreuung und Unterstützung.],
    summary-title: [Kurzfassung],
    summary-text: [Kurzbeschreibung von Aufgabenstellung und Problemlösung.],
    abstract-title: [Abstract],
    abstract-text: [Englische Version der Kurzfassung.],
    outline-contents: [Inhaltsverzeichnis],
    outline-figures: [Abbildungsverzeichnis],
    outline-tables: [Tabellenverzeichnis],
    outline-listings: [Quelltextverzeichnis],
    salutation: [Sehr geehrte Damen und Herren,],
    closing: [Mit freundlichen Grüßen],
    enclosures: [Anlagen],
  ),
  en: (
    header-fallback: [Project work],
    bibliography: [Bibliography],
    page: [Page],
    responsible: [Responsible for the content],
    projecttype-thesis: [Diploma Thesis],
    projecttype-report: [Report],
    team-kolleg: [Prepared by],
    supervisors-kolleg: [Supervised by],
    team-hak: [Submitted by],
    supervisors-hak: [Submitted to],
    declaration-title: [Declaration of Authorship],
    declaration-text: [I declare under oath that I have written this diploma thesis myself and have not used any aids other than those stated. All passages taken verbatim or in substance from the cited sources are marked as such. This declaration also covers any images, tables, sketches and drawings used. Any aids from generative AI tools have been disclosed completely and truthfully, including product version and prompt. I agree that my work will be made publicly accessible.],
    acceptance-title: [Acceptance Certificate],
    acceptance-text: [The client hereby confirms that the delivered product of this diploma thesis meets the documented requirements. Furthermore, the client waives free maintenance and further development of the product by the project members or the school.],
    place-date: [Place, date],
    signature: [Signature],
    client: [Client],
    preface-title: [Preface],
    preface-text: [Notes on how the topic was found, as well as acknowledgements for supervision and support.],
    summary-title: [Summary],
    summary-text: [Short description of the task and its solution.],
    abstract-title: [Abstract],
    abstract-text: [Abstract in a second language.],
    outline-contents: [Table of Contents],
    outline-figures: [List of Figures],
    outline-tables: [List of Tables],
    outline-listings: [List of Source Code Listings],
    salutation: [Dear Sir or Madam,],
    closing: [Yours faithfully,],
    enclosures: [Enclosures],
  ),
)

// Unbekannte Sprachen fallen auf Deutsch zurück
#let _t(lang) = _strings.at(lang, default: _strings.de)

// auto → Standardregion der Sprache
#let _region(lang, region) = if region != auto { region } else if lang == "de" { "AT" } else if lang == "en" { "GB" } else { none }

// Ort und Datum einzeilig: "Ort, Datum", nur Ort, nur Datum oder none
#let _place-date(location, date) = if location != none and date != none {
  [#location, #date]
} else if date != none {
  [#date]
} else if location != none {
  [#location]
}

// auto → übersetzter Standardtext
#let _or(value, default) = if value == auto { default } else { value }

#let running-header(fallback: auto) = context {
  let fallback = if fallback == auto { _t(text.lang).header-fallback } else { fallback }
  let chapter = none
  let section = none
  let heads = query(selector(heading).before(here()))

  for h in heads {
    if h.level == 1 {
      chapter = h.body
      section = none
    } else if h.level == 2 {
      section = h.body
    }
  }

  let left_text = if chapter == none { fallback } else { chapter }
  let right_text = if section == none { left_text } else { section }

  if chapter == none and fallback == none {
    none
  } else {
    set text(size: 9pt)
    stack(
      spacing: 2pt,
      grid(
        columns: (1fr, 1fr),
        column-gutter: 1em,
        [#left_text],
        [#align(end)[#right_text]],
      ),
      line(length: 100%),
    )
  }
}

#let _responsible_key = "hak-imst.responsible"
#let _responsible_unset = auto

#let set-responsible(name) = state(_responsible_key, _responsible_unset).update(_ => name)

// Muss innerhalb von `context` aufgerufen werden
#let _current_responsible(default) = {
  let value = state(_responsible_key, _responsible_unset).get()
  if value == _responsible_unset { default } else { value }
}

// ── Gemeinsame Bausteine ──────────────────────────────────────────────────────

// auto → Beispiel-Logo, none → nichts anzeigen, sonst den übergebenen Inhalt
#let _logo(value, example, height: 2.2cm) = {
  let logo = if value == auto { image(example) } else { value }
  if logo == none { [] } else {
    set image(height: height)
    logo
  }
}

#let _partner-logo(value, height: 2.2cm) = _logo(value, "template/thesis_template_content/typst_media/logos/Logo_Projektpartner.png", height: height)
#let _school-logo(value, height: 2.2cm) = _logo(value, "template/thesis_template_content/typst_media/logos/Logo_Schule.png", height: height)

#let _logo-row(project-partner-logo, school-logo) = grid(
  columns: (auto, 1fr),
  align: (left, right),
  column-gutter: 1.5cm,
  _partner-logo(project-partner-logo),
  _school-logo(school-logo),
)

// Gemeinsame Seiten-/Textformatierung für Bericht, Diplomarbeit und Brief.
//   front      – Inhalt ohne Kopf-/Fußzeile (z. B. Titelseite und Verzeichnisse der Diplomarbeit)
//   intro      – Inhalt, der bereits Kopf-/Fußzeile hat (z. B. Titelseite des Berichts)
//   outro      – Inhalt nach dem Dokumenttext (z. B. Grußformel und Unterschrift des Briefs)
//   footer     – auto: Standard-Fußzeile (Verantwortlicher + Seitenzahl), sonst eigener Inhalt/none
//   background – Seitenhintergrund (z. B. Faltmarken und Anschriftfeld des Briefs)
#let _base(
  cols: 1,
  margin: (x: 1.25in, y: 1.25in),
  paper: "a4",
  lang: "de",
  region: auto,
  font: none,
  fontsize: 12.5pt,
  sectionnumbering: none,
  responsible-default: none,
  chapter-pagebreak: false,
  header: none,
  footer: auto,
  background: none,
  front: none,
  intro: none,
  outro: none,
  doc,
) = {
  show raw.where(lang: "mermaid"): it => mermaid(it.text)

  show terms: it => {
    it.children
      .map(child => [
        #strong[#child.term]
        #block(inset: (left: 1.5em, top: -0.4em))[#child.description]
      ])
      .join()
  }

  set page(paper: paper, margin: margin, footer: none)
  set par(
    justify: true,
    leading: 0.7em,
    spacing: 1.2em,
    first-line-indent: 0pt,
  )
  show table: set par(justify: false)

  // if font == none {
  //   set text(lang: lang, region: region, size: fontsize)
  // } else {
  //   set text(lang: lang, region: region, font: font, size: fontsize)
  // }

  set text(lang: lang, region: _region(lang, region), size: fontsize)
  set text(font: font) if font != none

  set list(spacing: 1em, indent: 0.5em)
  set enum(spacing: 1em, indent: 0.5em)

  set heading(numbering: sectionnumbering)
  show heading: it => {
    // pagebreak must stay outside the block, otherwise it lands inside a container and errors
    if chapter-pagebreak and it.level == 1 { pagebreak(weak: true) }
    let above-spacing = if it.level == 1 { 2.4em } else if it.level == 2 { 1.8em } else { 1.4em }
    let below-spacing = if it.level == 1 { 1.2em } else { 0.8em }
    block(above: above-spacing, below: below-spacing, sticky: true, it)
  }
  show figure.where(kind: "listing"): set block(breakable: true)
  show figure.where(kind: image): set figure(placement: auto)
  show figure.where(kind: table): set figure(placement: auto)
  show bibliography: set bibliography(title: _t(lang).bibliography)

  front

  let default-footer = context [
    #set text(size: 9pt)
    #let responsible = _current_responsible(responsible-default)
    #grid(
      columns: (1fr, auto),
      column-gutter: 1em,
      if responsible != none {
        [
          #_t(lang).responsible: #responsible
        ]
      },
      [#_t(lang).page #counter(page).display("1/1", both: true)],
    )
  ]

  set page(
    header: header,
    footer: if footer == auto { default-footer } else { footer },
    background: background,
  )

  intro

  if cols == 1 { doc } else { columns(cols, doc) }

  outro
}

// ── Interne Template-Funktion ─────────────────────────────────────────────────

#let _diplomarbeit(
  title: none,
  subtitle: none,
  projecttype: auto,
  titlepage-variant: "hak",
  team: none,
  supervisors: none,
  location: none,
  date: datetime.today().display("[year]-[month]-[day]"),
  abstract: none,
  cols: 1,
  margin: (x: 1.25in, y: 1.25in),
  paper: "a4",
  lang: "de",
  region: auto,
  font: none,
  fontsize: 12.5pt,
  sectionnumbering: none,
  responsible-default: [Gabi Sorglos],
  eidesstattliche-erklaerung-text: auto,
  abnahmeerklaerung-text: auto,
  vorwort-text: auto,
  kurzfassung-text: auto,
  abstract-text: auto,
  project-partner-logo: auto,
  school-logo: auto,
  doc,
) = {
  // "hak" im Fließtext → Logo + vollständiger Name
  // show "hak": _ => box[
  //   #box(image("template/thesis_template_content/typst_media/logos/Logo_HAK_Imst.png", height: 0.7em))
  //   Handelsakademie und Handelsschule Imst
  // ]

  let t = _t(lang)
  let projecttype = _or(projecttype, t.projecttype-thesis)
  let eidesstattliche-erklaerung-text = _or(eidesstattliche-erklaerung-text, t.declaration-text)
  let abnahmeerklaerung-text = _or(abnahmeerklaerung-text, t.acceptance-text)
  let vorwort-text = _or(vorwort-text, t.preface-text)
  let kurzfassung-text = _or(kurzfassung-text, t.summary-text)
  let abstract-text = _or(abstract-text, t.abstract-text)

  let place-date = _place-date(location, date)

  // ── Titelseite ──────────────────────────────────────────────────────────────
  let front = if title != none {
    align(center)[
      #_logo-row(project-partner-logo, school-logo)
      #v(1.2cm)
      #if projecttype != none [
        #text(weight: "semibold", size: 1.05em)[#projecttype]
        #v(0.5cm)
      ]
      #text(weight: "bold", size: 1.9em)[#title]
      #if subtitle != none [
        #v(0.4cm)
        #text(size: 1.15em)[#subtitle]
      ]

      #if titlepage-variant == "kolleg" [
        #if team != none [
          #v(1.2cm)
          #text(weight: "semibold")[#t.team-kolleg]
          #v(0.3cm)
          #for entry in team [#entry.name#linebreak()]
        ]
        #if supervisors != none [
          #v(0.7cm)
          #text(weight: "semibold")[#t.supervisors-kolleg]
          #v(0.3cm)
          #for supervisor in supervisors [#supervisor#linebreak()]
        ]
      ] else [
        #if team != none [
          #v(1.2cm)
          #text(weight: "semibold")[#t.team-hak]
          #v(0.3cm)
          #table(
            columns: (auto, 1fr),
            align: (left, left),
            inset: 4pt,
            stroke: none,
            ..team.map(entry => (entry.name, entry.at("responsibility", default: []))).flatten(),
          )
        ]
        #if supervisors != none [
          #v(0.7cm)
          #text(weight: "semibold")[#t.supervisors-hak]
          #v(0.3cm)
          #for supervisor in supervisors [#supervisor#linebreak()]
        ]
      ]

      #if place-date != none [
        #v(0.9cm)

        #place-date
      ]

    ]
    pagebreak()

    // ── Eidesstattliche Erklärung ─────────────────────────────────────────────
    if eidesstattliche-erklaerung-text != none {
      heading(level: 1, numbering: none, outlined: false)[#t.declaration-title]
      eidesstattliche-erklaerung-text
      v(1.2cm)
      grid(
        columns: (1fr, 1fr),
        row-gutter: 1.1cm,
        [#stack(spacing: 2mm, line(length: 5cm), [#t.place-date])],
        [#stack(spacing: 2mm, line(length: 5cm), [#t.signature])],
        [#stack(spacing: 2mm, line(length: 5cm), [#t.signature])],
        [#stack(spacing: 2mm, line(length: 5cm), [#t.signature])],
      )
      pagebreak()
    }

    // ── Abnahmeerklärung ──────────────────────────────────────────────────────
    if abnahmeerklaerung-text != none {
      heading(level: 1, numbering: none, outlined: false)[#t.acceptance-title]
      abnahmeerklaerung-text
      v(1.2cm)
      [#stack(spacing: 2mm, line(length: 5cm), [#t.place-date])]
      v(1.8cm)
      [#stack(spacing: 2mm, line(length: 5cm), [#t.client])]
      pagebreak()
    }

    // ── Vorwort / Kurzfassung / Abstract ─────────────────────────────────────
    if vorwort-text != none {
      heading(level: 1, numbering: none, outlined: false)[#t.preface-title]
      vorwort-text
      pagebreak()
    }

    if kurzfassung-text != none {
      heading(level: 1, numbering: none, outlined: false)[#t.summary-title]
      kurzfassung-text
      pagebreak()
    }

    if abstract-text != none {
      heading(level: 1, numbering: none, outlined: false)[#t.abstract-title]
      abstract-text
      pagebreak()
    }

    // ── Verzeichnisse ─────────────────────────────────────────────────────────
    outline(title: t.outline-contents)
    pagebreak()
    outline(title: t.outline-figures, target: figure.where(kind: image))
    pagebreak()
    outline(title: t.outline-tables, target: figure.where(kind: table))
    pagebreak()
    outline(title: t.outline-listings, target: figure.where(kind: "listing"))
    pagebreak()
  }

  let abstract-block = if abstract != none {
    block(inset: 2em)[
      #text(weight: "semibold")[#t.abstract-title] #h(1em) #abstract
    ]
  }

  let header_fallback = if title == none { t.header-fallback } else { title }

  _base(
    cols: cols,
    margin: margin,
    paper: paper,
    lang: lang,
    region: region,
    font: font,
    fontsize: fontsize,
    sectionnumbering: sectionnumbering,
    responsible-default: responsible-default,
    chapter-pagebreak: true,
    header: running-header(fallback: header_fallback),
    front: { front; abstract-block },
    doc,
  )
}

#let report(
  title: none,
  subtitle: none,
  projecttype: auto,
  titlepage-variant: "hak",
  author: none,
  location: none,
  date: datetime.today().display("[year]-[month]-[day]"),
  kurzfassung-text: none,
  cols: 1,
  margin: (x: 1.25in, y: 1.25in),
  paper: "a4",
  lang: "de",
  region: auto,
  font: none,
  fontsize: 12.5pt,
  sectionnumbering: none,
  responsible-default: none,
  project-partner-logo: none,
  school-logo: auto,
  doc,
) = {  

  let projecttype = _or(projecttype, _t(lang).projecttype-report)

  // = Shortcuts
  // "hak" im Fließtext → Logo + vollständiger Name
  // show regex("(?i)\\bhak\\b"): _ => box[
  //   #box(image("template/thesis_template_content/typst_media/logos/Logo_HAK_Imst.png", height: 0.7em))
  //   Handelsakademie und Handelsschule Imst
  // ]

  // show regex("(?i)\\bkol\\b"): _ => box[
  //   #box(image("template/thesis_template_content/typst_media/logos/Logo_Kolleg_Imst.png", height: 0.7em))
  //   IT-KOLLEG IMST
  // ]

  let place-date = _place-date(location, date)

  // ── Titelseite ──────────────────────────────────────────────────────────────
  let title-page = if title != none {
    align(left)[
      #_logo-row(project-partner-logo, school-logo)
      #v(0.0cm)
      #if projecttype != none [
        #text(weight: "semibold", size: 1.55em)[#projecttype]
        #v(0.0cm)
      ]
      #text(weight: "bold", size: 1.9em)[#title]
      #if subtitle != none [
        #v(0.0cm)
        #text(size: 1.15em)[#subtitle]
      ]
      #if author != none [
          #v(0.5cm)
          #author
      ]

      #if place-date != none [
        #v(0.0cm)

        #place-date
      ]
    ]
    
  }

  let kurzfassung = if kurzfassung-text != none {
    v(2em) 
    pad(
      x: 1.5cm, 
      [ #kurzfassung-text ]
    )
    v(2em) 
  }

  _base(
    cols: cols,
    margin: margin,
    paper: paper,
    lang: lang,
    region: region,
    font: font,
    fontsize: fontsize,
    sectionnumbering: sectionnumbering,
    responsible-default: responsible-default,
    intro: { title-page; kurzfassung },
    doc,
  )
}

// ── Brief nach DIN 5008 (Form B) ─────────────────────────────────────────────

// Array → eine Zeile pro Eintrag, sonst unverändert
#let _lines(value) = if type(value) == array { value.join(linebreak()) } else { value }

#let letter(
  title: none,
  recipient: none,
  sender: none,
  author: none,
  location: none,
  date: datetime.today().display("[year]-[month]-[day]"),
  info: none,
  salutation: auto,
  closing: auto,
  signature: none,
  enclosures: none,
  footer-text: none,
  fold-marks: true,
  lang: "de",
  region: auto,
  font: none,
  fontsize: 11pt,
  project-partner-logo: none,
  school-logo: auto,
  doc,
) = {
  let t = _t(lang)
  let salutation = _or(salutation, t.salutation)
  let closing = _or(closing, t.closing)

  // Absenderzeile (Rücksendeangabe) über der Anschrift, einzeilig und serifenlos
  let return-line = if sender == none { none } else {
    let text-value = if type(sender) == array { sender.join([ | ]) } else { sender }
    text(size: 7.5pt, font: ("Nimbus Sans", "Liberation Sans", "DejaVu Sans"))[#underline(text-value)]
  }

  // Absenderblock oben rechts, darüber das Schullogo
  let sender-block = if sender == none { [] } else {
    set par(leading: 0.45em)
    set text(size: 10pt)
    align(right, _lines(sender))
  }

  // Informationsblock (Bezugszeichen) mit dem Datum rechtsbündig am unteren Ende
  let info-entry(key, value) = [#text(size: 7pt, weight: "semibold")[#key] \ #value]
  let info-entries = if info == none { () } else {
    info.pairs().map(((key, value)) => info-entry(key, value))
  }
  let date-line = _place-date(location, date)

  let background = context {
    if fold-marks {
      place(top + left, dy: 105mm, line(length: 5mm, stroke: 0.25pt))
      place(top + left, dy: 148.5mm, line(length: 8mm, stroke: 0.25pt))
      place(top + left, dy: 210mm, line(length: 5mm, stroke: 0.25pt))
    }
    if here().page() == 1 {
      place(top + left, dx: 20mm, dy: 8mm, block(width: 170mm, grid(
        columns: (auto, 1fr),
        align: top,
        column-gutter: 1.5cm,
        _partner-logo(project-partner-logo, height: 1.5cm),
        stack(
          spacing: 2mm,
          align(right, _school-logo(school-logo, height: 1.5cm)),
          sender-block,
        ),
      )))
      place(top + left, dx: 20mm, dy: 47mm, block(width: 85mm, return-line))
      place(top + left, dx: 20mm, dy: 62.7mm, block(width: 85mm, height: 27.3mm, _lines(recipient)))
      place(top + left, dx: 125mm, dy: 50mm, block(width: 65mm, height: 42mm, {
        if info-entries.len() > 0 {
          set text(size: 9pt)
          set par(leading: 0.4em)
          stack(spacing: 0.6em, ..info-entries)
        }
        if date-line != none { place(bottom + right, date-line) }
      }))
    }
  }

  // Folgeseiten: Betreff und Seitenzahl
  let header = context {
    if here().page() > 1 {
      set text(size: 9pt)
      grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        [#title],
        [#t.page #counter(page).display("1/1", both: true)],
      )
    }
  }

  let footer = if footer-text == none { none } else {
    set text(size: 8pt)
    align(center, footer-text)
  }

  // Der Text beginnt 98,46 mm unter dem Seitenrand (oberer Seitenrand: 25 mm)
  let intro = {
    v(73.46mm)
    if title != none {
      text(weight: "bold")[#title]
      v(1em)
    }
    salutation
    parbreak()
  }

  let outro = block(breakable: false)[
    #if closing != none or signature != none [
      #v(1em)
      #closing
      #if signature != none { signature } else { v(3em) }
    ]
    #if author != none [#author]
    #if enclosures != none [
      #v(1.5em)
      #text(size: 9pt)[#text(weight: "semibold")[#t.enclosures] \ #_lines(enclosures)]
    ]
  ]

  _base(
    margin: (left: 25mm, right: 20mm, top: 25mm, bottom: 25mm),
    lang: lang,
    region: region,
    font: font,
    fontsize: fontsize,
    header: header,
    footer: footer,
    background: background,
    intro: intro,
    outro: outro,
    doc,
  )
}

// ── Öffentliche Template-Funktionen ──────────────────────────────────────────

/// HAK-Variante der Diplomarbeits-Vorlage.
/// Verwendung:  #show: hak.with(title: [...], ...)
#let hak = _diplomarbeit.with(titlepage-variant: "hak")

/// Kolleg-Variante der Diplomarbeits-Vorlage.
/// Verwendung:  #show: kolleg.with(title: [...], ...)
#let kolleg = _diplomarbeit.with(titlepage-variant: "kolleg")
