import Std
namespace BlockOnset29

theorem threshold_interpolation (c e t f0 f1 : Rat)
    (hc : 0 < c) (h4 : 4*c < 1)
    (ht : 0 <= t) (h1 : t <= 1)
    (he : e=(1-t)*(4*c)+t)
    (hf0 : 0 <= f0) (hf1 : c-1/4 <= f1) :
    c-e/4 <= (1-t)*f0+t*f1 := by
  have ha : 0 <= (1-t)*f0 := Rat.mul_nonneg (by grind) hf0
  have hb : 0 <= t*(f1-(c-1/4)) := Rat.mul_nonneg ht (by grind)
  grind

theorem small_boundary (c r : Rat) (hc : c < 1/10)
    (hr : 0 < r) (h1 : r <= 1/2) : 0 < r*(1/2-3*c)-r^2/4 := by
  have ha : 0 < r*(3/8-3*c) := Rat.mul_pos hr (by grind)
  have hb : 0 <= r*(1/2-r)/4 := by
    have h : 0 <= r*(1/2-r) := Rat.mul_nonneg (by grind) (by grind)
    grind
  have hsq : r^2=r*r := by grind
  rw [hsq]
  grind

theorem boundary_mid (c r : Rat) (hc : c < 1/10)
    (hr : 1/2 <= r) (h1 : r <= 1) : 0 < r*(1/2-c)-r^2/4-c := by
  have hp : 0 <= (r-1/2)*(1-r) := Rat.mul_nonneg (by grind) (by grind)
  have ha : 0 < (2-2*r)*(3/16-3*c/2)+(2*r-1)*(1/4-2*c) := by
    have hpos : 0 < 3/16-3*c/2 := by grind
    have hpos2 : 0 < 1/4-2*c := by grind
    by_cases h : r=1
    · grind
    · have h3 : 0 < (2-2*r)*(3/16-3*c/2) := Rat.mul_pos (by grind) hpos
      have h4 : 0 <= (2*r-1)*(1/4-2*c) := Rat.mul_nonneg (by grind) (by grind)
      grind
  have hsq : r^2=r*r := by grind
  rw [hsq]
  grind

theorem high_e_boundary (c r : Rat) (hc : c < 1/10) (hc0 : 0 <= c)
    (hr : 0 <= r) (h1 : r <= 1/3) : c-1/4 < -c*r-r^2/4 := by
  have ha : 0 <= c*(1/3-r) := Rat.mul_nonneg hc0 (by grind)
  have hb : 0 <= (1/3-r)*(1/3+r) := Rat.mul_nonneg (by grind) (by grind)
  have hsq : r^2=r*r := by grind
  rw [hsq]
  grind

#print axioms threshold_interpolation
#print axioms small_boundary
#print axioms boundary_mid
#print axioms high_e_boundary
end BlockOnset29
