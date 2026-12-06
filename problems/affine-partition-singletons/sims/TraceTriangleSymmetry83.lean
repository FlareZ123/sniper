import Std
namespace TraceTriangleSymmetry83

-- Scalar degree budget: q = p*m, p >= 3, m >= 3.
-- Both moments have degree at most q-1-m.
theorem degreeBudget (q m : Nat) (hm : 3 ≤ m) (hq : 3*m ≤ q) :
    2*m ≤ q-1 ∧
    q-1-2*m+m = q-1-m ∧
    q-1-m < q-2 ∧
    q-(q-1-m) = m+1 := by omega

-- Cleared-denominator identity in the ordinary (non-special) direction.
theorem coefficientIdentity (a b c d : Int) :
    a*b*(c+d)*(c+d) - b*(a+b)*c*c - a*(a+b)*d*d =
      -(b*c-a*d)*(b*c-a*d) := by grind

-- Literal GF(9) certificate; encoding real + 3*imaginary, i^2 = -1.
def add9 (a b : Nat) : Nat :=
  (a%3+b%3)%3 + 3*((a/3+b/3)%3)
def mul9 (a b : Nat) : Nat :=
  ((a%3)*(b%3)+2*(a/3)*(b/3))%3 +
  3*(((a%3)*(b/3)+(a/3)*(b%3))%3)
def pow9 (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul9 a (pow9 a n)
def tr9 (a : Nat) : Nat := (2*(a%3))%3
def sum9 (xs : List Nat) : Nat := xs.foldl add9 0
def R : List Nat := List.range 9
def P : List Nat := List.range 3
def carry (r s : Nat) : Nat := if r%3+s%3 ≥ 3 then 1 else 0
def cosetMoment (a b c d u : Nat) (weighted : Bool) : Nat :=
  ((P.map fun alpha =>
    (if weighted then alpha else 1) *
      carry (a*alpha+c*u) (b*alpha+d*u)).sum)%3
def invertible (a b c d : Nat) : Bool :=
  (a*d+2*b*c)%3 != 0
def special (a b : Nat) : Bool :=
  a%3 == 0 || b%3 == 0 || (a+b)%3 == 0
def checkBase (a b c d : Nat) : Bool :=
  if !invertible a b c d then true else
    let weighted := !special a b
    let j := if weighted then 2 else 5
    sum9 (R.map fun z => mul9 (cosetMoment a b c d (tr9 z) weighted) (pow9 z j)) != 0

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Every basis of GF(3)^2 gives a nonzero exceptional-slice moment.
theorem allBases :
    P.all (fun a => P.all (fun b => P.all (fun c => P.all (fun d => checkBase a b c d)))) = true := by decide

-- Constant horizontal-orbit weight and arbitrary affine trace labels
-- have zero moments for the selected exponents.
theorem horizontalCount :
    sum9 (R.map fun z => pow9 z 5) = 0 := by decide
theorem horizontalLabel :
    R.all (fun a => R.all (fun b =>
      sum9 (R.map fun z => mul9 (tr9 (add9 (mul9 a z) b)) (pow9 z 2)) == 0)) = true := by decide

-- Tr(a) here is the literal field trace a+a^3.
theorem traceCorrect :
    R.all (fun a => tr9 a == add9 a (pow9 a 3)) = true := by decide

#print axioms degreeBudget
#print axioms coefficientIdentity
#print axioms allBases
#print axioms horizontalCount
#print axioms horizontalLabel
#print axioms traceCorrect
end TraceTriangleSymmetry83
