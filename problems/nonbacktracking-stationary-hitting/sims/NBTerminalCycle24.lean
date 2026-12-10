import Lean

/- Exact scalar identities for shortening a terminal cycle to a triangle. -/
namespace NBTerminalCycle24

private theorem sq_nonneg (a : Rat) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg (show 0 <= -a by grind) (show 0 <= -a by grind)
    grind

/-- The extra energy at a degree-two target is a one-variable square
    completion; a is the asymmetric source accumulation. -/
theorem cycle_minimum (z a : Rat) :
    z^2/3+(z+a)^2-a^2/4=(4/3)*(z+3*a/4)^2 := by grind

/-- Total cycle-cap loss numerator, for cycle length c. -/
def cap (m c : Rat) := (c/2-2/3)*m^2+2*c*m-(3/2)*c^2-c*(c-1)*(c-2)/24
/-- Sum of the new bridge target losses for side edge counts 4,...,c. -/
def inserted (m c : Rat) := (c*(c+1)-12)*m-c*(c+1)*(2*c+1)/3+28

theorem cap_triangle (m : Rat) : cap m 3 = (5/6)*m^2+6*m-55/4 := by grind [cap]

theorem surgery_identity (m c : Rat) :
    8*(cap m c-cap m 3-inserted m c)=
      (c-3)*(4*(m-c-2)^2+(c-2)^2+18) := by grind [cap,inserted]

theorem surgery_strict (m c : Rat) (hc : 3 < c) :
    cap m 3+inserted m c < cap m c := by
  have h1 := sq_nonneg (m-c-2)
  have h2 := sq_nonneg (c-2)
  have h3 := Rat.mul_pos (show 0 < c-3 by grind)
    (show 0 < 4*(m-c-2)^2+(c-2)^2+18 by grind)
  have hid := surgery_identity m c
  grind

#print axioms cycle_minimum
#print axioms cap_triangle
#print axioms surgery_identity
#print axioms surgery_strict
end NBTerminalCycle24
