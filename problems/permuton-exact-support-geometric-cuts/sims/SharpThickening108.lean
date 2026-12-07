import Std

namespace SharpThickening108

-- Rational arithmetic core of the real-variable cut argument. The geometric
-- dilation, Lebesgue area and weighted Hall/flow bridge are analytic.
theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total : (0 : Rat) ≤ x ∨ x ≤ 0) with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have hnx : 0 ≤ -x := by grind
    have h := Rat.mul_nonneg hnx hnx
    grind

theorem rectangle_amgm (a b : Rat) :
    4*(1-a)*b ≤ (1+b-a)*(1+b-a) := by
  have h := sq_nonneg (1-a-b)
  grind

theorem increasing_floor_crossmul (s t : Rat)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    s*(1+t)*(1+t) ≤ t*(1+s)*(1+s) := by
  have hst' : 0 ≤ t-s := by grind
  have ht' : 0 ≤ t := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left ht hs
  have h2 : s*t ≤ 1 := by grind
  have h3 : 0 ≤ 1-s*t := by grind
  have h4 := Rat.mul_nonneg hst' h3
  grind

theorem sharp_cut (a b s : Rat) (ha : 0 ≤ a) (hb : b ≤ 1)
    (hs : 0 ≤ s) (hgap : a+s ≤ b) :
    4*s*(1-a)*b ≤ (b-a)*(1+s)*(1+s) := by
  have h1 := rectangle_amgm a b
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hs
  have h3 := increasing_floor_crossmul s (b-a) hs (by grind) (by grind)
  grind

theorem floor_at_most_one (s : Rat) : 4*s ≤ (1+s)*(1+s) := by
  have h := sq_nonneg (1-s)
  grind

theorem full_neighbor_cut (a s : Rat) (ha : a ≤ 1) :
    4*s*(1-a) ≤ (1-a)*(1+s)*(1+s) := by
  have h := floor_at_most_one s
  have h2 := Rat.mul_le_mul_of_nonneg_left h (show 0 ≤ 1-a by grind)
  grind

theorem equality_at_balanced_cut (a b s : Rat)
    (ha : 2*a = 1-s) (hb : 2*b = 1+s) :
    4*s*(1-a)*b = (b-a)*(1+s)*(1+s) := by
  have h1 : b-a=s := by grind
  have h2 : 1-a=b := by grind
  have h3 : 2*(1-a)=1+s := by grind
  have h4 : 4*(1-a)*b=(1+s)*(1+s) := by
    calc
      4*(1-a)*b = (2*(1-a))*(2*b) := by grind
      _ = (1+s)*(1+s) := by rw [h3,hb]
  calc
    4*s*(1-a)*b = s*(4*(1-a)*b) := by grind
    _ = s*((1+s)*(1+s)) := by rw [h4]
    _ = (b-a)*(1+s)*(1+s) := by rw [h1]; grind

#print axioms sq_nonneg
#print axioms rectangle_amgm
#print axioms increasing_floor_crossmul
#print axioms sharp_cut
#print axioms floor_at_most_one
#print axioms full_neighbor_cut
#print axioms equality_at_balanced_cut

end SharpThickening108
