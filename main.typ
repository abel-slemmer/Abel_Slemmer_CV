#let configuration = yaml("configuration.yaml")
#import "@preview/swe-cv:1.0.0": *
// Page settings
#set page(margin: (left: 1.5cm, right: 1.5cm,top: 1.5cm, bottom: 1.5cm))
#set text(size: 9pt, font: "Roboto")
#set par(leading: 0.65em)

// Main header
#grid(
  columns: (1fr, 1fr, 1fr),
  align(left)[
    #link(configuration.header.email) \
    #configuration.header.phone \
  ],
  align(center)[
    #text(weight: "semibold",size: 2em)[#configuration.header.name] \
    #link(configuration.header.website)[#configuration.header.websiteDisplayName]
  ],
  align(right)[
    #link(configuration.header.github)[#text(fill: blue)[github.com/abel-slemmer]] \
    #link(configuration.header.linkedin)[#text(fill: blue)[linkedin.com/in/abel-slemmer]] \
  ]
)

// spacer
#block(below: 1em)

// Introduction
#section([Professional Summary])
#block(
  align(left)[
    #configuration.introduction
  ]
)

// spacer
#block(below: 1em)

// Work experience
#section([Employment])
#for exp in configuration.employment [
  #exp-header((left: exp.location, center: exp.company, right: exp.date))
  #for responsibility in exp.responsibilities [
    - #responsibility
  ]
  #block(below: 0.3em)
]

// spacer
#block(below: 1em)

// Projects
#section([Projects])
#for project in configuration.projects [
  #project-header((title: project.title, website: project.website))
  #for contribution in project.contributions [
    - #contribution
  ]
]

// spacer
#block(below: 1em)

// Technical skills
#section([Technical Skills])
- Testing: #for skill in configuration.skills.testing [
  #skill,
]
- Languages: #for skill in configuration.skills.languages [
  #skill,
]
- CI/CD: #for skill in configuration.skills.ci_cd [
  #skill,
]
- Infrastructure: #for skill in configuration.skills.infrastructure [
  #skill,
]
- Other: #for skill in configuration.skills.other [
  #skill,
]

// spacer
#block(below: 1em)

// Education
#section([Education])
#for ed in configuration.education [
  #exp-header((left: ed.location, center: ed.name, right: ed.date))
  - #ed.degree
]
