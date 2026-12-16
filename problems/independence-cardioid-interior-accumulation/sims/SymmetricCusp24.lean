import Std
set_option warningAsError true
open Lean.Grind
namespace SymmetricCusp24
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- Half-angle comparison in the distinct-factor argument.
-- k=(1-t)/(1+t), with t=tan(delta/4).
theorem half_angle_margin (k t : F) (ht : 0 ≤ t) (hk : k*(1+t)=1-t) :
    0 ≤ (1+t)*(k*(1+t/3)+3*t-1) := by
  have he : (1+t)*(k*(1+t/3)+3*t-1) = 4*t/3+8*t*t/3 := by
    calc
      _ = (k*(1+t))*(1+t/3)+(1+t)*(3*t-1) := by grind
      _ = 4*t/3+8*t*t/3 := by rw [hk]; grind
  have h1 : 0 ≤ t*t := OrderedRing.mul_nonneg ht ht
  rw [he]
  grind

-- The concave cubic f(c)=4c(1-c^2) dominates its endpoint chord.
theorem cubic_margin (c : F) (hl : 1/3 ≤ c) (hu : c ≤ 4/5) :
    1 < 4*c*(1-c*c) := by
  have h1 : 0 ≤ c-1/3 := by grind
  have h2 : 0 ≤ 4/5-c := by grind
  have h3 : 0 ≤ c+1/3+4/5 := by grind
  have hp := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg h1 h2) h3
  -- A deliberately weaker lower bound of 144/125 suffices.
  have he : 4*c*(1-c*c) = 4*(c-1/3)*(4/5-c)*(c+1/3+4/5) +
      (32/27) - (c-1/3)*(16/225) := by grind
  have hd : c-1/3 ≤ 7/15 := by grind
  have hd' := OrderedRing.mul_le_mul_of_nonneg_right hd (show (0:F) ≤ 16/225 by grind)
  grind

-- Cross-multiplied normalization for the diagonal trap.
theorem trap_normalization (m n L r h B S : F)
    (hb : B*h*r=m) (hs : S*h*r=n) :
    (4*m+n*L)^3 = (4*B+S*L)^3 * (h*r)^3 := by
  have h1 : 4*m+n*L = (4*B+S*L)*(h*r) := by grind
  rw [h1]
  grind

#print axioms half_angle_margin
#print axioms cubic_margin
#print axioms trap_normalization
end SymmetricCusp24
