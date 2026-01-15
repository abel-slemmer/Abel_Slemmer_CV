#let configuration = yaml("configuration.yaml")
#import "@preview/swe-cv:1.0.0": *
// Page settings
#set page(margin: (left: 1.5cm, right: 1.5cm, top: 1.4cm, bottom: 1.4cm))
#set text(size: 9pt, font: "Arial")
#set par(leading: 0.62em)

// Main header with background
#block(
  fill: rgb("#f0f0f0"),
  inset: 0.75em,
  radius: 4pt,
  width: 100%,
)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    align(left)[
      #link(configuration.header.email)[#text(size: 8pt)[#configuration.header.email.slice(7)]] \
      #text(size: 8pt)[#configuration.header.phone] \
    ],
    align(center)[
      #text(weight: "semibold",size: 1.8em)[#configuration.header.name] \
      #text(size: 8pt)[#link(configuration.header.website)[#configuration.header.websiteDisplayName]]
    ],
    align(right)[
      #text(size: 8pt)[#link(configuration.header.github)[#text(fill: blue)[github.com/abel-slemmer]]] \
      #text(size: 8pt)[#link(configuration.header.linkedin)[#text(fill: blue)[linkedin.com/in/abel-slemmer]]] \
    ]
  )
]

// spacer
#block(below: 0.9em)

// Introduction
#section([Professional Summary])
#block(
  inset: (left: 0.3em),
)[
  #configuration.introduction
]

// spacer
#block(below: 0.9em)

// Work experience
#section([Employment])
#for exp in configuration.employment [
  #exp-header((left: exp.location, center: exp.company, right: exp.date))
  #for responsibility in exp.responsibilities [
    - #responsibility
  ]
  #block(below: 0.35em)
]

// spacer
#block(below: 0.9em)

// Projects
#section([Projects])
#for project in configuration.projects [
  #project-header((title: project.title, website: project.website))
  #for contribution in project.contributions [
    - #contribution
  ]
]

// spacer
#block(below: 0.9em)

// Technical skills
#section([Technical Skills])
- *Testing:* #for skill in configuration.skills.testing [
  #skill,
]
- *Languages:* #for skill in configuration.skills.languages [
  #skill,
]
- *CI/CD:* #for skill in configuration.skills.ci_cd [
  #skill,
]
- *Infrastructure:* #for skill in configuration.skills.infrastructure [
  #skill,
]
- *Other:* #for skill in configuration.skills.other [
  #skill,
]

// spacer
#block(below: 0.9em)

// Education
#section([Education])
#for ed in configuration.education [
  #exp-header((left: ed.location, center: ed.name, right: ed.date))
  - #ed.degree
]
