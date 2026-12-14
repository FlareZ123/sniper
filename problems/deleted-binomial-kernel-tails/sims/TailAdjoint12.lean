import Std

/-!
All-parameter algebraic core of the deleted-binomial-tail proof.

This file proves two independent universal statements.

* The coefficients of the repeated beta-weight adjoint have exact finite
  support and, for k >= 1 and s >= degree + 1, are all nonnegative if
  and only if degree + 1 <= 2*k.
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
        Semiring.zero_mul, Semiring.add_zero, AddCommMonoid.zero_add]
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
  cases even <;> simp [pairSign, peval, peval_ppow, Semiring.natCast_zero] <;> grind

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
  | nil => simp [evalTerms, AddCommMonoid.zero_add]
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


def totalDegree (m : Monomial) : Nat := m.x + m.y + m.z

def Homogeneous (p : PositivePoly) (n : Nat) : Prop :=
  ∀ m, m ∈ expand p → totalDegree m = n

theorem homogeneous_num (c : Nat) : Homogeneous (num c) 0 := by
  intro m hm
  have he : m = ⟨0, 0, 0⟩ := List.eq_of_mem_replicate hm
  subst m
  rfl

theorem zero_homogeneous (n : Nat) : Homogeneous (num 0) n := by
  intro m hm
  simp [expand] at hm

theorem x_homogeneous : Homogeneous X 1 := by
  intro m hm
  have he : m = ⟨1, 0, 0⟩ := by simpa [expand] using hm
  subst m
  rfl

theorem y_homogeneous : Homogeneous Y 1 := by
  intro m hm
  have he : m = ⟨0, 1, 0⟩ := by simpa [expand] using hm
  subst m
  rfl

theorem z_homogeneous : Homogeneous Z 1 := by
  intro m hm
  have he : m = ⟨0, 0, 1⟩ := by simpa [expand] using hm
  subst m
  rfl

theorem homogeneous_add {p q : PositivePoly} {n : Nat}
    (hp : Homogeneous p n) (hq : Homogeneous q n) :
    Homogeneous (add p q) n := by
  intro m hm
  rcases List.mem_append.mp hm with hm | hm
  · exact hp m hm
  · exact hq m hm

theorem homogeneous_mul {p q : PositivePoly} {n r : Nat}
    (hp : Homogeneous p n) (hq : Homogeneous q r) :
    Homogeneous (mul p q) (n + r) := by
  intro m hm
  have hm' : ∃ a, a ∈ expand p ∧ ∃ b, b ∈ expand q ∧ monomialAdd a b = m := by
    simpa only [expand, List.mem_flatMap, List.mem_map] using hm
  obtain ⟨a, ha, b, hb, he⟩ := hm'
  subst m
  have hpa := hp a ha
  have hqb := hq b hb
  simp only [totalDegree, monomialAdd] at hpa hqb ⊢
  omega

theorem ppow_homogeneous (p : PositivePoly) (r : Nat)
    (hp : Homogeneous p r) (n : Nat) : Homogeneous (ppow p n) (n * r) := by
  induction n with
  | zero => simpa [ppow] using homogeneous_num 1
  | succ n ih =>
      simpa only [ppow, Nat.succ_mul] using homogeneous_mul ih hp

theorem gap_homogeneous (a b : PositivePoly)
    (ha : Homogeneous a 1) (hb : Homogeneous b 1) (n : Nat) :
    Homogeneous (gapPoly a b n) n := by
  induction n with
  | zero => exact zero_homogeneous 0
  | succ n ih =>
      apply homogeneous_add
      · exact homogeneous_mul ih (homogeneous_add ha hb)
      · simpa only [Nat.mul_one] using homogeneous_mul (ppow_homogeneous a 1 ha n) hb

theorem product_gap_homogeneous (n d : Nat) :
    Homogeneous (productGap n d) (n + d) := by
  apply homogeneous_add
  · simpa only [Nat.mul_one] using homogeneous_mul
      (gap_homogeneous X Y x_homogeneous y_homogeneous n)
      (ppow_homogeneous (add Y Z) 1 (homogeneous_add y_homogeneous z_homogeneous) d)
  · simpa only [Nat.mul_one] using homogeneous_mul
      (ppow_homogeneous X 1 x_homogeneous n)
      (gap_homogeneous Z Y z_homogeneous y_homogeneous d)

theorem reflected_pair_homogeneous (even : Bool) (n e d : Nat) :
    Homogeneous (pairPoly even n e d) (n + 2 * e + d) := by
  have houter : Homogeneous (mul (ppow X e) (ppow (add X Y) e)) (e + e) := by
    simpa only [Nat.mul_one] using homogeneous_mul
      (ppow_homogeneous X 1 x_homogeneous e)
      (ppow_homogeneous (add X Y) 1 (homogeneous_add x_homogeneous y_homogeneous) e)
  have hinner : Homogeneous
      (add (productGap n d)
        (if even then mul (num 2) (mul (ppow X n) (ppow Z d)) else num 0))
      (n + d) := by
    apply homogeneous_add (product_gap_homogeneous n d)
    cases even with
    | false => exact zero_homogeneous _
    | true =>
        simpa [Nat.mul_one, Nat.zero_add] using homogeneous_mul
          (homogeneous_num 2)
          (homogeneous_mul (ppow_homogeneous X 1 x_homogeneous n)
            (ppow_homogeneous Z 1 z_homogeneous d))
  have h := homogeneous_mul houter hinner
  have he : (e + e) + (n + d) = n + 2 * e + d := by omega
  simpa only [pairPoly, he] using h

def psum (f : Nat → PositivePoly) : Nat → PositivePoly
  | 0 => num 0
  | n + 1 => add (psum f n) (f n)

def rsum {R : Type u} [CommRing R] (f : Nat → R) : Nat → R
  | 0 => 0
  | n + 1 => rsum f n + f n

theorem peval_psum {R : Type u} [CommRing R] (x y z : R)
    (f : Nat → PositivePoly) (m : Nat) :
    peval x y z (psum f m) = rsum (fun e => peval x y z (f e)) m := by
  induction m with
  | zero => simp [psum, peval, rsum, Semiring.natCast_zero]
  | succ m ih => simp only [psum, peval, rsum, ih]

theorem rsum_congr {R : Type u} [CommRing R] (f g : Nat → R) (m : Nat)
    (h : ∀ i, i < m → f i = g i) : rsum f m = rsum g m := by
  induction m with
  | zero => rfl
  | succ m ih =>
      rw [rsum, rsum, ih (by intro i hi; exact h i (by omega)), h m (by omega)]

theorem psum_homogeneous (f : Nat → PositivePoly) (m n : Nat)
    (h : ∀ i, i < m → Homogeneous (f i) n) : Homogeneous (psum f m) n := by
  induction m with
  | zero => exact zero_homogeneous n
  | succ m ih =>
      exact homogeneous_add (ih (by intro i hi; exact h i (by omega)))
        (h m (by omega))

theorem psum_has_term (f : Nat → PositivePoly) (m i : Nat)
    (hi : i < m) (h : HasTerm (f i)) : HasTerm (psum f m) := by
  induction m with
  | zero => omega
  | succ m ih =>
      by_cases he : i = m
      · subst i
        exact add_has_term_right h
      · exact add_has_term_left (ih (by omega))

/- This finite positive polynomial is the entire repeated-adjoint
   reflected integrand, including the factor (u-t)^ell = y^ell. -/
def adjointPair (k s degree h ell : Nat) (even : Bool) : PositivePoly :=
  psum (fun e =>
    mul (num ((adjointCoeff k s degree e).toNat))
      (mul (ppow Y ell) (pairPoly even (h - e) e (s - 1 - e)))) (degree + 1)

theorem adjoint_pair_homogeneous (k s degree h ell : Nat) (even : Bool)
    (hs : degree + 1 ≤ s) (hh : degree ≤ h) :
    Homogeneous (adjointPair k s degree h ell even) (ell + h + s - 1) := by
  apply psum_homogeneous
  intro e he
  have h1 := homogeneous_num ((adjointCoeff k s degree e).toNat)
  have h2 := ppow_homogeneous Y 1 y_homogeneous ell
  have h3 := reflected_pair_homogeneous even (h - e) e (s - 1 - e)
  have ht := homogeneous_mul h1 (homogeneous_mul h2 h3)
  have hd : 0 + (ell * 1 + (h - e + 2 * e + (s - 1 - e))) =
      ell + h + s - 1 := by omega
  simpa only [hd] using ht

theorem adjoint_pair_expansion_of_nonnegative {R : Type u} [CommRing R]
    (x y z : R) (k s degree h ell : Nat) (even : Bool)
    (hnon : ∀ e, 0 ≤ adjointCoeff k s degree e) (hh : degree ≤ h) :
    evalTerms x y z (expand (adjointPair k s degree h ell even)) =
      rsum (fun e => (adjointCoeff k s degree e : R) * y ^ ell *
        ((x + y) ^ h * x ^ e * (y + z) ^ (s - 1 - e) +
          pairSign even * (x ^ h * (x + y) ^ e * z ^ (s - 1 - e)))) (degree + 1) := by
  rw [expansion_exact, adjointPair, peval_psum]
  apply rsum_congr
  intro e he
  have hc : ((adjointCoeff k s degree e).toNat : R) =
      (adjointCoeff k s degree e : R) := by
    rw [← Ring.intCast_natCast,
      Int.toNat_of_nonneg (hnon e)]
  have hex : h - e + e = h := Nat.sub_add_cancel (by omega)
  simp only [peval, peval_ppow, reflected_pair_identity, hc, hex]
  grind

theorem adjoint_pair_expansion {R : Type u} [CommRing R]
    (x y z : R) (k s degree h ell : Nat) (even : Bool)
    (hk : degree ≤ k) (hs : degree + 1 ≤ s) (hh : degree ≤ h) :
    evalTerms x y z (expand (adjointPair k s degree h ell even)) =
      rsum (fun e => (adjointCoeff k s degree e : R) * y ^ ell *
        ((x + y) ^ h * x ^ e * (y + z) ^ (s - 1 - e) +
          pairSign even * (x ^ h * (x + y) ^ e * z ^ (s - 1 - e)))) (degree + 1) :=
  adjoint_pair_expansion_of_nonnegative x y z k s degree h ell even
    (fun e => adjoint_nonnegative k s degree e hk hs) hh

theorem adjoint_pair_factorial_mass_positive (k s degree h ell : Nat) (even : Bool)
    (hk : 2 ≤ k) (hs : 2 ≤ s) :
    0 < factorialMass (expand (adjointPair k s degree h ell even)) := by
  apply factorial_mass_positive
  apply psum_has_term (i := 0)
  · omega
  · apply mul_has_term
    · apply num_has_term
      have hc : 0 < adjointCoeff k s degree 0 := by
        rw [adjoint_constant]
        exact Int.pow_pos (by omega)
      omega
    · apply mul_has_term
      · exact ppow_has_term Y y_has_term ell
      · apply reflected_pair_has_term
        right
        omega

/- A single certificate statement: the literal finite list is homogeneous,
   has positive exact factorial numerator, and is equal to the full signed
   reflected adjoint expression in every commutative ring. -/
theorem positive_adjoint_certificate {R : Type u} [CommRing R]
    (x y z : R) (k s degree h ell : Nat) (even : Bool)
    (hk : degree ≤ k) (hk2 : 2 ≤ k)
    (hs : degree + 1 ≤ s) (hs2 : 2 ≤ s) (hh : degree ≤ h) :
    (∀ m, m ∈ expand (adjointPair k s degree h ell even) →
      totalDegree m = ell + h + s - 1) ∧
    0 < factorialMass (expand (adjointPair k s degree h ell even)) ∧
    evalTerms x y z (expand (adjointPair k s degree h ell even)) =
      rsum (fun e => (adjointCoeff k s degree e : R) * y ^ ell *
        ((x + y) ^ h * x ^ e * (y + z) ^ (s - 1 - e) +
          pairSign even * (x ^ h * (x + y) ^ e * z ^ (s - 1 - e)))) (degree + 1) := by
  exact ⟨adjoint_pair_homogeneous k s degree h ell even hs hh,
    adjoint_pair_factorial_mass_positive k s degree h ell even hk2 hs2,
    adjoint_pair_expansion x y z k s degree h ell even hk hs hh⟩




/- Even/odd translation of a polynomial with nonnegative coefficients.
   Both outputs again have nonnegative coefficients, by construction. -/
def translationParity : PositivePoly → PositivePoly × PositivePoly
  | num n => (num n, num 0)
  | X => (X, num 1)
  | Y => (Y, num 0)
  | Z => (Z, num 0)
  | add p q =>
      let a := translationParity p
      let b := translationParity q
      (add a.1 b.1, add a.2 b.2)
  | mul p q =>
      let a := translationParity p
      let b := translationParity q
      (add (mul a.1 b.1) (mul a.2 b.2),
       add (mul a.1 b.2) (mul a.2 b.1))

theorem translation_parity_exact {R : Type u} [CommRing R]
    (x y z : R) (p : PositivePoly) :
    peval (x + 1) y z p =
      peval x y z (translationParity p).1 + peval x y z (translationParity p).2 ∧
    peval (x - 1) y z p =
      peval x y z (translationParity p).1 - peval x y z (translationParity p).2 := by
  induction p with
  | num n =>
      simp [translationParity, peval, Semiring.natCast_zero] <;> grind
  | X => simp [translationParity, peval, Semiring.natCast_one]
  | Y =>
      simp [translationParity, peval, Semiring.natCast_zero] <;> grind
  | Z =>
      simp [translationParity, peval, Semiring.natCast_zero] <;> grind
  | add p q hp hq =>
      obtain ⟨hp1, hp2⟩ := hp
      obtain ⟨hq1, hq2⟩ := hq
      simp only [translationParity, peval, hp1, hp2, hq1, hq2]
      grind
  | mul p q hp hq =>
      obtain ⟨hp1, hp2⟩ := hp
      obtain ⟨hq1, hq2⟩ := hq
      simp only [translationParity, peval, hp1, hp2, hq1, hq2]
      grind

def deltaPoly (p : PositivePoly) : PositivePoly :=
  mul (num 2) (translationParity p).2

theorem centered_difference_positive_expression {R : Type u} [CommRing R]
    (x y z : R) (p : PositivePoly) :
    peval x y z (deltaPoly p) = peval (x + 1) y z p - peval (x - 1) y z p := by
  have hp := translation_parity_exact x y z p
  simp only [deltaPoly, peval]
  grind

def centeredPoly (degree : Nat) : Nat → PositivePoly
  | 0 => ppow X degree
  | e + 1 => deltaPoly (centeredPoly degree e)

def centeredValue {R : Type u} [CommRing R] (degree : Nat) : Nat → R → R
  | 0, a => a ^ degree
  | e + 1, a => centeredValue degree e (a + 1) - centeredValue degree e (a - 1)

theorem centered_polynomial_exact {R : Type u} [CommRing R]
    (x y z : R) (degree e : Nat) :
    peval x y z (centeredPoly degree e) = centeredValue degree e x := by
  induction e generalizing x with
  | zero => simp [centeredPoly, peval_ppow, peval, centeredValue]
  | succ e ih =>
      rw [centeredPoly, centered_difference_positive_expression, ih, ih, centeredValue]

theorem centered_power_difference_nonnegative (a : Int) (degree e : Nat)
    (ha : 0 ≤ a) : 0 ≤ centeredValue degree e a := by
  rw [← centered_polynomial_exact a 0 0 degree e]
  exact positive_eval_nonnegative a 0 0 ha (by decide) (by decide) _

def backwardValue (degree : Nat) : Nat → Int → Int
  | 0, a => a ^ degree
  | e + 1, a => backwardValue degree e a - backwardValue degree e (a - 1)

theorem backward_zero_degree (e : Nat) (a : Int) :
    backwardValue 0 (e + 1) a = 0 := by
  induction e generalizing a with
  | zero => simp [backwardValue, Int.pow_zero]
  | succ e ih =>
      change backwardValue 0 (e + 1) a - backwardValue 0 (e + 1) (a - 1) = 0
      rw [ih a, ih (a - 1)]
      omega

theorem centered_backward_scaling (degree e : Nat) (a : Int) :
    centeredValue degree e (2 * a - (e : Int)) =
      (2 : Int) ^ degree * backwardValue degree e a := by
  induction e generalizing a with
  | zero => simp [centeredValue, backwardValue, Int.mul_pow]
  | succ e ih =>
      rw [centeredValue]
      have hplus : 2 * a - ((e + 1 : Nat) : Int) + 1 = 2 * a - (e : Int) := by omega
      have hminus : 2 * a - ((e + 1 : Nat) : Int) - 1 = 2 * (a - 1) - (e : Int) := by omega
      rw [hplus, hminus, ih, ih, backwardValue]
      grind

theorem backward_power_difference_nonnegative (degree e : Nat) (a : Int)
    (h : (e : Int) ≤ 2 * a) : 0 ≤ backwardValue degree e a := by
  have hc := centered_power_difference_nonnegative (2 * a - (e : Int)) degree e (by omega)
  rw [centered_backward_scaling] at hc
  exact Int.nonneg_of_mul_nonneg_right hc (Int.pow_pos (by decide))

/- This finite-difference identity is the algebraic product rule for
   multiplication by the original argument. -/
theorem backward_successor_degree (degree e : Nat) (a : Int) :
    backwardValue (degree + 1) (e + 1) a =
      (a - ((e + 1 : Nat) : Int)) * backwardValue degree (e + 1) a +
      ((e + 1 : Nat) : Int) * backwardValue degree e a := by
  induction e generalizing a with
  | zero =>
      simp only [backwardValue, Int.pow_succ]
      grind
  | succ e ih =>
      rw [backwardValue, ih a, ih (a - 1)]
      have hb1 : backwardValue degree (e + 1) a =
          backwardValue degree e a - backwardValue degree e (a - 1) := rfl
      have hb2 : backwardValue degree (e + 1 + 1) a =
          backwardValue degree (e + 1) a - backwardValue degree (e + 1) (a - 1) := rfl
      simp only [Int.natCast_add, Int.natCast_one]
      grind

def fallingWeight (s : Nat) : Nat → Int
  | 0 => 1
  | e + 1 => ((s : Int) - 1 - (e : Int)) * fallingWeight s e

theorem falling_weight_positive (s e : Nat) (h : e + 1 ≤ s) :
    0 < fallingWeight s e := by
  induction e with
  | zero =>
      change (0 : Int) < 1
      decide
  | succ e ih =>
      exact Int.mul_pos (by omega) (ih (by omega))

theorem adjoint_diagonal (k s degree : Nat) :
    adjointCoeff k s degree degree = fallingWeight s degree := by
  induction degree with
  | zero => rfl
  | succ degree ih =>
      simp only [adjointCoeff, adjoint_support k s degree (degree + 1) (by omega),
        Int.mul_zero, Int.zero_add, ih, fallingWeight]

/- Exact coefficient / backward-difference identity.  Factorials clear
   every division, so this is a universal integer polynomial identity. -/
theorem adjoint_backward_formula (k s degree e : Nat) :
    (factorial e : Int) * adjointCoeff k s degree e =
      fallingWeight s e * backwardValue degree e ((k : Int) - 1) := by
  induction degree generalizing e with
  | zero =>
      cases e with
      | zero => simp [factorial, adjointCoeff, fallingWeight, backwardValue]
      | succ e => simp [adjointCoeff, backward_zero_degree, Int.mul_zero]
  | succ degree ih =>
      cases e with
      | zero =>
          simp [factorial, fallingWeight, backwardValue, adjoint_constant]
      | succ e =>
          have h0 := ih e
          have h1 := ih (e + 1)
          have hf : (factorial (e + 1) : Int) =
              ((e : Int) + 1) * (factorial e : Int) := by
            simp [factorial, Int.natCast_mul, Int.natCast_add]
          have hw : fallingWeight s (e + 1) =
              ((s : Int) - 1 - (e : Int)) * fallingWeight s e := rfl
          rw [adjointCoeff, backward_successor_degree]
          simp only [Int.natCast_add, Int.natCast_one]
          grind

theorem adjoint_nonnegative_strong (k s degree e : Nat)
    (hk : degree + 1 ≤ 2 * k) (hs : degree + 1 ≤ s) :
    0 ≤ adjointCoeff k s degree e := by
  by_cases he : degree < e
  · rw [adjoint_support k s degree e he]
    omega
  · by_cases hed : e = degree
    · subst e
      rw [adjoint_diagonal]
      exact Int.le_of_lt (falling_weight_positive s degree hs)
    · have hlt : e < degree := by omega
      have hb := backward_power_difference_nonnegative degree e ((k : Int) - 1) (by omega)
      have hw := falling_weight_positive s e (by omega)
      have hp := Int.mul_nonneg (Int.le_of_lt hw) hb
      rw [← adjoint_backward_formula] at hp
      exact Int.nonneg_of_mul_nonneg_right hp
        (Int.natCast_pos.mpr (factorial_positive e))

theorem adjoint_penultimate (k s e : Nat) :
    2 * adjointCoeff k s (e + 1) e =
      ((e + 1 : Nat) : Int) * (2 * (k : Int) - (e : Int) - 2) * fallingWeight s e := by
  induction e with
  | zero =>
      simp only [adjointCoeff, fallingWeight]
      grind
  | succ e ih =>
      have hd := adjoint_diagonal k s (e + 1)
      have hf : fallingWeight s (e + 1) =
          ((s : Int) - 1 - (e : Int)) * fallingWeight s e := rfl
      rw [adjointCoeff, hd]
      simp only [Int.natCast_add, Int.natCast_one]
      grind

/- Sharpness of the COEFFICIENT sign range, not a counterexample to
   positivity of the original tail itself. -/
theorem first_negative_penultimate (k s : Nat)
    (hk : 1 ≤ k) (hs : 2 * k + 1 ≤ s) :
    adjointCoeff k s (2 * k) (2 * k - 1) < 0 := by
  have he : 2 * k - 1 + 1 = 2 * k := by omega
  have hc : ((2 * k - 1 : Nat) : Int) = 2 * (k : Int) - 1 := by omega
  have hp := adjoint_penultimate k s (2 * k - 1)
  rw [he, hc] at hp
  have hform : 2 * adjointCoeff k s (2 * k) (2 * k - 1) =
      (-(2 * (k : Int))) * fallingWeight s (2 * k - 1) := by
    simp only [Int.natCast_mul] at hp
    grind
  have hw := falling_weight_positive s (2 * k - 1) (by omega)
  have hn := Int.mul_neg_of_neg_of_pos (a := -(2 * (k : Int))) (by omega) hw
  rw [← hform] at hn
  omega

theorem positive_adjoint_certificate_strong {R : Type u} [CommRing R]
    (x y z : R) (k s degree h ell : Nat) (even : Bool)
    (hk : degree + 1 ≤ 2 * k) (hk2 : 2 ≤ k)
    (hs : degree + 1 ≤ s) (hs2 : 2 ≤ s) (hh : degree ≤ h) :
    (∀ m, m ∈ expand (adjointPair k s degree h ell even) →
      totalDegree m = ell + h + s - 1) ∧
    0 < factorialMass (expand (adjointPair k s degree h ell even)) ∧
    evalTerms x y z (expand (adjointPair k s degree h ell even)) =
      rsum (fun e => (adjointCoeff k s degree e : R) * y ^ ell *
        ((x + y) ^ h * x ^ e * (y + z) ^ (s - 1 - e) +
          pairSign even * (x ^ h * (x + y) ^ e * z ^ (s - 1 - e)))) (degree + 1) := by
  exact ⟨adjoint_pair_homogeneous k s degree h ell even hs hh,
    adjoint_pair_factorial_mass_positive k s degree h ell even hk2 hs2,
    adjoint_pair_expansion_of_nonnegative x y z k s degree h ell even
      (fun e => adjoint_nonnegative_strong k s degree e hk hs) hh⟩





theorem rsum_add {R : Type u} [CommRing R] (f g : Nat → R) (n : Nat) :
    rsum (fun i => f i + g i) n = rsum f n + rsum g n := by
  induction n with
  | zero => simp [rsum, Semiring.add_zero]
  | succ n ih => simp only [rsum, ih]; grind

theorem rsum_mul_left {R : Type u} [CommRing R] (a : R) (f : Nat → R) (n : Nat) :
    rsum (fun i => a * f i) n = a * rsum f n := by
  induction n with
  | zero => simp [rsum, Semiring.mul_zero]
  | succ n ih => simp only [rsum, ih]; grind

theorem rsum_first {R : Type u} [CommRing R] (f : Nat → R) (n : Nat) :
    rsum f (n + 1) = f 0 + rsum (fun i => f (i + 1)) n := by
  induction n with
  | zero => simp [rsum, Semiring.add_zero, AddCommMonoid.zero_add]
  | succ n ih => rw [rsum, ih, rsum]; grind

def betaMomentNumerator (s j e : Nat) : Int :=
  (factorial (j + e) : Int) * (factorial (s - 1 - e) : Int)

theorem beta_moment_shift (s j e : Nat) (hs : e + 2 ≤ s) :
    ((s : Int) - 1 - (e : Int)) * betaMomentNumerator s j (e + 1) =
      ((j : Int) + (e : Int) + 1) * betaMomentNumerator s j e := by
  have hsub : s - 1 - e = (s - 1 - (e + 1)) + 1 := by omega
  have hj : j + (e + 1) = (j + e) + 1 := by omega
  have fs : (factorial (s - 1 - e) : Int) =
      ((s : Int) - 1 - (e : Int)) * (factorial (s - 1 - (e + 1)) : Int) := by
    rw [hsub, factorial, Int.natCast_mul]
    have hc : (((s - 1 - (e + 1)) + 1 : Nat) : Int) =
        (s : Int) - 1 - (e : Int) := by omega
    rw [hc]
  have fj : (factorial (j + (e + 1)) : Int) =
      ((j : Int) + (e : Int) + 1) * (factorial (j + e) : Int) := by
    rw [hj, factorial, Int.natCast_mul]
    simp only [Int.natCast_add, Int.natCast_one]
  simp only [betaMomentNumerator]
  rw [fs, fj]
  grind

def adjointMoment (k s degree j : Nat) : Int :=
  rsum (fun e => adjointCoeff k s degree e * betaMomentNumerator s j e) (degree + 1)

theorem adjoint_moment_step (k s degree j : Nat) (hs : degree + 2 ≤ s) :
    adjointMoment k s (degree + 1) j =
      ((k : Int) + (j : Int)) * adjointMoment k s degree j := by
  let A : Nat → Int := fun e =>
    ((k : Int) - 1 - (e : Int)) * adjointCoeff k s degree e * betaMomentNumerator s j e
  let B : Nat → Int := fun e =>
    ((s : Int) - 1 - (e : Int)) * adjointCoeff k s degree e * betaMomentNumerator s j (e + 1)
  have h0 : adjointCoeff k s (degree + 1) 0 * betaMomentNumerator s j 0 = A 0 := by
    simp [A, adjointCoeff]
  have hrow (e : Nat) :
      adjointCoeff k s (degree + 1) (e + 1) * betaMomentNumerator s j (e + 1) =
        A (e + 1) + B e := by
    simp only [A, B, adjointCoeff, Int.natCast_add, Int.natCast_one]
    grind
  have hlast : A (degree + 1) = 0 := by
    simp [A, adjoint_support k s degree (degree + 1) (by omega)]
  have hstep (e : Nat) (he : e < degree + 1) :
      A e + B e = ((k : Int) + (j : Int)) *
        (adjointCoeff k s degree e * betaMomentNumerator s j e) := by
    have hm := beta_moment_shift s j e (by omega)
    dsimp [A, B]
    grind
  calc
    adjointMoment k s (degree + 1) j =
        A 0 + rsum (fun e => A (e + 1) + B e) (degree + 1) := by
          rw [adjointMoment, rsum_first, h0]
          congr 1
          apply rsum_congr
          intro e he
          exact hrow e
    _ = (A 0 + rsum (fun e => A (e + 1)) (degree + 1)) + rsum B (degree + 1) := by
          rw [rsum_add]
          omega
    _ = rsum A (degree + 1 + 1) + rsum B (degree + 1) := by
          rw [rsum_first A (degree + 1)]
    _ = rsum A (degree + 1) + rsum B (degree + 1) := by
          rw [rsum, hlast, Int.add_zero]
    _ = rsum (fun e => A e + B e) (degree + 1) := by rw [rsum_add]
    _ = rsum (fun e => ((k : Int) + (j : Int)) *
        (adjointCoeff k s degree e * betaMomentNumerator s j e)) (degree + 1) :=
          rsum_congr _ _ _ hstep
    _ = ((k : Int) + (j : Int)) * adjointMoment k s degree j := by
          rw [rsum_mul_left]
          rfl

/- This is the repeated integration-by-parts identity after the common
   beta denominator is cleared.  It explicitly connects the integer
   recurrence to the ORIGINAL power weight (k+j)^degree. -/
theorem adjoint_beta_moment_identity (k s degree j : Nat) (hs : degree + 1 ≤ s) :
    rsum (fun e => adjointCoeff k s degree e *
        (factorial (j + e) : Int) * (factorial (s - 1 - e) : Int)) (degree + 1) =
      ((k : Int) + (j : Int)) ^ degree *
        (factorial j : Int) * (factorial (s - 1) : Int) := by
  have hm : adjointMoment k s degree j =
      ((k : Int) + (j : Int)) ^ degree *
        (factorial j : Int) * (factorial (s - 1) : Int) := by
    induction degree with
    | zero =>
        simp [adjointMoment, rsum, adjointCoeff, betaMomentNumerator]
    | succ degree ih =>
        rw [adjoint_moment_step k s degree j hs, ih (by omega), Int.pow_succ]
        grind
  have hc : rsum (fun e => adjointCoeff k s degree e *
        (factorial (j + e) : Int) * (factorial (s - 1 - e) : Int)) (degree + 1) =
      adjointMoment k s degree j := by
    apply rsum_congr
    intro e he
    simp only [betaMomentNumerator]
    grind
  exact hc.trans hm



theorem negative_penultimate_above_threshold (k s degree : Nat)
    (hk : 1 ≤ k) (hhigh : 2 * k ≤ degree) (hs : degree + 1 ≤ s) :
    adjointCoeff k s degree (degree - 1) < 0 := by
  have hd : 0 < degree := by omega
  have he : degree - 1 + 1 = degree := by omega
  have hc : ((degree - 1 : Nat) : Int) = (degree : Int) - 1 := by omega
  have hp := adjoint_penultimate k s (degree - 1)
  rw [he, hc] at hp
  have hw := falling_weight_positive s (degree - 1) (by omega)
  have hmid : 2 * (k : Int) - ((degree : Int) - 1) - 2 < 0 := by omega
  have hn := Int.mul_neg_of_pos_of_neg (Int.natCast_pos.mpr hd) hmid
  have hprod := Int.mul_neg_of_neg_of_pos hn hw
  rw [← hp] at hprod
  omega

theorem exact_adjoint_nonnegative_range (k s degree : Nat)
    (hk : 1 ≤ k) (hs : degree + 1 ≤ s) :
    (∀ e, 0 ≤ adjointCoeff k s degree e) ↔ degree + 1 ≤ 2 * k := by
  constructor
  · intro hn
    by_cases hb : degree + 1 ≤ 2 * k
    · exact hb
    · have hhigh : 2 * k ≤ degree := by omega
      have hp := negative_penultimate_above_threshold k s degree hk hhigh hs
      have hc := hn (degree - 1)
      omega
  · intro h e
    exact adjoint_nonnegative_strong k s degree e h hs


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

#print axioms TailAdjoint12.adjoint_nonnegative_strong
#print axioms TailAdjoint12.adjoint_backward_formula
#print axioms TailAdjoint12.adjoint_penultimate
#print axioms TailAdjoint12.first_negative_penultimate
#print axioms TailAdjoint12.positive_adjoint_certificate_strong
#print axioms TailAdjoint12.adjoint_beta_moment_identity

#print axioms TailAdjoint12.exact_adjoint_nonnegative_range
