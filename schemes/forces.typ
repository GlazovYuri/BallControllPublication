#import "@preview/cetz:0.4.2"


#let force-arrow(origin, angle, length, label, name: "F", anch: "west") = {
  import cetz.draw: *

  let (ox, oy) = origin
  let ex = ox + length * calc.cos(angle)
  let ey = oy + length * calc.sin(angle)
  let end = (ex, ey)

  circle(origin, radius: 0.04, stroke: black, fill: black)

  line(
    origin,
    end,
    name: name,
    stroke: 1pt,
    mark: (end: ">"),
  )

  content(
    (name + ".end", 0.5, name + ".start"),
    angle: 0deg,
    padding: 0.15,
    anchor: anch,
    text(size: 16pt)[
      #label
    ],
  )
}

#let iso-scheme() = cetz.canvas({
  import cetz.draw: *

  ortho({
    on-xz(y: -6, {
      circle((1, -1), radius: 4, stroke: green, fill: green)

    })

    on-xz(y: -5, {
      force-arrow((0, 5), 0deg, 2, $X$, anch: "north")
      force-arrow((0, 5), 90deg, 2, $Y$, anch: "north")
    })
    on-xy(z: 5, {
      force-arrow((0, -5), 90deg, 2, $Z$, anch: "east")
    })
  })

  let circ_radius = 3
  circle((1.5, -circ_radius), radius: circ_radius, stroke: black, fill: orange)

  ortho({
    let r = 1
    let h = 10
    let sq = 0.707
    let rq = r * sq
    let dh = 5

    on-xy(z: -h / 2, {
      circle((0, 0), radius: r, stroke: black, fill: gray)
    })

    line(
      (-rq, rq, -h / 2),
      (rq, -rq, -h / 2),
      (rq, -rq, h / 2),
      (-rq, rq, h / 2),
      close: true,
      fill: gray,
      stroke: (thickness: 0.8pt, paint: gray),
    )

    on-xy(z: h / 2, {
      circle((0, 0), radius: r, stroke: black, fill: gray)
    })

    line((-rq, rq, -h / 2), (-rq, rq + 0.001, h / 2), stroke: black)
    line((rq, -rq, -h / 2), (rq, -rq, h / 2), stroke: black)

    let r = circ_radius

    on-xz({
      arc(
        (3.37, -circ_radius, 3.61),
        radius: r,
        start: -45deg,
        stop: 135deg,
        stroke: black,
      )
    })
  })
})

#let scheme_xy() = cetz.canvas({
  import cetz.draw: *

  rect((-3.5, 3.5), (3.5, -2.5), fill: green)
  force-arrow((-2, -1.5), 180deg, 0.9, $y$, anch: "south")
  force-arrow((-2, -1.5), -90deg, 0.9, $x$, anch: "west")

  circle((0, 0), radius: 2, stroke: black, fill: orange)
  rect((-3, 2.75), (3, 1.25), fill: gray)
  line(
    (-3.3, 2),
    (3.3, 2),
    stroke: (thickness: 0.3pt, dash: "dashed", paint: black),
  )
  arc(
    (calc.sqrt(4 - 1.3 * 1.3), 1.3),
    radius: 2,
    start: 40deg,
    stop: 140deg,
    stroke: (thickness: 1pt, dash: "dashed", paint: black),
  )

  force-arrow((0, 1.75), 130deg, 1.1, $arrow(F_(т р 1))$, anch: "east")
  force-arrow((0, 1.75), -90deg, 1.3, $arrow(N_1)$, anch: "north-east")
  force-arrow((0, 0), 70deg, 1, $arrow(F_(т р 2))$)
})

#let scheme_xz() = cetz.canvas({
  import cetz.draw: *

  rect((-3.5, 3.5), (2.5, -2.5), fill: none)
  rect((-3.5, -2), (2.5, -2.5), fill: green)
  force-arrow((-3, -1.4), 90deg, 0.9, $z$, anch: "east")
  force-arrow((-3, -1.4), 0deg, 0.9, $x$, anch: "north")

  circle((0, 0), radius: 2, stroke: black, fill: orange)
  circle((-2.75 / 1.414, 2.75 / 1.414), radius: 0.75, stroke: black, fill: gray)
  circle((-2.75 / 1.414, 2.75 / 1.414), radius: 0.04, stroke: black, fill: gray)

  force-arrow((-1.3, 1.3), -135deg, 1.5, $arrow(F_(т р 1))$, anch: "south-east")
  force-arrow((-1.3, 1.3), -45deg, 1.25, $arrow(N_1)$, anch: "south-west")
  force-arrow((0, 0), -90deg, 0.8, $m arrow(g)$)
  force-arrow((0, -1.8), 180deg, 1.2, $arrow(F_(т р 2))$, anch: "south")
  force-arrow((0, -1.8), 90deg, 0.8, $arrow(N_2)$, anch: "west")


  arc(
    (0, 2.2),
    radius: 2.2,
    start: 90deg,
    stop: 45deg,
    stroke: (thickness: 1pt, paint: black),
    mark: (start: ">"),
  )

  arc(
    (-2.75 / 1.414, 2.75 / 1.414 + 0.95),
    radius: 0.95,
    start: 90deg,
    stop: 25deg,
    stroke: (thickness: 1pt, paint: black),
    mark: (end: ">"),
  )
})

#let scheme_yz() = cetz.canvas({
  import cetz.draw: *

  rect((-3.5, 3.5), (3.5, -2.5), fill: none)
  rect((-3.5, -2), (3.5, -2.5), fill: green)
  force-arrow((-2.4, -1.3), 90deg, 0.9, $z$, anch: "west")
  force-arrow((-2.4, -1.3), 180deg, 0.9, $y$, anch: "north")

  rect((-3, 3 / 1.414 - 0.75), (3, 3 / 1.414 + 0.75), fill: gray)
  line(
    (-3.3, 3 / 1.414),
    (3.3, 3 / 1.414),
    stroke: (thickness: 0.3pt, dash: "dashed", paint: black),
  )
  circle((0, 0), radius: 2, stroke: black, fill: orange)

  force-arrow((0, 1.75), -180deg, 1.3, $arrow(F_(т р 1))$, anch: "south")
  force-arrow((0, 1.75), -90deg, 1., $arrow(N_1)$, anch: "west")
  force-arrow((0, 0), -90deg, 0.8, $m arrow(g)$)
  force-arrow((0, -1.8), 0deg, 1.2, $arrow(F_(т р 2))$, anch: "south")
  force-arrow((0, -1.8), 90deg, 0.8, $arrow(N_2)$, anch: "east")


  line(
    (1.5, 3 / 1.414 - 0.75),
    (0.7, 3 / 1.414 - 0.75),
    stroke: (thickness: 1pt, dash: "dashed", paint: black),
  )

  line(
    (-1.5, 3 / 1.414 - 0.75),
    (0, 3 / 1.414 - 0.75),
    stroke: (thickness: 1pt, dash: "dashed", paint: black),
  )
})
