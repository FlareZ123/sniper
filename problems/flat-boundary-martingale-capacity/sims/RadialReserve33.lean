import Lean
import Std

/-! Rational scalar core for the radial reserve theorem. The accompanying
manuscript supplies the analytic disintegration, atomless threshold,
Caratheodory decomposition, and stationary coding argument. -/
namespace RadialReserve33

theorem reserve_mass (t q : Rat) (hq : q = 1) :
    t + (1-t)*q = 1 := by grind

theorem reserve_barycenter (t y o qmean : Rat) (hq : qmean = o) :
    t*y + (1-t)*qmean = o+t*(y-o) := by grind

theorem reserve_weight_nonnegative (t q : Rat)
    (ht : 0 <= t) (ht1 : t <= 1) (hq : 0 <= q) :
    0 <= t /\ 0 <= (1-t)*q := by
  exact ⟨ht, Rat.mul_nonneg (by grind) hq⟩

theorem perturb_mass_and_moment (s m a lsum lmom : Rat)
    (hs : lsum = 0) (hm : lmom = 0) :
    s+a*lsum = s /\ m+a*lmom = m := by grind

theorem threshold_balance (aplus bminus btotal : Rat)
    (h : aplus + bminus = btotal) :
    aplus - (btotal-bminus) = 0 := by grind

theorem residual_normalization (n : Rat) (hn : n+1 ≠ 0) :
    n/(n+1) + 1/(n+1) = 1 := by grind

theorem chord_mass (a b s : Rat) (h : a+b ≠ 0) :
    (s+b)/(a+b) + (a-s)/(a+b) = 1 := by grind

theorem chord_barycenter (a b s : Rat) (h : a+b ≠ 0) :
    ((s+b)/(a+b))*a + ((a-s)/(a+b))*(-b) = s := by grind

theorem chord_density_numerator (a b A B n : Rat) :
    n*a*A + (n+1)*b*A + b*B =
      (n+1)*(a+b)*A + (b*B-a*A) := by grind

#print axioms reserve_mass
#print axioms reserve_barycenter
#print axioms reserve_weight_nonnegative
#print axioms perturb_mass_and_moment
#print axioms threshold_balance
#print axioms residual_normalization
#print axioms chord_mass
#print axioms chord_barycenter
#print axioms chord_density_numerator
end RadialReserve33
