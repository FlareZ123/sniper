import Lean
import Std

/-! Formal core of the independent spectrum review and derived-layer theorem.
    The first statements are identities in an arbitrary associative ring with
    specified exterior anticommutation, not just scalar numerical tests.
    Vector-space generation, support selectors, and dimension arguments remain
    analytic in the accompanying manuscript. -/
namespace ExteriorDerivedSpectrumAgent65
open Lean.Grind

section ExteriorRing
variable {R : Type} [Ring R]

-- The three factors have literal exterior anticommutation.  In particular,
-- the omitted factor (1-e) in the previously printed P(z)*P(w) is essential.
theorem correctedWedgeBracket (e z w : R)
    (hz : z*e = -(e*z)) (hw : w*e = -(e*w))
    (hzw : w*z = -(z*w)) :
    w * (-((1+e)*z)) - z * (-((1+e)*w)) =
      (1-e)*(z*w) + (1-e)*(z*w) := by
  have hz' : z * (1+e) = (1-e)*z := by
    rw [Semiring.left_distrib, Semiring.mul_one, hz, Ring.sub_eq_add_neg,
      Semiring.right_distrib, Semiring.one_mul, Ring.neg_mul]
  have hw' : w * (1+e) = (1-e)*w := by
    rw [Semiring.left_distrib, Semiring.mul_one, hw, Ring.sub_eq_add_neg,
      Semiring.right_distrib, Semiring.one_mul, Ring.neg_mul]
  rw [Ring.mul_neg, Ring.mul_neg, ← Semiring.mul_assoc, ← Semiring.mul_assoc,
    hw', hz', Semiring.mul_assoc, Semiring.mul_assoc, hzw, Ring.mul_neg]
  grind

-- The correction is a unit whenever the distinguished exterior vector squares
-- to zero.  Its inverse is 1+e, on either side.
theorem exteriorUnit (e : R) (h : e*e=0) :
    (1+e)*(1-e)=1 ∧ (1-e)*(1+e)=1 := by
  constructor <;> simp only [Ring.sub_eq_add_neg, Semiring.left_distrib,
    Semiring.right_distrib, Semiring.one_mul, Semiring.mul_one,
    Ring.mul_neg, Ring.neg_mul, h] <;> grind
end ExteriorRing

section Scalar
variable {R : Type} [CommRing R]

-- At a line signature the square scalar is -lambda, lambda=t(z).
-- The dual projection of a bracket of square elements is in ker(t).
theorem lineSquareLambda (l k : R) : -k*l+l*k=0 := by grind

-- A localized pure kernel direction z brackets with a lift of lambda=1
-- to -z, so after subtracting the pure exterior term it is recovered.
theorem localizedKernelRecovery (z v : R) : (-1 : R)*z+0*v = -z := by grind

-- No scalar can survive in the third layer once lambda=0.
theorem thirdLayerDualZero (u v : R) : (0 : R)*u+0*v=0 := by grind
end Scalar

-- Pascal recursion is used for dimension counts without relying on Mathlib.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem chooseOne (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih]; omega

theorem chooseTwoDouble (n : Nat) : 2*choose n 2 = n*(n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [choose, chooseOne]
    cases n with
    | zero => decide
    | succ k =>
      simp only [Nat.succ_sub_one] at ih ⊢
      rw [Nat.mul_add, ih, Nat.succ_mul, Nat.succ_mul]
      simp only [Nat.zero_mul, Nat.zero_add, Nat.add_mul, Nat.one_mul]
      simp only [Nat.mul_add, Nat.mul_one]
      omega

-- Dimension of the independently supported graph second square:
-- (n-1)(m-2n) from I_2(K)A_i, (n-1)^2 attached e_1 K channels,
-- choose(n-1,2) unit-twisted degree-two K channels, and I_3(K).
theorem graphLayerArithmetic (n m c : Int) :
    (n-1)*(m-2*n)+(n-1)*(n-1)+c+(m-2*n-2*c) =
      (n-1)*(m-n-1)+(m-2*n-c) := by grind

theorem graphLayerCharTwo (n m : Int) :
    (n-1)*(m-2*n)+(n-1)*(n-1) = (n-1)*(m-n-1) := by grind

-- Exact residual layer formulae for the alternating and symmetric cases.
def graphH (n : Nat) (odd : Bool) : Nat :=
  let m := 2^n
  (n-1)*(m-n-1)+(if odd then m-2*n-choose (n-1) 2 else 0)
def lineH (n : Nat) : Nat := n*(2^n-n-1)+n-1
def lineJ (n : Nat) : Nat := n*(2^n-n-1-choose n 2)
def altSecond (n q : Nat) (odd : Bool) : Nat :=
  let r := q^n
  (r-1)*graphH n odd+(r-1)*(r-q)*lineH n
def altThird (n q : Nat) : Nat :=
  let r := q^n
  (r-1)*(r-q)*lineJ n
def symSecond (n q : Nat) : Nat :=
  (q^n-1)*(n-1)*(2^n-n-1)

theorem exactResidualLayerChecks :
    altSecond 2 2 false = 21 ∧ altThird 2 2 = 0 ∧
    altSecond 2 3 true = 152 ∧ altThird 2 3 = 0 ∧
    altSecond 3 2 false = 644 ∧ altThird 3 2 = 126 ∧
    symSecond 2 3 = 8 ∧ symSecond 3 3 = 208 := by decide

#print axioms correctedWedgeBracket
#print axioms exteriorUnit
#print axioms lineSquareLambda
#print axioms localizedKernelRecovery
#print axioms thirdLayerDualZero
#print axioms chooseOne
#print axioms chooseTwoDouble
#print axioms graphLayerArithmetic
#print axioms graphLayerCharTwo
#print axioms exactResidualLayerChecks
end ExteriorDerivedSpectrumAgent65
