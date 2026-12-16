import Std

namespace RankFiveMonomial96

-- The only possible binary adjacency orbit choices on the signed two-support
-- root orbit satisfy 2*b+c+d=4*e. All nontrivial bits are thereby equal.
theorem rootOrbitBits :
  (List.range 16).all (fun mask =>
    let b := mask % 2
    let c := (mask / 2) % 2
    let d := (mask / 4) % 2
    let e := (mask / 8) % 2
    (2*b+c+d != 4*e) || (b == e && c == e && d == e)) = true := by decide

-- The 2+3 nonzero even-parity orbit has three possible pair intersections.
-- At t=3 the four residual masks from the exhaustive C++ enumeration
-- have (B-lambda3*I)*(9,3,1) not proportional to (1,3,9).
def candidateResiduals : List (Int × Int × Int) :=
  [(18,22,-30),(-162,-38,-50),(-18,-22,30),(162,38,50)]

theorem candidateExclusion : candidateResiduals.all (fun (x,y,z) =>
  y != 3*x || z != 9*x) = true := by decide

-- The quartic cyclotomic factor has no linear factor and its remainder
-- mod the only irreducible quadratic x^2+x+1 over F_2 is x+1.
def xorPoly (a b : Nat) : Nat := a ^^^ b

theorem quarticRemainder : xorPoly (xorPoly 31 (7*4)) 0 = 3 := by decide
theorem noLinearRoot : 31 % 2 = 1 ∧ (List.range 5).length % 2 = 1 := by decide

#print axioms rootOrbitBits
#print axioms candidateExclusion
#print axioms quarticRemainder
#print axioms noLinearRoot
end RankFiveMonomial96
