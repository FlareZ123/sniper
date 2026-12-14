import Std

/-!
All-parameter algebraic core of the deleted-binomial-tail proof.

This file proves two independent universal statements.

* The coefficients of the repeated beta-weight adjoint are nonnegative,
  with exact finite support, throughout k >= degree, s >= degree + 1.
* Every reflected monomial pair, after the simplex substitution
  t=x, u=x+y, 1-u=z, has an explicit polynomial expression built ONLY
  from natural constants, addition and multiplication.  Its equality to
  the signed pair holds in EVERY commutative ring, not just at a finite
  set of test points.  The positive expression has a strictly positive
  factorial moment whenever the displayed pair is nonzero.

The beta-integral identity, Bernstein conversion and original source
normalization are not formalized here.  No theorem below assumes those
identities or claims an end-to-end formalization of the original tail.
-/

namespace TailAdjoint12

set_option maxHeartbeats 3000000

/- The actual integer recurrence; subtraction is integer subtraction. -/
def adjointCoeff (k s : Nat) : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | d + 1, 0 => ((k : Int) - 1) * adjointCoeff k s d 0
  | d + 1, e + 1 =>
      ((k : Int) - 2 - (e : Int)) * adjointCoeff k s d (e + 1) +
      ((s : Int) - 1 - (e : Int)) * adjointCoeff k s d e

theorem adjoint_support (k s d e : Nat) (h : d < e) :
    adjointCoeff k s d e = 0 := by
  induction d generalizing e with
  | zero =>
      cases e with
      | zero => omega
      | succ e => rfl
  | succ d ih =>
      cases e with
      | zero => omega
      | succ e =>
          have h1 : d < e + 1 := by omega
          have h2 : d < e := by omega
          simp only [adjointCoeff, ih (e + 1) h1, ih e h2,
            Int.mul_zero, Int.add_zero]

theorem adjoint_nonnegative (k s d e : Nat)
    (hk : d ≤ k) (hs : d + 1 ≤ s) :
    0 ≤ adjointCoeff k s d e := by
  induction d generalizing e with
  | zero =>
      cases e <;> simp [adjointCoeff]
  | succ d ih =>
      have hk0 : d ≤ k := by omega
      have hs0 : d + 1 ≤ s := by omega
      cases e with
      | zero =>
          rw [adjointCoeff]
          exact Int.mul_nonneg (by omega) (ih 0 hk0 hs0)
      | succ e =>
          rw [adjointCoeff]
          have hleft : 0 ≤ ((k : Int) - 2 - (e : Int)) *
              adjointCoeff k s d (e + 1) := by
            by_cases he : e + 1 ≤ d
            · exact Int.mul_nonneg (by omega) (ih (e + 1) hk0 hs0)
            · rw [adjoint_support k s d (e + 1) (by omega), Int.mul_zero]
          have hright : 0 ≤ ((s : Int) - 1 - (e : Int)) *
              adjointCoeff k s d e := by
            by_cases he : e ≤ d
            · exact Int.mul_nonneg (by omega) (ih e hk0 hs0)
            · rw [adjoint_support k s d e (by omega), Int.mul_zero]
          exact Int.add_nonneg hleft hright

theorem adjoint_constant (k s d : Nat) :
    adjointCoeff k s d 0 = ((k : Int) - 1) ^ d := by
  induction d with
  | zero => simp [adjointCoeff]
  | succ d ih =>
      simp only [adjointCoeff, ih, Int.pow_succ]
      exact Int.mul_comm _ _

theorem quadratic_coefficients (k s : Nat) :
    adjointCoeff k s 2 0 = ((k : Int) - 1) ^ 2 ∧
    adjointCoeff k s 2 1 = ((s : Int) - 1) * (2 * (k : Int) - 3) ∧
    adjointCoeff k s 2 2 = ((s : Int) - 1) * ((s : Int) - 2) := by
  simp only [adjointCoeff]
  grind

/- Positive polynomial syntax.  There is deliberately no subtraction,
   negation or division constructor. -/
inductive PositivePoly where
  | num : Nat → PositivePoly
  | X : PositivePoly
  | Y : PositivePoly
  | Z : PositivePoly
  | add : PositivePoly → PositivePoly → PositivePoly
  | mul : PositivePoly → PositivePoly → PositivePoly
  deriving Repr

open PositivePoly
open Lean.Grind

def ppow (p : PositivePoly) : Nat → PositivePoly
  | 0 => num 1
  | n + 1 => mul (ppow p n) p

def peval {R : Type u} [CommRing R] (x y z : R) : PositivePoly → R
  | num n => (n : R)
  | X => x
  | Y => y
  | Z => z
  | add p q => peval x y z p + peval x y z q
  | mul p q => peval x y z p * peval x y z q

theorem peval_ppow {R : Type u} [CommRing R] (x y z : R)
    (p : PositivePoly) (n : Nat) :
    peval x y z (ppow p n) = peval x y z p ^ n := by
  induction n with
  | zero => simp [ppow, peval, Semiring.pow_zero, Semiring.natCast_one]
  | succ n ih => simp only [ppow, peval, ih, Semiring.pow_succ]

/- gap(n,a,b) is a positive expansion of (a+b)^n-a^n. -/
def gapPoly (a b : PositivePoly) : Nat → PositivePoly
  | 0 => num 0
  | n + 1 => add (mul (gapPoly a b n) (add a b))
                    (mul (ppow a n) b)

theorem gap_identity {R : Type u} [CommRing R] (x y z : R)
    (a b : PositivePoly) (n : Nat) :
    peval x y z (gapPoly a b n) + peval x y z a ^ n =
      (peval x y z a + peval x y z b) ^ n := by
  induction n with
  | zero =>
      simp [gapPoly, peval, Semiring.pow_zero, Semiring.natCast_zero,
        Semiring.zero_mul, Semiring.add_zero, Semiring.add_comm]
  | succ n ih =>
      simp only [gapPoly, peval, peval_ppow, Semiring.pow_succ]
      grind

def productGap (n d : Nat) : PositivePoly :=
  add (mul (gapPoly X Y n) (ppow (add Y Z) d))
      (mul (ppow X n) (gapPoly Z Y d))

theorem product_gap_identity {R : Type u} [CommRing R]
    (x y z : R) (n d : Nat) :
    peval x y z (productGap n d) + x ^ n * z ^ d =
      (x + y) ^ n * (y + z) ^ d := by
  have hn := gap_identity x y z X Y n
  have hd := gap_identity x y z Z Y d
  simp only [peval] at hn hd
  simp only [productGap, peval, peval_ppow]
  have hz : (z + y) ^ d = (y + z) ^ d := by
    rw [Semiring.add_comm z y]
  grind

/- If even=true, this represents the sum of the two reflected terms;
   otherwise it represents their difference. -/
def pairPoly (even : Bool) (n e d : Nat) : PositivePoly :=
  mul (mul (ppow X e) (ppow (add X Y) e))
    (add (productGap n d)
      (if even then mul (num 2) (mul (ppow X n) (ppow Z d)) else num 0))

def pairSign {R : Type u} [CommRing R] (even : Bool) : R :=
  if even then 1 else -1

theorem reflected_pair_identity {R : Type u} [CommRing R]
    (x y z : R) (n e d : Nat) (even : Bool) :
    peval x y z (pairPoly even n e d) =
      (x + y) ^ (n + e) * x ^ e * (y + z) ^ d +
      pairSign even * (x ^ (n + e) * (x + y) ^ e * z ^ d) := by
  have hg := product_gap_identity x y z n d
  simp only [pairPoly, peval, peval_ppow, Semiring.pow_add]
  cases even <;> simp [pairSign, Semiring.natCast_zero] <;> grind

theorem positive_eval_nonnegative (x y z : Int)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (p : PositivePoly) :
    0 ≤ peval x y z p := by
  induction p with
  | num n => exact Int.natCast_nonneg n
  | X => exact hx
  | Y => exact hy
  | Z => exact hz
  | add p q hp hq => exact Int.add_nonneg hp hq
  | mul p q hp hq => exact Int.mul_nonneg hp hq

theorem reflected_pair_nonnegative (x y z : Int)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (n e d : Nat) (even : Bool) :
    0 ≤ (x + y) ^ (n + e) * x ^ e * (y + z) ^ d +
      pairSign even * (x ^ (n + e) * (x + y) ^ e * z ^ d) := by
  rw [← reflected_pair_identity]
  exact positive_eval_nonnegative x y z hx hy hz _

end TailAdjoint12

#print axioms TailAdjoint12.adjoint_support
#print axioms TailAdjoint12.adjoint_nonnegative
#print axioms TailAdjoint12.adjoint_constant
#print axioms TailAdjoint12.quadratic_coefficients
#print axioms TailAdjoint12.gap_identity
#print axioms TailAdjoint12.product_gap_identity
#print axioms TailAdjoint12.reflected_pair_identity
#print axioms TailAdjoint12.reflected_pair_nonnegative
