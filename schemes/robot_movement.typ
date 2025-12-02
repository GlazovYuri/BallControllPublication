#import "@preview/cetz:0.4.2"


#let robot(center, radius: 1, with_ball: true) = {
  import cetz.draw: *

  circle(center, radius: radius, stroke: black, fill: gray)
  let (cx, cy) = center
  rect((cx - radius, cy + 0.8 * radius), (cx + radius, cy + radius * 1.1), fill: white, stroke: none)
  if (with_ball) {
    circle((cx, cy + radius), radius: 0.25 * radius, stroke: black, fill: orange)
  }
}

#let stable_case() = cetz.canvas({
  import cetz.draw: *


  circle((0, 0), radius: 0.025, fill: black)
  arc(
    (-7, 0),
    radius: 7,
    start: 180deg,
    stop: 270deg,
    stroke: (thickness: 0.6pt, paint: black),
    mark: (start: ">"),
  )
  for _ in (1, 2, 3) {
    robot((-5, 0), radius: 1)
    line(
      (-5.5, 0),
      (0.5, 0),
      stroke: (thickness: 0.3pt, dash: "dashed", paint: black),
    )
    circle((-5, 0), radius: 0.025, fill: black)
    rotate(40deg)
  }
})
