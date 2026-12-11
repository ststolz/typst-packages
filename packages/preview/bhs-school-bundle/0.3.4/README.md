# bhs-school-bundle

Professional thesis template for vocational high schools in Austria, following formal requirements of HAK/HAS and Kolleg Imst (Austria), and easily customizable for other schools.

The template provides a structured cover page (HAK and Kolleg variants), required front matter pages, indexes, and running header/footer components for school thesis workflows. Necessary headings and examples for images, tables, citations, etc. are included in the `content.typ` file.

This version supports the thesis template, a basic report template and a DIN 5008 letter template (form B). An english version will follow in a future release.

## Usage

With an existing Typst installation, use the CLI command `typst init @preview/bhs-school-bundle` in a new folder to initialize a new project with the basic configuration for a diploma thesis. With VS Code and the installed extension "myriad-dreamin.tinymist", you can use "View" > "Command Palette" > "Typst: Initialize a new Typst project based on a template" and fill in the template name `@preview/bhs-school-bundle` to do the same.

You can also decide to start a new *.typ file on your own and add the necessary imports and configurations as soon as you need to use the template. To do so, you need to include the template import and initialize needed variables at the beginning of your *.typ file.

Minimalistic example for **diploma thesis** (see "Configuration" section for all available options):

```typst
#import "@preview/bhs-school-bundle:0.3.4": *

// For Kolleg variant: replace "hak" with "kolleg"
#show: hak.with(
    title: [Thesis Title],
    subtitle: [Thesis Subtitle],
    projecttype: [Diploma Thesis],
    team: (
        (name: [Max Mustermann], responsibility: [Responsible for IT: HTML, CSS, Business: Sales Contract]),
        (name: [Susanne Sorglos], responsibility: [Responsible for IT: HTML, CSS, Business: Sales Contract]),
    ),
    supervisors: (
        [Claudio Landerer],
        [Stefan Stolz],
    ),
    responsible-default: [Gabi Sorglos],  
    vorwort-text: [Hinweise, wie das bearbeitete Thema gefunden wurde, sowie Danksagungen fur Betreuung und Unterstutzung.],
    kurzfassung-text: [Kurzbeschreibung von Aufgabenstellung und Problemlosung.],
    abstract-text: [Englische Version der Kurzfassung.],
    // project-partner-logo: image("typst_media/logos/Logo_Projektpartner.png"),
    // school-logo: image("typst_media/logos/Logo_Schule.png"),
)

= First Headline of the thesis

Using `typst init @preview/bhs-school-bundle` to initialize this project,you will get a prefilled `thesis_content.typ` file with examples for headings, images, tables, citations, etc. You can use this file as a starting point for your thesis and replace the content with your own.

#lorem(200)
```

Minimalistic example for **report** (see "Configuration" section for all available options):

```typst
#import "@preview/bhs-school-bundle:0.3.4": *

#show: report.with(
  title: [Der Titel der Arbeit],
  subtitle: [Untertitel der Arbeit],
  author: "Max Mustermann, Susanne Sorglos",
  responsible-default: "Susanne Sorglos",
  kurzfassung-text: [Kurzbeschreibung von Aufgabenstellung und Problemlösung.],  
  // school-logo: image("path/to/logo.png"),
)

= First Headline of the report

#lorem(200)
```

Minimalistic example for a **letter** (DIN 5008, form B; see "Letter options" for all available options):

```typst
#import "@preview/bhs-school-bundle:0.3.4": *

#show: letter.with(
  title: [Betreff des Briefes],
  recipient: ([Firma Mustermann GmbH], [Frau Susanne Sorglos], [Musterstraße 1], [6460 Imst]),
  sender: ([Schule Imst], [Schulstraße 2], [6460 Imst]),
  author: "Max Mustermann",
  location: "Imst",
  info: ("Ihr Zeichen": "SO/2026", "Unser Zeichen": "MM/2026"),
  // school-logo: image("path/to/logo.png"),
  // project-partner-logo: image("path/to/logo.png"),
)

Hier beginnt der Brieftext ...
```

## Configuration

The template exports these functions:

- `hak`: HAK/HAS cover page variant
- `kolleg`: IT-KOLLEG cover page variant
- `report`: basic report
- `letter`: DIN 5008 letter (see "Letter options")

All use the same named parameters where applicable and are configured through `#show: ...with(...)`. An option set to `none` never shows its element or any example content; only an omitted option falls back to the documented default.

### Options

- `title` (content): Main title on the cover page
- `subtitle` (content or `none`): Subtitle on the cover page
- `team` (array or `none`): Team members with name and responsibility
- `supervisors` (array or `none`): Supervising teachers
- `responsible-default` (content or `none`): Default responsible person for the footer if not set per chapter in content.typ (only for thesis template)
- `vorwort-text` (content or `none`): German abstract (only thesis template)
- `kurzfassung-text` (content or `none`): German abstract
- `abstract-text` (content or `none`): English abstract (only thesis template)
- `location` (content or `none`): Location of the project
- `project-partner-logo` (content or `none`): Content for the left cover-page logo (specify an image with e.g. `image("path/to/logo.png")`). For a diploma thesis, omission shows the example logo; for a report, the logo is only shown when explicitly set. Set to `none` to hide it.
- `school-logo` (content or `none`): Content for the right cover-page school logo (specify an image with e.g. `image("path/to/logo.png")`). If omitted, the example logo is used; set to `none` to hide it.

### Options with default values

This options are set by default in the template and can be overridden if needed:

- `date` (content or `none`): Date line on the cover page (default: current date yyyy-mm-dd)
- `eidesstattliche-erklaerung-text` (content or `none`): Declaration of Authorship (default: formal requirements of HAK/HAS and Kolleg Imst (Austria))
- `abnahmeerklaerung-text` (content or `none`): Acceptance Certificate (default: formal requirements of HAK/HAS and Kolleg Imst (Austria))
- `projecttype` (content): E.g. diploma thesis (default: german project type e.g. "Diplomarbeit")
- `font` (string or `none`): Document font family (default: typst built-in font)
- `fontsize` (length): Base font size (default: 12.5pt)
- `sectionnumbering` (string or `none`): Heading numbering format (default: `1.1.1`)
- `paper` (string): Paper format (e.g. `a4`) (default: `a4`)
- `margin` (dictionary): Page margins (default: `(x: 1.25in, y: 1.25in)`)

### Letter options

The letter follows DIN 5008 form B (letterhead above 45 mm, address field at 45 mm, information block at 125 mm, subject at 98.46 mm, fold and punch marks). It shares `title` (used as subject line), `author` (name below the closing), `location`, `date`, `lang`, `region`, `font`, `fontsize` (default: 11pt), `project-partner-logo` and `school-logo` with the other templates. In the letterhead, `project-partner-logo` is shown at the left and `school-logo` at the right above the sender block; both follow the same rules as for the report (project partner only when explicitly set, school logo falls back to the example). `location` and `date` are shown right-aligned below the address field.

- `recipient` (array of lines, content or `none`): Recipient address
- `sender` (array of lines, content or `none`): Sender address, shown right-aligned in the letterhead below the logo and as a single underlined line (separated by ` | `) above the recipient address (up to 5 lines fit)
- `info` (dictionary or `none`): Entries of the information block, e.g. `("Ihr Zeichen": "SO/2026")` (about 4 entries fit above the date)
- `salutation` (content or `none`): Salutation (default: "Sehr geehrte Damen und Herren,")
- `closing` (content or `none`): Closing phrase (default: "Mit freundlichen Grüßen")
- `signature` (content or `none`): Signature shown between closing and `author`, e.g. `image("signature.png", height: 1.5cm)`; space is left free if omitted
- `enclosures` (array of lines, content or `none`): List of enclosures below the signature
- `footer-text` (content or `none`): Centered footer line, e.g. address or bank details
- `fold-marks` (boolean): Show fold and punch marks (default: `true`)

Pages after the first one show the subject and the page number in the header.

## Chapter Responsibility

For the footer, you can set the responsible person per chapter:

```typst
#set-responsible([Max Mustermann])
```

Use `#set-responsible(none)` to hide the responsibility entry for the current chapter, even when a default responsible person is configured.
