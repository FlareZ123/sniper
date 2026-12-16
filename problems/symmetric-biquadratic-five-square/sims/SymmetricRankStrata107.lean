import Std
open Lean.Grind Std
namespace SymmetricRankStrata107
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Polynomial inequality obtained by clearing positive denominators in
-- 1 >= 2(1-k^2)/(1+s) + k^2/s^2, 0<s<1.
theorem subunit_impossible (s k : R)
    (hs : 0 < s) (ht : s < 1)
    (h : 2*s*s*(1-k*k)+(1+s)*k*k <= (1+s)*s*s) : False := by
  have hss : 0 < s*s := OrderedRing.mul_pos hs hs
  have hkk : 0 <= k*k := by
    rcases (Std.le_total (a := (0 : R)) (b := k)) with hk | hk
    · exact OrderedRing.mul_nonneg hk hk
    · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos hk hk
  have hfac : 0 < 1+2*s := by grind
  have hprod : 0 <= (1+2*s)*(k*k) := OrderedRing.mul_nonneg (by grind) hkk
  have hpos : 0 < s*s+(1+2*s)*(k*k) := by grind
  have hgap : 0 < 1-s := by grind
  have hf : 0 < (1-s)*(s*s+(1+2*s)*(k*k)) := OrderedRing.mul_pos hgap hpos
  have he : (1-s)*(s*s+(1+2*s)*(k*k)) = 2*s*s*(1-k*k)+(1+s)*k*k-(1+s)*s*s := by grind
  rw [he] at hf
  grind

-- A normalized rank-five realization implies the following scalar equation.
-- This polynomial form avoids division and works over any ordered field.
theorem subunit_impossible_from_gram (s k a b c : R)
    (hs : 0 < s) (ht : s < 1)
    (ha : a*a = 1-k*k) (hb : b*b = 1-k*k)
    (hc : 0 <= c)
    (hn : (a*a+b*b)*s*s+(1+s)*k*k+c = (1+s)*s*s) : False := by
  apply subunit_impossible s k hs ht
  rw [ha, hb] at hn
  have he : ((1-k*k)+(1-k*k))*s*s+(1+s)*k*k = 2*s*s*(1-k*k)+(1+s)*k*k := by grind
  rw [he] at hn
  grind

-- For positive A, the rank-four coincidence or intersection of the
-- two mixed-block planes forces ||W||^2=1 and the scalar cross cancellation.
theorem rankfour_forces_unit (s g : R) (hs : 0 < s)
    (hg : g*g = 1) (h : s*g = 1) : s = 1 := by
  have he : s*s = 1 := by grind
  have hpos : 0 < s+1 := by grind
  have hne : s+1 ≠ 0 := by grind
  have hz : (s-1)*(s+1) = 0 := by grind
  grind

#print axioms subunit_impossible
#print axioms subunit_impossible_from_gram
#print axioms rankfour_forces_unit
end SymmetricRankStrata107
