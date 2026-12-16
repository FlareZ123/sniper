import Std

/-- Common numerator of the two imaginary logarithmic-derivative terms. -/
theorem pair_imag_numerator (d y v : Rat) :
    -(y-v)*(d^2+(y+v)^2) -(y+v)*(d^2+(y-v)^2)
      = -2*y*(d^2+y^2-v^2) := by grind

/-- Outside a conjugate pair's Jensen disk its imaginary contribution
    in the upper half-plane has negative numerator. -/
theorem outside_disk_negative (d y v : Rat) (hy : 0 < y)
    (h : v^2 < d^2+y^2) :
    -2*y*(d^2+y^2-v^2) < 0 := by
  have hp := Rat.mul_pos (by grind : 0 < 2*y) (by grind : 0 < d^2+y^2-v^2)
  grind

/-- One finite real differential factor can shrink a nonreal-free horizontal
    zone by at most the common strip half-width. -/
theorem projection_margin (x u R A v : Rat)
    (hx1 : -R ≤ x) (hx2 : x ≤ R) (hv : v ≤ A)
    (hu : R+A < u ∨ u < -(R+A)) :
    v < u-x ∨ v < x-u := by
  rcases hu with h | h <;> grind

#print axioms pair_imag_numerator
#print axioms outside_disk_negative
#print axioms projection_margin
