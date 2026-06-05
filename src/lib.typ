#import "@preview/showybox:2.0.4": showybox

#let prob_count = counter("problem")

#let prob(number: none, color: blue, ..body) = {
  // pagebreak(weak: true)
  if number != none {
    [== Problem #number]
  } else {
    [== Problem #prob_count.step() #context { prob_count.display() }]
  }
  showybox(
    frame: (
      border-color: color.darken(10%),
      body-color: color.lighten(90%),
    ),
    ..body,
  )
}

#let homework(
  title: "",
  author: "",
  course-code: "",
  course-name: "",
  instructor: "",
  semester: "",
  due: "",
  paper-size: "us-letter",
  body,
) = {
  set document(title: title, author: author)
  set page(
    paper: paper-size,
    footer: [
      #author #h(1fr) #course-code #course-name #title #h(1fr) #context counter(page).display() of #context counter(page).final().first()
    ],
  )
  grid(
    columns: (3fr, 2fr),
    align: (left + top, right + top),
    [
      #text(
        size: 24pt,
        weight: "bold",
        font: "New Computer Modern",
      )[#title]\
      #v(1em)
      #text(
        size: 16pt,
      )[#course-code #course-name]
    ],
    [
      #text(
        size: 18pt,
        weight: "bold",
      )[
        #author
      ]
      #v(1em)
      #text(size: 16pt)[#due]
    ],
  )
  line(length: 100%, stroke: 0.5pt)
  v(1em)
  body
}
