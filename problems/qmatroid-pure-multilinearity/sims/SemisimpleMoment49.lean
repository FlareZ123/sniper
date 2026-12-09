import Std
open Lean.Grind

namespace SemisimpleMoment49
set_option maxRecDepth 4096
set_option maxHeartbeats 0

-- The quadratic coefficient of the inverse-membership indicator.
def indicator {K : Type} [CommRing K] (a b : K) := (1+a)*(1+b)

theorem polarIndicator {K : Type} [CommRing K]
    (h2 : (2 : K) = 0) (a b c d : K) :
    indicator (a+c) (b+d) - indicator a b - indicator c d + indicator 0 0 = a*d+c*b := by
  unfold indicator
  grind

-- On two vectors in a common eigenspace, the polarized indicator vanishes.
theorem commonEigenPolar {K : Type} [CommRing K]
    (h2 : (2 : K) = 0) (a b lambda : K) :
    a*(lambda*b)+b*(lambda*a)=0 := by
  grind

-- Distinct eigenvalues give the mixed coefficient, and distinct missing
-- slope eigenvalues make this coefficient a unit.
theorem mixedCoefficient {K : Type} [CommRing K]
    (h2 : (2 : K) = 0) (a b alpha gamma : K) :
    a*(gamma*b)+b*(alpha*a)=(alpha+gamma)*(a*b) := by
  grind

theorem unitRadicalEntry {K : Type} [CommRing K]
    (delta inv x : K) (hunit : inv*delta=1) (h : delta*x=0) : x=0 := by
  calc
    x = (1:K)*x := by grind
    _ = (inv*delta)*x := by rw [hunit]
    _ = inv*(delta*x) := by rw [Semiring.mul_assoc]
    _ = 0 := by rw [h]; grind

-- The split 2-by-2 Cauchy determinant, after multiplying denominators.
-- In characteristic two this equals the product of the within-group
-- differences. This is the quartic trace-zero test.
theorem cauchyNumerator {K : Type} [CommRing K]
    (h2 : (2 : K) = 0) (a b c d : K) :
    (a+d)*(b+c)+(a+c)*(b+d)=(a+b)*(c+d) := by
  grind

-- The GF(4)-linear residual has a unique decomposition into K-linear and
-- fourth-power-semilinear parts. The exact finite coefficient test below
-- is independent of the abstract characteristic-two identities above.
def mul16Aux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, r => r
  | n+1, x, y, r =>
    let r' := if y % 2 = 1 then r ^^^ x else r
    let x' := if x*2 >= 16 then (x*2) ^^^ 19 else x*2
    mul16Aux n x' (y/2) r'

def mul16 (a b : Nat) : Nat := mul16Aux 4 a b 0

def pow16 (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul16 x (pow16 x n)

theorem subfieldSlopes :
    ((List.range 16).filter (fun x => x != 0 && x != 1 && (pow16 x 4 == x))) = [6,7] := by decide

theorem quarticRoot : pow16 2 4 = 3 ∧ pow16 2 16 = 2 := by decide

#print axioms polarIndicator
#print axioms commonEigenPolar
#print axioms mixedCoefficient
#print axioms unitRadicalEntry
#print axioms cauchyNumerator
#print axioms subfieldSlopes
#print axioms quarticRoot

end SemisimpleMoment49
