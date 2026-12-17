import Std

set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false

namespace LargePowerQubit142

theorem mixed_direction (a b : Rat) (hb : b ≠ 0) :
    a*(2*b)^2 + 2*b*(2*b)*(-a-1) < 0 := by
  have he : a*(2*b)^2 + 2*b*(2*b)*(-a-1) = -4*b^2 := by grind
  rw [he]
  have hs : 0 < b*b := by
    by_cases h : 0 < b
    · exact Rat.mul_pos h h
    · have hneg : 0 < -b := by grind
      have hn := Rat.mul_pos hneg hneg
      grind
  grind

theorem rotation_identity (z : Rat) :
    (1+z)*(1-z) = 1-z*z := by grind

def m00 (e : Rat) : Rat :=
  let a : Rat := 3/5; let b : Rat := 4/5
  let x := 43*e/5; let y := -26*e/5
  let g00 := a*a+x*x; let g01 := a*b+x*y
  let h00 := a*a+b*b; let h01 := a*x+b*y
  (g00*g00+g01*g01+h00*h00+h01*h01)/2

def m01 (e : Rat) : Rat :=
  let a : Rat := 3/5; let b : Rat := 4/5
  let x := 43*e/5; let y := -26*e/5
  let g00 := a*a+x*x; let g01 := a*b+x*y; let g11 := b*b+y*y
  let h00 := a*a+b*b; let h01 := a*x+b*y; let h11 := x*x+y*y
  (g01*(g00+g11)+h01*(h00+h11))/2

def m11 (e : Rat) : Rat :=
  let a : Rat := 3/5; let b : Rat := 4/5
  let x := 43*e/5; let y := -26*e/5
  let g01 := a*b+x*y; let g11 := b*b+y*y
  let h01 := a*x+b*y; let h11 := x*x+y*y
  (g01*g01+g11*g11+h01*h01+h11*h11)/2

def trM (e : Rat) : Rat := m00 e + m11 e
def detM (e : Rat) : Rat := m00 e * m11 e - (m01 e)^2

theorem midpoint_invariants : trM 0 = 1 ∧ detM 0 = 4/25 := by
  simp [trM, detM, m00, m01, m11]
  grind

theorem endpoint_invariants :
    trM (1/100) = 100030201/100000000 ∧
    trM (-1/100) = 100030201/100000000 ∧
    detM (1/100) = 157457133402800149/1000000000000000000 ∧
    detM (-1/100) = 162308955144912949/1000000000000000000 := by
  simp [trM, detM, m00, m01, m11]
  grind

theorem root_upper_bounds :
    0 < detM (1/100) ∧ detM (1/100) < (396809/1000000)^2 ∧
    0 < detM (-1/100) ∧ detM (-1/100) < (402876/1000000)^2 := by
  simp [trM, detM, m00, m01, m11]
  grind

theorem strict_fourth_power_margin :
    trM 0 + 2*(2/5) >
      (trM (1/100) + 2*(396809/1000000) +
       trM (-1/100) + 2*(402876/1000000))/2 := by
  simp [trM, detM, m00, m01, m11]
  grind

#print axioms mixed_direction
#print axioms rotation_identity
#print axioms midpoint_invariants
#print axioms endpoint_invariants
#print axioms root_upper_bounds
#print axioms strict_fourth_power_margin
end LargePowerQubit142
