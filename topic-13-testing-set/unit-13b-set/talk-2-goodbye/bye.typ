#import "@preview/touying:0.7.3": *
#import themes.stargazer: *
#show: stargazer-theme.with(
  aspect-ratio: "16-9",
  config-info(
    color: rgb("#c6f1c7"),
    title: [Python Programming Fundamentals],
    subtitle: [12 weeks of learning — look how far we have come!],
    author: [Programming Fundamentals Team],
    institution: [SETU],
  ),
)
#let highlight(body) = block(fill: rgb("#e8f5e9"), radius: 8pt, inset: 14pt, width: 100%)[#align(center)[#body]]
#title-slide()

#slide(title: [Remember Where We Started?])[
  #align(center)[
    #text(size: 28pt, fill: rgb("#3572A5"))[`print("Hello, World!")`]
  ]
  #v(12pt)
  - Our first variables, expressions, inputs and outputs.
  - Making decisions with selection and repeating tasks with loops.
  - Breaking problems into smaller steps with functions.
  #v(8pt)
  #highlight[*What once seemed complicated is now part of our everyday programming vocabulary.*]
]

#slide(title: [From Small Programs to Real Applications])[
  #grid(columns: (1fr, 1fr), gutter: 22pt,
    [*Working with data*
      - Strings, lists and dictionaries
      - Searching and organising records
      - Menus and CRUD operations
      - Rule-based decision making],
    [*Making programs more robust*
      - Files, JSON and persistence
      - Input validation and exceptions
      - Modules, imports and paths
      - Debugging in VS Code],
  )
  #v(12pt)
  #highlight[We moved from solving small problems to building applications that manage information and make decisions.]
]

#slide(title: [Thinking Like Software Developers])[
  #grid(columns: (1fr, 1fr), gutter: 22pt,
    [*Object-oriented programming*
      - Classes, objects and constructors
      - Methods, properties and validation
      - Encapsulation and abstraction
      - Inheritance and polymorphism],
    [*Building better software*
      - Collections of objects and OO CRUD
      - Unit testing and Pytest
      - Libraries, pip and environments
      - Choosing collections, including sets],
  )
  #v(12pt)
  #highlight[We are not just writing code anymore. We are learning to design, test and maintain software.]
]

#slide(title: [Look at What We Can Build Now!])[
  #grid(columns: (1fr, 1fr), gutter: 20pt,
    block(fill: rgb("#eaf2ff"), radius: 8pt, inset: 14pt)[
      *Bank application*
      - Model accounts as objects.
      - Manage a collection of accounts.
      - Validate, save and test our data.
    ],
    block(fill: rgb("#e8f5e9"), radius: 8pt, inset: 14pt)[
      *PC Troubleshooter*
      - Ask questions and collect answers.
      - Match rules and recommend advice.
      - Store knowledge and consultation history.
    ],
  )
  #v(12pt)
  #highlight[*From Hello World to an expert system in just 12 weeks!*]
]

#slide(title: [One Last Challenge — Assignment 2])[
  Our expert system assignment brings together much of what we have learned.
  
  - Build and check your questions, rules and recommendations.
  - Check your classes, knowledge persistence and input validation.
  - Test normal, unusual and invalid scenarios.
  - Make sure you understand and can explain your own code.
  - Check the submission instructions and deadline.
  #highlight[Work in small steps. Get one feature working, test it, then move on.]
]

#slide(title: [Keep Going — You Are Programmers!])[
  - You not need to memorise every Python method.
  - You do need to know how to break down a problem, find information and evaluate a solution.
  - Errors, debugging and asking questions are all part of programming.
  - AI and libraries can help us, but understanding and ownership of our code still matter.
  #v(10pt)
  #highlight[*The most important skill is knowing how to keep learning.*]
]

#slide(title: [Congratulations!])[
  #align(center)[
    #text(size: 32pt, weight: "bold", fill: rgb("#267344"))[12 weeks. A huge amount of progress.]
    #v(18pt)
    Learning to program takes time, patience and practice.
    #v(10pt)
    Whether this was your first experience of coding or you were building on existing skills, take a moment to recognise how far you have come.
    #v(18pt)
    #text(size: 23pt, weight: "bold")[Well done on getting this far!]
  ]
]

#slide(title: [Thank You!])[
  #align(center)[
    #text(size: 30pt, weight: "bold", fill: rgb("#267344"))[Thank you for being part of our classes.]
    #v(14pt)
    Thank you for your questions, your contributions, your interaction and your willingness to give things a go.
    #v(12pt)
    Your questions and discussions have helped make these classes better for everyone.
    #v(18pt)
    *Best of luck with Assignment 2!*
    #v(10pt)
    We wish you all a very Happy Christmas and a well-earned break.
  ]
  
]
#slide(title: [])[
  #align(center + horizon)[
    #image("assets/thanks.png", width: 100%)
  ]
]
