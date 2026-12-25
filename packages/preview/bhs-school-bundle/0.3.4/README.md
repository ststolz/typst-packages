# bhs-school-bundle

Professional thesis template for vocational high schools in Austria, following formal requirements of HAK/HAS and Kolleg Imst (Austria), and easily customizable for other schools.

The template provides a structured cover page (HAK and Kolleg variants), required front matter pages, indexes, and running header/footer components for school thesis workflows. Necessary headings and examples for images, tables, citations, etc. are included in the `thesis_content_de.typ` / `thesis_content_en.typ` files.

This version supports the thesis template, a basic report template and a DIN 5008 letter template (form B). Every template is available in a German (`_de`) and an English (`_en`) version, see "Language" below.

## Usage

With an existing Typst installation, use the CLI command `typst init @preview/bhs-school-bundle` in a new folder to initialize a new project. The project contains all templates in German and English and starts with the guide `START_HERE.typ`, which explains in both languages which file to open for which purpose (diploma thesis, report, letter; see "Language" for the full list). Open the file you need and delete `START_HERE.typ` afterwards. With VS Code and the installed extension "myriad-dreamin.tinymist", you can use "View" > "Command Palette" > "Typst: Initialize a new Typst project based on a template" and fill in the template name `@preview/bhs-school-bundle` to do the same.

You can also decide to start a new *.typ file on your own and add the necessary imports and configurations as soon as you need to use the template. To do so, you need to include the template import and initialize needed variables at the beginning of your *.typ file.

Minimalistic example for **diploma thesis** (see "Configuration" section for all available options):

```typst
#import "@preview/bhs-school-bundle:0.3.4": *

// For Kolleg variant: replace "hak" with "kolleg"
#show: hak.with(
    lang: "en", // "de" (default) or "en"
    title: [Thesis Title],
    subtitle: [Thesis Subtitle],
    projecttype: [Diploma Thesis],
    team: (
        (name: [John Smith], responsibility: [Responsible for IT: HTML, CSS, Business: Sales Contract]),
        (name: [Jane Doe], responsibility: [Responsible for IT: HTML, CSS, Business: Sales Contract]),
    ),
    supervisors: (
        [Claudio Landerer],
        [Stefan Stolz],
    ),
    responsible-default: [Jane Doe],
    vorwort-text: [Notes on how the topic was found, as well as acknowledgements for supervision and support.],
    kurzfassung-text: [Short description of the task and its solution.],
    abstract-text: [Abstract in a second language.],
    // project-partner-logo: image("typst_media/logos/Logo_Projektpartner.png"),
    // school-logo: image("typst_media/logos/Logo_Schule.png"),
)

= First Headline of the thesis

Using `typst init @preview/bhs-school-bundle` to initialize this project, you will get a prefilled `thesis_content_de.typ` file (`thesis_content_en.typ` for the English version) with examples for headings, images, tables, citations, etc. You can use this file as a starting point for your thesis and replace the content with your own.

#lorem(200)
```

Minimalistic example for **report** (see "Configuration" section for all available options):

```typst
#import "@preview/bhs-school-bundle:0.3.4": *

#show: report.with(
  lang: "en", // "de" (default) or "en"
  title: [The Title of the Work],
  subtitle: [Subtitle of the Work],
  author: "John Smith, Jane Doe",
  responsible-default: "Jane Doe",
  kurzfassung-text: [Short description of the task and its solution.],
  // school-logo: image("path/to/logo.png"),
)

= First Headline of the report

#lorem(200)
```

Minimalistic example for a **letter** (DIN 5008, form B; see "Letter options" for all available options):

```typst
#import "@preview/bhs-school-bundle:0.3.4": *

#show: letter.with(
  lang: "en", // "de" (default) or "en"
  title: [Subject of the letter],
  recipient: ([Example Company Ltd.], [Ms. Jane Doe], [Example Street 1], [6460 Imst]),
  sender: ([School Imst], [School Street 2], [6460 Imst]),
  author: "John Smith",
  location: "Imst",
  info: ("Your reference": "JD/2026", "Our reference": "JS/2026"),
  // school-logo: image("path/to/logo.png"),
  // project-partner-logo: image("path/to/logo.png"),
)

The body of the letter starts here ...
```

## Configuration

The template exports these functions:

- `hak`: HAK/HAS cover page variant
- `kolleg`: IT-KOLLEG cover page variant
- `report`: basic report
- `letter`: DIN 5008 letter (see "Letter options")

All use the same named parameters where applicable and are configured through `#show: ...with(...)`. The parameter names `vorwort-text`, `kurzfassung-text`, `abstract-text`, `eidesstattliche-erklaerung-text` and `abnahmeerklaerung-text` are kept in German for compatibility. An option set to `none` never shows its element or any example content; only an omitted option falls back to the documented default.

### Language

All labels and default texts (headings, declaration texts, outline titles, footer, letter salutation, etc.) follow the `lang` option. Supported values are `"de"` (default) and `"en"`; unknown values fall back to German texts. The `region` option defaults to `"AT"` for `"de"` and `"GB"` for `"en"`.

Ready-to-use templates (all included in the project created by `typst init`; `START_HERE.typ` is a bilingual guide to these files and can be deleted):

| Template | German | English |
| --- | --- | --- |
| Diploma thesis | `thesis_template_content/main_de.typ` (content: `thesis_content_de.typ`) | `thesis_template_content/main_en.typ` (content: `thesis_content_en.typ`) |
| Diploma thesis (without content file) | `thesis_template_de.typ` | `thesis_template_en.typ` |
| Report | `report_template_de.typ` | `report_template_en.typ` |
| Letter (DIN 5008) | `letter_template_de.typ` | `letter_template_en.typ` |

### Options

- `lang` (string): Language of labels and default texts, `"de"` or `"en"` (default: `"de"`)
- `region` (string or `none`): Text region (default: depends on `lang`, see "Language")
- `title` (content): Main title on the cover page
- `subtitle` (content or `none`): Subtitle on the cover page
- `team` (array or `none`): Team members with name and responsibility
- `supervisors` (array or `none`): Supervising teachers
- `responsible-default` (content or `none`): Default responsible person for the footer if not set per chapter in the content file (only for thesis template)
- `vorwort-text` (content or `none`): Preface (only thesis template)
- `kurzfassung-text` (content or `none`): Summary (German "Kurzfassung")
- `abstract-text` (content or `none`): Abstract in a second language, e.g. the English version of the summary (only thesis template)
- `location` (content or `none`): Location of the project
- `project-partner-logo` (content or `none`): Content for the left cover-page logo (specify an image with e.g. `image("path/to/logo.png")`). For a diploma thesis, omission shows the example logo; for a report, the logo is only shown when explicitly set. Set to `none` to hide it.
- `school-logo` (content or `none`): Content for the right cover-page school logo (specify an image with e.g. `image("path/to/logo.png")`). If omitted, the example logo is used; set to `none` to hide it.

### Options with default values

This options are set by default in the template and can be overridden if needed:

- `date` (content or `none`): Date line on the cover page (default: current date yyyy-mm-dd)
- `eidesstattliche-erklaerung-text` (content or `none`): Declaration of Authorship (default: formal requirements of HAK/HAS and Kolleg Imst (Austria), in the language set by `lang`)
- `abnahmeerklaerung-text` (content or `none`): Acceptance Certificate (default: formal requirements of HAK/HAS and Kolleg Imst (Austria), in the language set by `lang`)
- `projecttype` (content): E.g. diploma thesis (default: "Diplomarbeit"/"Bericht" for `"de"`, "Diploma Thesis"/"Report" for `"en"`)
- `font` (string or `none`): Document font family (default: typst built-in font)
- `fontsize` (length): Base font size (default: 12.5pt)
- `sectionnumbering` (string or `none`): Heading numbering format (default: `1.1.1`)
- `paper` (string): Paper format (e.g. `a4`) (default: `a4`)
- `margin` (dictionary): Page margins (default: `(x: 1.25in, y: 1.25in)`)

### Letter options

The letter follows DIN 5008 form B (letterhead above 45 mm, address field at 45 mm, information block at 125 mm, subject at 98.46 mm, fold and punch marks). It shares `title` (used as subject line), `author` (name below the closing), `location`, `date`, `lang`, `region`, `font`, `fontsize` (default: 11pt), `project-partner-logo` and `school-logo` with the other templates. In the letterhead, `project-partner-logo` is shown at the left and `school-logo` at the right above the sender block; both follow the same rules as for the report (project partner only when explicitly set, school logo falls back to the example). `location` and `date` are shown right-aligned below the address field.

- `recipient` (array of lines, content or `none`): Recipient address
- `sender` (array of lines, content or `none`): Sender address, shown right-aligned in the letterhead below the logo and as a single underlined line (separated by ` | `) above the recipient address (up to 5 lines fit)
- `info` (dictionary or `none`): Entries of the information block, e.g. `("Your reference": "JD/2026")` (about 4 entries fit above the date)
- `salutation` (content or `none`): Salutation (default: "Sehr geehrte Damen und Herren," for `"de"`, "Dear Sir or Madam," for `"en"`)
- `closing` (content or `none`): Closing phrase (default: "Mit freundlichen Grüßen" for `"de"`, "Yours faithfully," for `"en"`)
- `signature` (content or `none`): Signature shown between closing and `author`, e.g. `image("signature.png", height: 1.5cm)`; space is left free if omitted
- `enclosures` (array of lines, content or `none`): List of enclosures below the signature
- `footer-text` (content or `none`): Centered footer line, e.g. address or bank details
- `fold-marks` (boolean): Show fold and punch marks (default: `true`)

Pages after the first one show the subject and the page number in the header.

## Chapter Responsibility

For the footer, you can set the responsible person per chapter:

```typst
#set-responsible([John Smith])
```

Use `#set-responsible(none)` to hide the responsibility entry for the current chapter, even when a default responsible person is configured.
