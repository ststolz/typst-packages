// this import is only needed for set-responsible and can also be added at the very end
#import "@preview/bhs-school-bundle:0.3.4": *

#set-responsible([Claudio Landerer])

// heading function used instead of = to suppress numbering and the entry in the table of contents
#heading(level: 1, numbering: none, outlined: false)[Introductory Remarks]
<introductory-remarks>
#heading(level: 1, numbering: none, outlined: false)[Notations]
<notations>
Description of how code, notes, quotations, etc. are formatted

= Introduction
<introduction>

= Project Management
<project-management>
== Meta Information
<meta-information>
- Project team: \[List of the team members and their areas of
  responsibility\]

- Project supervisors: \[List of the project supervisors\]

- Project partner: \[Company name, address and contact person of the
  project supervisor\]

== Preliminary Surveys
<preliminary-surveys>
=== Current State
<current-state>
=== Target State
<target-state>
=== Project Environment Analysis
<project-environment-analysis>
- Identification of the stakeholders

- Characterisation of the stakeholders

- Measures

- Graphical representation of the environment

=== Risk Analysis
<risk-analysis>
- Risk matrix

== Requirements Specification
<requirements-specification>
=== Objectives
<objectives>
- Project description

- Current state

- Target state

- Non-goals (delimitation criteria)

=== Product Usage and Environment
<product-usage-and-environment>
- Field of application

- Target groups

- Operating conditions

- Hardware/software environment

=== Functionalities
<functionalities>
- MUST requirements

  - Functional

  - Non-functional

- CAN requirements

  - Functional

  - Non-functional

=== Test Scenarios and Test Cases
<test-scenarios-and-test-cases>
- Description of the test methodology

- Test case 1

- Test case 2

- …

=== Delivery Agreement
<delivery-agreement>
- Scope of delivery

- Mode

- Distribution (deployment)

== Problem Analysis
<problem-analysis>
=== Use Case Analysis
<use-case-analysis>
- Identify use cases based on user goals:

  - Identify the users of a system

  - Identify user goals (interviews)

  - Define a use case list per user

- Identify use cases based on events:

  - An external event triggers a process

  - A temporal event triggers a process (a point in time is reached)

  - State event (a change of state in the system triggers a process)

- Tools:

  - Use case descriptions (textual, tabular)

  - Use case diagram

  - Activity diagram for the use case (depict the interaction between
    actor and system)

  - System sequence diagram (special case of a sequence diagram: only 1
    actor and 1 object, the object being the complete system; it is
    about the input/output requirements to be depicted)

=== Domain Class Modelling
<domain-class-modelling>
- Identify the \"things\" (roles, units, devices, events, etc.) the
  project is about

- ER modelling or class diagrams

- State diagrams (to depict the life cycle of domain classes)

=== User Interface Design
<user-interface-design>
- Mockups

- Wireframes

== Planning
<planning>
=== Work Breakdown Structure
<work-breakdown-structure>
=== Milestones
<milestones>
=== Scheduling
<scheduling>
Gantt chart

=== Acceptance Criteria
<acceptance-criteria>
=== Evaluation Plans
<evaluation-plans>
=== Additions and Open Points
<additions-and-open-points>
= Presentation of the Product
<presentation-of-the-product>
Presentation of the finished product using screenshots, pictures and
explanations.

= Technologies Used
<technologies-used>
- All technologies that were used.

- Technologies known from class: only name them and describe their
  purpose in the project, not the technologies themselves.

- Technologies not known from class: describe them in detail, including
  their use in the project

- Focus on the frameworks used

= System Design
<system-design>
== Architecture
<architecture>
=== C4 Model
<c4-model>
Description of the software architecture using the C4 model:
#link("https://c4model.com/").

Presentation and description of the system architecture.

- static decomposition of the system into its physical parts
  (components, component diagram)

- (textual) description of the dynamic interaction of all components

- (textual) description of the architecture strategy, i.e. how the
  architecture is supposed to work in terms of statics and dynamics.

- Use of reference architectures or architectural patterns (as
  templates, e.g. MVC, plugin, pipes and filters)

  - MVC

  - Layers

  - Pipes

  - Request broker

  - Service-oriented

=== User Interfaces
<user-interfaces>
- Design of the UI

- Dialogues, dialogue control, ergonomics, layout, input validation

=== Data Storage Concept
<data-storage-concept>
- Design of the database (ER model)

- Design of the access to this data (data storage concept)

- Caching, transactions

=== Exception Handling Concept
<exception-handling-concept>
- System-wide definition of how exceptions are handled

- Exceptions mainly originate from the areas UI, persistence and
  workflow management

=== Security Concept
<security-concept>
Description of all security-relevant design decisions

- Design of the security elements

- Design of safety elements (fault tolerance, availability, etc.)

=== Design of the Test Environment
<design-of-the-test-environment>
- how testing is done (unit testing, integration testing, system tests,
  acceptance tests)

- Test environment, test process, test strategy, test methods, test
  cases

=== Design of the Runtime Environment
<design-of-the-runtime-environment>
- Deployment (DevOps)

- Operation (especially starting up and shutting down the application)

== Detailed Design
<detailed-design>
Design of every single use case

- Derive design class diagrams from the domain class diagram (including
  detailed depiction and use of inheritance hierarchies, abstract
  classes, interfaces)

- Derive sequence diagrams from the system sequence diagram

- Activity diagrams

- Detailed state diagrams for important classes

Use of CRC cards (Class, Responsibilities, Collaboration) for the
classes

- to define responsibilities and collaboration between classes and

- to focus on the design of the business logic

Design classes for every single use case can be, for example:

- UI classes

- Data access classes

- Entity classes (domain classes)

- Controller classes

- Business logic classes

- View classes

Optimisation of the design (modularisation, extensibility,
readability):

- Optimise coupling

- Optimise cohesion

- SOLID

- Apply design patterns

= Implementation
<implementation>
#set-responsible([JDOE])
Detailed description of the implementation of all subcomponents of the
software along the most central use cases:

- GUI implementation

- Controller logic

- Business logic

- Database access

- GUI implementation

- Controller logic

- Business logic

- Database access

- GUI implementation

- Controller logic

- Business logic

- Database access

- GUI implementation

- Controller logic

- Business logic

- Database access

Detailed description of the test strategy (test-driven development):

- Unit tests (functional)

- Integration tests

On code sequences:

- short code sequences directly in the text (with line numbers that can
  be referred to in the description)

- long code sequences in the appendix (with line numbers) and refer to
  them

= Deployment
<deployment>
- Implementation of the runtime environment

- Deployment

- DevOps topic

= Tests
<tests>
== System Tests
<system-tests>
System tests of all implemented functionalities according to the
requirements specification

- Description of the test strategy

- Test case 1

- Test case 2

- Test case 3

- …

== Acceptance Tests
<acceptance-tests>
= Evaluation
<evaluation>
== Project Evaluation
<project-evaluation>
Comparison of the planned and the actual schedule.

== Product Evaluation
<product-evaluation>
Comparison of the planned and the actually implemented product
functionalities.

== Conclusion
<conclusion>
Findings of the individual authors.

= User Manual
<user-manual>
if required by the project

= Business Context
<business-context>
Business part

= Summary
<summary>

- Somewhat longer form of the abstract

- Detailed description of the output of the work

= Example Chapter
<example-chapter>

#set-responsible([Stefan Stolz])

== Special Functions
<special-functions>

== Citation Examples
<citation-examples>
This is a citation with parentheses, @resnick_distributed_1996, and a
citation without parentheses, to integrate the author name into a sentence: #cite(label("harel_situating_1991"), form: "prose"). Here is the same
citation with a page number and parentheses
@resnick_distributed_1996[p. 42].

If a paragraph from a source is adopted in meaning (not verbatim), the
corresponding citation can be given in parentheses after the paragraph.
@anastopoulou_constructionism_2012

If a citation is given in the text, e.g. like this
#cite(label("beer_rudolf_aspekte_2011"), form: "prose"), the parentheses can be omitted.

The following paragraph shows a block quotation (a verbatim passage
from a source):

#quote(block: true)[
Dr. Heinrich Faust is a respected scientist and academic who, despite
his scientific studies and a good education, cannot quench his thirst
for knowledge. One night he sits in his study and ponders the meaning
of life, but finds no answers. He then turns to the world of spirits.
He conjures an earth spirit and tries to put himself on an equal footing
with the spirits, but does not succeed. Driven by powerlessness, he
wants to take his own life. His suicide attempt is, however, disturbed
by the ringing of bells on Easter Day and his childhood memories.

@ackermann_piagets_2001
]

Here a verbatim quotation is given inline:
#quote[This is a small direct quotation.] #cite(label("gohlich_lernen:_2007"))

And then it simply continues right after.

== Figure Examples
<figure-examples>
This is how you can refer to @fig:ArduExample in typst, for example.
You assign the identifier for the reference yourself with the "label"
command at the figure.

Every figure must not only have at least one reference in the text. A
caption is also required. For this caption it is stipulated that the
caption alone must be sufficient to understand what can be seen in the
picture.

The next important point is the source information for figures. The
author must have the necessary rights for every figure and ideally
states them with the figure. You can see this in @fig:ArduExample on
page.

It is important to understand that typst takes care of the positioning
of figures. You define the figure with the figure function where you
roughly want to have the figure, typst does the rest.

#figure(
  image("./typst_media/figures/Arduino_Example.jpg", width: 72%),
  caption: [
    Background: Arduino board; foreground: a row of lights and a light
    sensor (photoresistor); in this example the row of lights is
    controlled depending on the brightness of the ambient light. With
    slight modifications, a light barrier or a brightness control for
    the smartphone can be simulated.
  ]
)<fig:ArduExample>

==== Table Examples
<table-examples>
@tbl:lineBreak is an example of a simple table with a line break,
@tbl:shiftReg of a more elaborate table with a figure and a heading.


#figure( 
  table(
    columns: 2,
    align: left,
    [Use Case], [Opret Server],
    [Scenarie], [#lorem(40)],
  ),
  caption: [Simple table with line break],
)<tbl:lineBreak>


#figure(
    stack(
      image("./typst_media/figures/shift_reg.png", width: 28%),
      table(
        columns: 2,
        align: left,
        inset: 6pt,
        [$V_(c c)$],
        [Positive supply voltage],
        [GND],
        [Ground],
        [SER IN],
        [Data pin],
        [SRCK],
        [Clock pin],
        [RCK],
        [Latch pin],
        [$overline(S R C L R)$],
        [If #strong[shift-register clear] is LOW, the input registers are
        cleared],
        [$overline(G)$],
        [If #strong[output enable] is HIGH, the data in the output
        buffer is kept LOW],
      ),
    ),
    caption: [Elaborate table with figure and caption],
)<tbl:shiftReg>

Tables are very complicated to create in typst. Alternatively, you can
design the tables in another program and insert them as an image. This
image can then be used inside a figure. Keep in mind, however, that
creating the tables in typst is the clean way.

== List Examples
<list-examples>
A list is shown below:

- I know that many devices of daily life are controlled by computers and
  can name and use those relevant to me.

  + And now a numbering

  + And now a numbering

- I can name the important components of a computer system (input
  devices, output devices and central unit), can describe their
  functions and operate them.

And now a numbering:

+ Item

  + Sub-item

  + Sub-item

    - And now another level without numbering

    - And now another level without numbering

+ Item

+ Item

+ Item

+ Item

== Symbol Examples
<symbol-examples>
Comprehensive lists can be found on the internet. Common examples:

Copyright: ©, Trademark: or #super[TM], Registered: , DOLLAR: , EURO: ,
Infinity: $oo$ (mathematical symbol, hence in math mode for
formulas), Greek symbols: $alpha$, $beta$, ..., Check mark: \$\\surd\$

== Formulas
<formulas>
The well known Pythagorean theorem $x^2 plus y^2 eq z^2$ was proved to
be invalid for other exponents. Meaning the next equation has no integer
solutions:

$ x^n plus y^n eq z^n $

Below is a block with a simple #link(<eq:simple>)[\[eq:simple\]] and a
complex #link(<eq:line1>)[\[eq:complex\]] equation, as well as a block
with several lines #link(<eq:line1>)[\[eq:line1\]] and
#link(<eq:line2>)[\[eq:line2\]].

$ sqrt(a^2 plus b^2) eq c $
<eq:simple>

$ r eq frac(sum_(i eq 0)^n lr((lr((x_i minus m x)) ast.basic lr((y_(i minus d) minus m y)))), sqrt(sum_(i eq 0)^n lr((x_i minus m x))^2) sqrt(sum_(i eq 0)^n lr((y_(i minus d) minus m))^2)) $
<eq:line1>

$ G T C G A C G A A T T C T A G T T C T A G G G T A A A C\
C T T C A A T A C T A C A C T T G C A G G A T C C $
<eq:line2>

== Code Sequence Example
<code-sequence-example>
In @code:qj you can see a quick sort listing in the programming
language JAVA. Typst takes care of the formatting of code blocks, and
the language can be configured as desired.

=== Quicksort in JAVA
<quicksort-in-java>

#figure(
  kind: "listing",
  supplement: [Listing],
  caption: [Quicksort in JAVA],
```java
public class QuickSort {
  public static void main(String[] args) {
    int[] x = { 9, 2, 4, 7, 3, 7, 10 };
    System.out.println(Arrays.toString(x));

    int low = 0;
    int high = x.length - 1;

    quickSort(x, low, high);
    System.out.println(Arrays.toString(x));

  public static void quickSort(int[] arr, int low, int high) {
    if (arr == null || arr.length == 0)
    return;

    if (low >= high)
    return;

    // pick the pivot
    int middle = low + (high - low) / 2;
    int pivot = arr[middle];

    // make left < pivot and right > pivot
    int i = low, j = high;
    while (i <= j) {
    while (arr[i] < pivot) {
      i++;
    }

    while (arr[j] > pivot) {
      j--;
    }

    if (i <= j) {
      int temp = arr[i];
      arr[i] = arr[j];
      arr[j] = temp;
      i++;
      j--;
      }
    }

    // recursively sort two sub parts
    if (low < j)
      quickSort(arr, low, j);

    if (high > i)
      quickSort(arr, i, high); 
  }
}
```
)
<code:qj>

== Mermaid Diagrams

@figure:mermaid shows a simple figure created with mermaid code. In @figure:mermaid-big a more complex figure is generated, which uses an environment with line breaks for clarity.

Some filler text follows: #lorem(200)

#lorem(100)

#figure(
  placement: auto,
  mermaid(
    "graph TD; A-->B;",
  ),
  caption: [A simple Mermaid diagram]
)<figure:mermaid>

#figure(
  placement: auto,
  ```mermaid
  graph TD
      Addr[Taproot address: bc1p...] --> MAST[Merkle tree / MAST]
      MAST --> PathA[Path A: Immediately]
      MAST --> PathB[Path B: Later]
      
      PathA --> KeyA[Everyday key]
      KeyA --> DispA[Ready to use immediately]
      
      PathB --> KeyB[Backup key]
      KeyB --> CSV[OP_CHECKSEQUENCEVERIFY]
      CSV --> DispB[Active after e.g. 1 year of inactivity]
      
      style Addr fill:#1c3d5a,stroke:#333,stroke-width:2px,color:#fff
      style PathA fill:#d4edda,stroke:#28a745,stroke-width:1px
      style PathB fill:#f8d7da,stroke:#dc3545,stroke-width:1px
  ```,
  caption: [A more complex Mermaid diagram]
)<figure:mermaid-big>

= Appendix Chapter
<appendix-chapter>
== Appendix Section
<appendix-section>
Test text

#bibliography(("Literaturverzeichnis_Beispielkapitel.biblatex.bib","Literaturverzeichnis_overwrite.bib"), style: "harvard-cite-them-right")
