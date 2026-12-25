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

General rules:

- An omitted option uses the default listed below. `none` hides the element completely (no placeholder, no gap).
- `title`: without a title the thesis has no cover page and no front matter (declarations, preface, summary, abstract, outlines), the report has no title page and the letter has no subject line.
- `location` and `date` are shown together as "location, date". If only one of them is set, only that one is shown; if both are `none`, the line is hidden.

Options of the thesis (`hak`, `kolleg`) and the report (`report`):

| Option | Type | Default thesis | Default report | Description |
| --- | --- | --- | --- | --- |
| `lang` | string | `"de"` | `"de"` | Language of labels and default texts, `"de"` or `"en"` (see "Language") |
| `region` | string or `none` | depends on `lang` | depends on `lang` | Text region (see "Language") |
| `title` | content | `none` | `none` | Main title (see general rules) |
| `subtitle` | content or `none` | `none` | `none` | Subtitle on the cover page |
| `projecttype` | content or `none` | "Diplomarbeit" / "Diploma Thesis" | "Bericht" / "Report" | Document type shown above the title |
| `author` | content, string or `none` | not available | `none` | Author(s) on the title page |
| `team` | array or `none` | `none` | not available | Team members as `(name: [..], responsibility: [..])`. `hak` shows name and responsibility (responsibility is optional), `kolleg` shows only the name |
| `supervisors` | array or `none` | `none` | not available | Supervising teachers |
| `location` | content or `none` | `none` | `none` | Place shown in front of the date on the cover page |
| `date` | content or `none` | current date (yyyy-mm-dd) | current date (yyyy-mm-dd) | Date on the cover page |
| `abstract` | content or `none` | `none` | not available | Short abstract shown directly before the main text |
| `vorwort-text` | content or `none` | placeholder text | not available | Preface; `none` omits the page |
| `kurzfassung-text` | content or `none` | placeholder text | `none` | Summary (German "Kurzfassung"); `none` omits the page (thesis) or the text (report) |
| `abstract-text` | content or `none` | placeholder text | not available | Abstract in a second language, e.g. the English version of the summary; `none` omits the page |
| `eidesstattliche-erklaerung-text` | content or `none` | formal text of HAK/HAS and Kolleg Imst (Austria), in the language set by `lang` | not available | Declaration of Authorship; `none` omits the page |
| `abnahmeerklaerung-text` | content or `none` | formal text of HAK/HAS and Kolleg Imst (Austria), in the language set by `lang` | not available | Acceptance Certificate; `none` omits the page |
| `responsible-default` | content, string or `none` | example name "Gabi Sorglos" | `none` | Default responsible person in the footer (see "Chapter Responsibility") |
| `project-partner-logo` | content or `none` | example logo | `none` | Left cover-page logo, e.g. `image("path/to/logo.png")` |
| `school-logo` | content or `none` | example logo | example logo | Right cover-page logo, e.g. `image("path/to/logo.png")` |
| `font` | string or `none` | `none` (typst built-in font) | `none` (typst built-in font) | Document font family |
| `fontsize` | length | `12.5pt` | `12.5pt` | Base font size |
| `sectionnumbering` | string or `none` | `none` (no numbering) | `none` (no numbering) | Heading numbering format, e.g. `"1.1.1"` (set in the provided templates) |
| `paper` | string | `"a4"` | `"a4"` | Paper format |
| `margin` | dictionary | `(x: 1.25in, y: 1.25in)` | `(x: 1.25in, y: 1.25in)` | Page margins |
| `cols` | integer | `1` | `1` | Number of text columns |

The parameter names `vorwort-text`, `kurzfassung-text`, `abstract-text`, `eidesstattliche-erklaerung-text` and `abnahmeerklaerung-text` are German for compatibility. A logo option set to `none` hides the logo; the example logos are only placeholders and should be replaced.

### Letter options

The letter follows DIN 5008 form B (letterhead above 45 mm, address field at 45 mm, information block at 125 mm, subject at 98.46 mm, fold and punch marks). The page layout is fixed, so `paper`, `margin`, `cols`, `sectionnumbering`, `responsible-default` and the thesis-only options are not available. In the letterhead, `project-partner-logo` is shown at the left and `school-logo` at the right above the sender block. `location` and `date` are shown right-aligned below the address field.

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `lang` | string | `"de"` | Language of labels and default texts, `"de"` or `"en"` |
| `region` | string or `none` | depends on `lang` | Text region |
| `title` | content or `none` | `none` | Subject line; repeated in the header of the following pages |
| `recipient` | array of lines, content or `none` | `none` | Recipient address (up to 5 lines fit) |
| `sender` | array of lines, content or `none` | `none` | Sender address, shown right-aligned in the letterhead below the logo and as a single underlined line (separated by ` \| `) above the recipient address (up to 5 lines fit) |
| `author` | content, string or `none` | `none` | Name below the closing |
| `location` | content or `none` | `none` | Place shown in front of the date |
| `date` | content or `none` | current date (yyyy-mm-dd) | Date |
| `info` | dictionary or `none` | `none` | Entries of the information block, e.g. `("Your reference": "JD/2026")` (about 4 entries fit above the date) |
| `salutation` | content or `none` | "Sehr geehrte Damen und Herren," / "Dear Sir or Madam," | Salutation; `none` omits it |
| `closing` | content or `none` | "Mit freundlichen Grüßen" / "Yours faithfully," | Closing phrase; `none` omits it |
| `signature` | content or `none` | `none` (3 lines of free space) | Signature between closing and `author`, e.g. `image("signature.png", height: 1.5cm)`; shown even if `closing` is `none` |
| `enclosures` | array of lines, content or `none` | `none` | List of enclosures below the signature |
| `footer-text` | content or `none` | `none` | Centered footer line, e.g. address or bank details |
| `fold-marks` | boolean | `true` | Show fold and punch marks |
| `font` | string or `none` | `none` (typst built-in font) | Document font family |
| `fontsize` | length | `11pt` | Base font size |
| `project-partner-logo` | content or `none` | `none` | Left letterhead logo |
| `school-logo` | content or `none` | example logo | Right letterhead logo |

Pages after the first one show the subject and the page number in the header.

## Chapter Responsibility

The footer of the thesis and the report shows "Responsible for the content: ..." (translated according to `lang`) next to the page number. The name comes from `responsible-default`. To set a different person per chapter, place the following directly after the chapter heading:

```typst
#set-responsible([John Smith])
```

- `#set-responsible(none)` hides the responsibility entry from there on, even when a default is configured.
- If `responsible-default` is `none`, the entry is only shown where `set-responsible` was used.
- The footer of a page uses the last `set-responsible` call that appears on or before that page.
