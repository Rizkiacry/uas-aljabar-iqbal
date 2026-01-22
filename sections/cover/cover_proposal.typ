#import "../../config.typ": *

#page(
  numbering: none,
  header: none,
  footer: none,
)[
  #align(horizon + center)[
    #text(1.2em, weight: "bold")[#upper[
      #context {
        let current_page = counter(page).get().first()
        if current_page == 1 {
          report_type
        } else {
          report_type2
        }
      }
    ]]
    \
    #text(1.2em, weight: "bold")[#upper[#title_block]]
    #image("../../media/logo_itpln.png", width: 3in)
    \
    \
    \
    #align(left)[
      #pad(left: 3cm)[
        #grid(
          columns: (auto, auto, auto, auto),
          row-gutter: .5em,
          column-gutter: 1em,
          [PENULIS], [:], [#author_name], [],
          [NIM], [:], [#author_id], [],
          [KELAS], [:], [#author_class], [],
          [DOSEN], [:], [#advisor_name], [],
        )
      ]
    ]
    #text(weight: "bold")[
      #upper[
        \
        \
        #faculty_of_study\
        #program_of_study\
        #campus_name \
        #year
      ]
    ]
  ]
]

