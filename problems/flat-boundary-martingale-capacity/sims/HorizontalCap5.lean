import Lean
import Std

namespace HorizontalCap5

-- The two-variable complete homogeneous recurrence preserves its Turan gap.
theorem turan_step (a b p q r : Rat)
    (hr : r = (a+b)*q-a*b*p) :
    r^2 - q*((a+b)*r-a*b*q) = a*b*(q^2-p*r) := by grind

-- Two consecutive normalized h-ratios imply the cross-multiplied term.
theorem cross_ratio (H C h k : Rat)
    (hH : 0 < H) (hC : 0 < C) (hh : h/H <= k/C) : C*h <= H*k := by
  have hHn : H ≠ 0 := by grind
  have hCn : C ≠ 0 := by grind
  have hp := Rat.mul_le_mul_of_nonneg_right hh (Rat.mul_nonneg (Rat.le_of_lt hH) (Rat.le_of_lt hC))
  calc
    C*h = (h/H)*(H*C) := by rw [← Rat.mul_assoc, Rat.div_mul_cancel hHn, Rat.mul_comm]
    _ <= (k/C)*(H*C) := hp
    _ = H*k := by rw [Rat.mul_comm H C, ← Rat.mul_assoc, Rat.div_mul_cancel hCn, Rat.mul_comm]

-- The extra barycentric term is positive in the interior tent case.
theorem tent_gap (H C U V v : Rat)
    (hH : 0 < H) (hV : 0 < V) (hv : v < 1)
    (hcross : C*V <= H*U) : C*V < H*(U+(1-v)*V) := by
  have p := Rat.mul_pos hH (Rat.mul_pos (show 0 < 1-v by grind) hV)
  grind

-- Convexity of the squared normalized width under mixing.
theorem mix_square (a x y : Rat) :
    a*x^2+(1-a)*y^2-(a*x+(1-a)*y)^2 = a*(1-a)*(x-y)^2 := by grind
theorem mix_nonnegative (a x y : Rat) (ha : 0 <= a) (hb : a <= 1)
    (hs : 0 <= (x-y)^2) :
    (a*x+(1-a)*y)^2 <= a*x^2+(1-a)*y^2 := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg ha (show 0 <= 1-a by grind)) hs
  have e := mix_square a x y
  grind

-- Normalize the two deficit-height branch moments and the concave width test.
theorem branch_clearance (I J K D R L : Rat)
    (hI : 0 < I) (hK : 0 < K)
    (hm : I*(R+L) = J)
    (hr : 2*I^2*R <= K*D) :
    2*I*J-K*D <= 2*I^2*L := by
  have he : 2*I*J = 2*I^2*R + 2*I^2*L := by rw [← hm]; grind
  grind

#print axioms turan_step
#print axioms cross_ratio
#print axioms tent_gap
#print axioms mix_square
#print axioms mix_nonnegative
#print axioms branch_clearance
end HorizontalCap5
