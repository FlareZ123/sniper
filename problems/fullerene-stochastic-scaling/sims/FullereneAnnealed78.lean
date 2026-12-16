import Std
set_option warningAsError true

/-! Finite algebra used in the annealed-return proof. No analytic claims. -/
namespace FullereneAnnealed78

theorem coveringRatio : (7 * 2 : Nat)^2 = 196 := by decide

theorem midpointLower (m : Nat) (hm : 2 ≤ m) :
    1 ≤ m / 2 ∧ 1 ≤ m - m / 2 ∧ m / 2 + (m - m / 2) = m := by omega

theorem killedProduct (a b c d : Int) :
    a*b - c*d = (a-c)*b + c*(b-d) := by
  simp [Int.sub_mul, Int.mul_sub]
  omega

theorem momentRange (a b : Int) :
    a < 9*b - a ↔ 2*a < 9*b := by omega

-- The Holder exponent r=2 already handles rational p=a/b<9/2.
-- In fact r=2 already gives the same open moment range; optimizing r
-- toward 9/p improves only the exponent in the rare-cylinder bound.
theorem symmetricHolderRange (a b : Int)
    (hp : 2*a < 9*b) : 0 < 9*b - 2*a ∧ 2*a < 9*b := by omega

theorem positiveCorrection : (12 : Int)*3*5 = 9*20 := by decide

theorem negativeCorrection : (12 : Int)*(-4)*15 = (-16)*45 := by decide

end FullereneAnnealed78
#print axioms FullereneAnnealed78.coveringRatio
#print axioms FullereneAnnealed78.midpointLower
#print axioms FullereneAnnealed78.killedProduct
#print axioms FullereneAnnealed78.momentRange
#print axioms FullereneAnnealed78.symmetricHolderRange
#print axioms FullereneAnnealed78.positiveCorrection
#print axioms FullereneAnnealed78.negativeCorrection
