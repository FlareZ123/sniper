import Std

/-! Exact algebraic identities for the star-forest prime denominator theorem.
    This checks the support-margin arithmetic, not the analytic prime distribution. -/
namespace ErdosStarPrimeAgent36

theorem missing_numerator (n k d x : Rat) (hd : d = n - k - 1)
    (hx : d * x = 1) : 1 + (k + 1) * x = n * x := by
  grind

theorem center_margin (n k x s : Rat) :
    n * (1 + k * x) + s - k * (n * x) = n + s := by
  grind

theorem leaf_margin (n x s : Rat) :
    n * (1 + x) + s - n * x = n + s := by
  grind

theorem scale_denominator (n s P q : Rat) (hq : q = n * P + s * P) :
    q = (n + s) * P := by
  grind

theorem residual_unique (u v : Rat) (z : Int) (hu0 : 0 ≤ u) (hu1 : u < 1)
    (hv0 : 0 ≤ v) (hv1 : v < 1) (hz : u - v = (z : Rat)) : u = v := by
  have hzu : (z : Rat) < 1 := by grind
  have hzl : -1 < (z : Rat) := by grind
  have hzuI : z < 1 := Rat.intCast_lt_intCast.mp (by simpa using hzu)
  have hzlI : -1 < z := Rat.intCast_lt_intCast.mp (by simpa using hzl)
  have hz0 : z = 0 := by omega
  subst z
  simp at hz
  grind

#print axioms missing_numerator
#print axioms center_margin
#print axioms leaf_margin
#print axioms scale_denominator
#print axioms residual_unique
end ErdosStarPrimeAgent36
