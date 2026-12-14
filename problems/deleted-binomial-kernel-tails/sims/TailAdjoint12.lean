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
              omega
          have hright : 0 ≤ ((s : Int) - 1 - (e : Int)) *
              adjointCoeff k s d e := by
            by_cases he : e ≤ d
            · exact Int.mul_nonneg (by omega) (ih e hk0 hs0)
            · rw [adjoint_support k s d e (by omega), Int.mul_zero]
              omega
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
attribute [local instance] Semiring.natCast Ring.intCast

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

/- Literal monomial expansion, retaining repeated terms as integer
   coefficients.  Thus no coefficient-positivity predicate is being
   assumed: coefficients are occurrence counts in this finite list. -/
structure Monomial where
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

def monomialAdd (a b : Monomial) : Monomial :=
  ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩

def expand : PositivePoly → List Monomial
  | num n => List.replicate n ⟨0, 0, 0⟩
  | X => [⟨1, 0, 0⟩]
  | Y => [⟨0, 1, 0⟩]
  | Z => [⟨0, 0, 1⟩]
  | add p q => expand p ++ expand q
  | mul p q => (expand p).flatMap fun a => (expand q).map (monomialAdd a)

def meval {R : Type u} [CommRing R] (x y z : R) (m : Monomial) : R :=
  x ^ m.x * y ^ m.y * z ^ m.z

def evalTerms {R : Type u} [CommRing R] (x y z : R) : List Monomial → R
  | [] => 0
  | m :: ms => meval x y z m + evalTerms x y z ms

theorem eval_append {R : Type u} [CommRing R] (x y z : R)
    (as bs : List Monomial) :
    evalTerms x y z (as ++ bs) = evalTerms x y z as + evalTerms x y z bs := by
  induction as with
  | nil => simp [evalTerms, Semiring.add_comm, Semiring.add_zero]
  | cons a as ih =>
      simp only [List.cons_append, evalTerms, ih]
      grind

theorem eval_replicate {R : Type u} [CommRing R] (x y z : R)
    (n : Nat) (m : Monomial) :
    evalTerms x y z (List.replicate n m) = (n : R) * meval x y z m := by
  induction n with
  | zero => simp [evalTerms, Semiring.natCast_zero, Semiring.zero_mul]
  | succ n ih =>
      simp only [List.replicate_succ, evalTerms, ih, Semiring.natCast_succ]
      grind

theorem meval_add {R : Type u} [CommRing R] (x y z : R)
    (a b : Monomial) :
    meval x y z (monomialAdd a b) = meval x y z a * meval x y z b := by
  simp only [meval, monomialAdd, Semiring.pow_add]
  grind

theorem eval_shift {R : Type u} [CommRing R] (x y z : R)
    (a : Monomial) (bs : List Monomial) :
    evalTerms x y z (bs.map (monomialAdd a)) =
      meval x y z a * evalTerms x y z bs := by
  induction bs with
  | nil => simp [evalTerms, Semiring.mul_zero]
  | cons b bs ih =>
      simp only [List.map_cons, evalTerms, meval_add, ih]
      grind

theorem eval_product {R : Type u} [CommRing R] (x y z : R)
    (as bs : List Monomial) :
    evalTerms x y z (as.flatMap fun a => bs.map (monomialAdd a)) =
      evalTerms x y z as * evalTerms x y z bs := by
  induction as with
  | nil => simp [evalTerms, Semiring.zero_mul]
  | cons a as ih =>
      simp only [List.flatMap_cons, eval_append, eval_shift, evalTerms, ih]
      grind

theorem expansion_exact {R : Type u} [CommRing R] (x y z : R)
    (p : PositivePoly) :
    evalTerms x y z (expand p) = peval x y z p := by
  induction p with
  | num n =>
      simp [expand, eval_replicate, meval, peval, Semiring.pow_zero,
        Semiring.mul_one]
  | X =>
      simp [expand, evalTerms, meval, peval, Semiring.pow_zero,
        Semiring.pow_one, Semiring.mul_one, Semiring.add_zero]
  | Y =>
      simp [expand, evalTerms, meval, peval, Semiring.pow_zero,
        Semiring.pow_one, Semiring.mul_one, Semiring.one_mul, Semiring.add_zero]
  | Z =>
      simp [expand, evalTerms, meval, peval, Semiring.pow_zero,
        Semiring.pow_one, Semiring.mul_one, Semiring.one_mul, Semiring.add_zero]
  | add p q hp hq => simp only [expand, eval_append, hp, hq, peval]
  | mul p q hp hq => simp only [expand, eval_product, hp, hq, peval]

theorem reflected_pair_expansion {R : Type u} [CommRing R]
    (x y z : R) (n e d : Nat) (even : Bool) :
    evalTerms x y z (expand (pairPoly even n e d)) =
      (x + y) ^ (n + e) * x ^ e * (y + z) ^ d +
      pairSign even * (x ^ (n + e) * (x + y) ^ e * z ^ d) := by
  rw [expansion_exact, reflected_pair_identity]

/- The simplex monomial integral, multiplied by its common factorial
   denominator, is precisely x! y! z!.  We formalize this finite
   numerator and prove strict positivity; its integral interpretation
   is an explicitly external elementary identity. -/
def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

theorem factorial_positive (n : Nat) : 0 < factorial n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

def monomialMoment (m : Monomial) : Nat :=
  factorial m.x * factorial m.y * factorial m.z

def factorialMass : List Monomial → Nat
  | [] => 0
  | m :: ms => monomialMoment m + factorialMass ms

theorem monomial_moment_positive (m : Monomial) :
    0 < monomialMoment m :=
  Nat.mul_pos (Nat.mul_pos (factorial_positive m.x) (factorial_positive m.y))
    (factorial_positive m.z)

theorem factorial_mass_positive (ms : List Monomial)
    (h : ∃ m, m ∈ ms) : 0 < factorialMass ms := by
  cases ms with
  | nil => simp at h
  | cons m ms =>
      have hm := monomial_moment_positive m
      simp only [factorialMass]
      omega

def HasTerm (p : PositivePoly) : Prop := ∃ m, m ∈ expand p

theorem num_has_term (n : Nat) (h : 0 < n) : HasTerm (num n) := by
  cases n with
  | zero => omega
  | succ n => exact ⟨⟨0, 0, 0⟩, by simp [expand]⟩

theorem x_has_term : HasTerm X := ⟨⟨1, 0, 0⟩, by simp [expand]⟩
theorem y_has_term : HasTerm Y := ⟨⟨0, 1, 0⟩, by simp [expand]⟩
theorem z_has_term : HasTerm Z := ⟨⟨0, 0, 1⟩, by simp [expand]⟩

theorem add_has_term_left {p q : PositivePoly} (h : HasTerm p) :
    HasTerm (add p q) := by
  obtain ⟨m, hm⟩ := h
  exact ⟨m, by simp only [expand, List.mem_append]; exact Or.inl hm⟩

theorem add_has_term_right {p q : PositivePoly} (h : HasTerm q) :
    HasTerm (add p q) := by
  obtain ⟨m, hm⟩ := h
  exact ⟨m, by simp only [expand, List.mem_append]; exact Or.inr hm⟩

theorem mul_has_term {p q : PositivePoly} (hp : HasTerm p) (hq : HasTerm q) :
    HasTerm (mul p q) := by
  obtain ⟨a, ha⟩ := hp
  obtain ⟨b, hb⟩ := hq
  refine ⟨monomialAdd a b, ?_⟩
  simp only [expand, List.mem_flatMap, List.mem_map]
  exact ⟨a, ha, b, hb, rfl⟩

theorem ppow_has_term (p : PositivePoly) (h : HasTerm p) (n : Nat) :
    HasTerm (ppow p n) := by
  induction n with
  | zero => exact num_has_term 1 (by decide)
  | succ n ih => exact mul_has_term ih h

theorem gap_has_term (a b : PositivePoly) (ha : HasTerm a) (hb : HasTerm b)
    (n : Nat) (hn : 0 < n) : HasTerm (gapPoly a b n) := by
  cases n with
  | zero => omega
  | succ n =>
      exact add_has_term_right (mul_has_term (ppow_has_term a ha n) hb)

theorem product_gap_has_term (n d : Nat) (h : 0 < n + d) :
    HasTerm (productGap n d) := by
  by_cases hn : 0 < n
  · exact add_has_term_left (mul_has_term
      (gap_has_term X Y x_has_term y_has_term n hn)
      (ppow_has_term (add Y Z) (add_has_term_left y_has_term) d))
  · have hd : 0 < d := by omega
    exact add_has_term_right (mul_has_term
      (ppow_has_term X x_has_term n)
      (gap_has_term Z Y z_has_term y_has_term d hd))

theorem reflected_pair_has_term (even : Bool) (n e d : Nat)
    (h : even = true ∨ 0 < n + d) : HasTerm (pairPoly even n e d) := by
  apply mul_has_term
  · exact mul_has_term (ppow_has_term X x_has_term e)
      (ppow_has_term (add X Y) (add_has_term_left x_has_term) e)
  · rcases h with he | hnd
    · subst even
      apply add_has_term_right
      exact mul_has_term (num_has_term 2 (by decide))
        (mul_has_term (ppow_has_term X x_has_term n)
          (ppow_has_term Z z_has_term d))
    · exact add_has_term_left (product_gap_has_term n d hnd)

theorem reflected_factorial_moment_positive (even : Bool) (n e d : Nat)
    (h : even = true ∨ 0 < n + d) :
    0 < factorialMass (expand (pairPoly even n e d)) :=
  factorial_mass_positive _ (reflected_pair_has_term even n e d h)

end TailAdjoint12

#print axioms TailAdjoint12.adjoint_support
#print axioms TailAdjoint12.adjoint_nonnegative
#print axioms TailAdjoint12.adjoint_constant
#print axioms TailAdjoint12.quadratic_coefficients
#print axioms TailAdjoint12.gap_identity
#print axioms TailAdjoint12.product_gap_identity
#print axioms TailAdjoint12.reflected_pair_identity
#print axioms TailAdjoint12.reflected_pair_nonnegative
#print axioms TailAdjoint12.expansion_exact
#print axioms TailAdjoint12.reflected_pair_expansion
#print axioms TailAdjoint12.reflected_factorial_moment_positive
