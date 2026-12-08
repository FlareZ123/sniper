import Std

/-!
This file formalizes the radical lemma used in the right-perfect extension:
if I is square-spanned by products of elements of I and is right T-nilpotent,
then I = 0.

The convention for right T-nilpotence is forward products:
for every sequence s : Nat -> R, some n > 0 has
s 0 * s 1 * ... * s (n-1) = 0.
SquareSpanned I is the finite-sum definition of I^2 = I.
The proof uses only a semiring-like structure, not Mathlib.
-/

namespace TNilpotentIdeal

universe u

class SemiringLike (R : Type u) where
  zero : R
  one : R
  add : R → R → R
  mul : R → R → R
  add_assoc : ∀ a b c : R, add (add a b) c = add a (add b c)
  add_comm : ∀ a b : R, add a b = add b a
  add_zero : ∀ a : R, add a zero = a
  zero_add : ∀ a : R, add zero a = a
  mul_assoc : ∀ a b c : R, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a : R, mul one a = a
  mul_one : ∀ a : R, mul a one = a
  left_distrib : ∀ a b c : R, mul a (add b c) = add (mul a b) (mul a c)
  right_distrib : ∀ a b c : R, mul (add a b) c = add (mul a c) (mul b c)
  zero_mul : ∀ a : R, mul zero a = zero
  mul_zero : ∀ a : R, mul a zero = zero

instance {R : Type u} [SemiringLike R] : OfNat R 0 := ⟨SemiringLike.zero⟩
instance {R : Type u} [SemiringLike R] : OfNat R 1 := ⟨SemiringLike.one⟩
instance {R : Type u} [SemiringLike R] : HAdd R R R := ⟨SemiringLike.add⟩
instance {R : Type u} [SemiringLike R] : HMul R R R := ⟨SemiringLike.mul⟩

@[simp] theorem add_zero {R : Type u} [SemiringLike R] (a : R) : a + 0 = a :=
  SemiringLike.add_zero a
@[simp] theorem zero_add {R : Type u} [SemiringLike R] (a : R) : 0 + a = a :=
  SemiringLike.zero_add a
@[simp] theorem zero_mul {R : Type u} [SemiringLike R] (a : R) : 0 * a = 0 :=
  SemiringLike.zero_mul a
@[simp] theorem mul_zero {R : Type u} [SemiringLike R] (a : R) : a * 0 = 0 :=
  SemiringLike.mul_zero a
@[simp] theorem one_mul {R : Type u} [SemiringLike R] (a : R) : 1 * a = a :=
  SemiringLike.one_mul a
@[simp] theorem mul_one {R : Type u} [SemiringLike R] (a : R) : a * 1 = a :=
  SemiringLike.mul_one a

theorem add_assoc {R : Type u} [SemiringLike R] (a b c : R) : (a + b) + c = a + (b + c) :=
  SemiringLike.add_assoc a b c
theorem add_comm {R : Type u} [SemiringLike R] (a b : R) : a + b = b + a :=
  SemiringLike.add_comm a b
theorem mul_assoc {R : Type u} [SemiringLike R] (a b c : R) : (a * b) * c = a * (b * c) :=
  SemiringLike.mul_assoc a b c
theorem mul_add {R : Type u} [SemiringLike R] (a b c : R) : a * (b + c) = a * b + a * c :=
  SemiringLike.left_distrib a b c
theorem add_mul {R : Type u} [SemiringLike R] (a b c : R) : (a + b) * c = a * c + b * c :=
  SemiringLike.right_distrib a b c

def sumProducts {R : Type u} [SemiringLike R] : List (R × R) → R
  | [] => 0
  | (a, b) :: xs => a * b + sumProducts xs

def leftSumProducts {R : Type u} [SemiringLike R] (p : R) : List (R × R) → R
  | [] => 0
  | (a, b) :: xs => (p * a) * b + leftSumProducts p xs

theorem mul_sumProducts {R : Type u} [SemiringLike R] (p : R) (xs : List (R × R)) :
    p * sumProducts xs = leftSumProducts p xs := by
  induction xs with
  | nil => simp [sumProducts, leftSumProducts]
  | cons q qs ih =>
      simp [sumProducts, leftSumProducts, ih, mul_add, mul_assoc]

theorem exists_pair_of_sumProducts_ne_zero {R : Type u} [SemiringLike R]
    (xs : List (R × R)) (h : sumProducts xs ≠ 0) :
    ∃ p, p ∈ xs ∧ p.1 * p.2 ≠ 0 := by
  induction xs with
  | nil => simp [sumProducts] at h
  | cons p ps ih =>
      by_cases hp : p.1 * p.2 = 0
      · have htail : sumProducts ps ≠ 0 := by
          intro hz
          apply h
          simp [sumProducts, hp, hz]
        obtain ⟨q, hq, hqne⟩ := ih htail
        exact ⟨q, by simp [hq], hqne⟩
      · exact ⟨p, by simp, hp⟩

theorem exists_pair_of_leftSumProducts_ne_zero {R : Type u} [SemiringLike R]
    (p : R) (xs : List (R × R)) (h : leftSumProducts p xs ≠ 0) :
    ∃ q, q ∈ xs ∧ (p * q.1) * q.2 ≠ 0 := by
  induction xs with
  | nil => simp [leftSumProducts] at h
  | cons q qs ih =>
      by_cases hq : (p * q.1) * q.2 = 0
      · have htail : leftSumProducts p qs ≠ 0 := by
          intro hz
          apply h
          simp [leftSumProducts, hq, hz]
        obtain ⟨r, hr, hrne⟩ := ih htail
        exact ⟨r, by simp [hr], hrne⟩
      · exact ⟨q, by simp, hq⟩

def SquareSpanned {R : Type u} [SemiringLike R] (I : R → Prop) : Prop :=
  ∀ x, I x → ∃ xs : List (R × R),
    (∀ p, p ∈ xs → I p.1 ∧ I p.2) ∧ sumProducts xs = x

def prefixProduct {R : Type u} [SemiringLike R] (s : Nat → R) : Nat → R
  | 0 => 1
  | n + 1 => prefixProduct s n * s n

def RightTNilpotent {R : Type u} [SemiringLike R] (I : R → Prop) : Prop :=
  ∀ s : Nat → R, (∀ n, I (s n)) →
    ∃ n, 0 < n ∧ prefixProduct s n = 0

structure FactorState {R : Type u} [SemiringLike R] (I : R → Prop) where
  last : R
  pref : R
  tail : R
  last_mem : I last
  tail_mem : I tail
  nonzero : pref * tail ≠ 0

noncomputable def step {R : Type u} [SemiringLike R] {I : R → Prop}
    (hSq : SquareSpanned I) (s : FactorState I) : FactorState I := by
  classical
  let hfac := hSq s.tail s.tail_mem
  let xs := Classical.choose hfac
  have hfacSpec := Classical.choose_spec hfac
  let hxs := hfacSpec.1
  let hsum := hfacSpec.2
  have hleft : leftSumProducts s.pref xs ≠ 0 := by
    have hmul : s.pref * sumProducts xs ≠ 0 := by
      rw [hsum]
      exact s.nonzero
    rw [← mul_sumProducts]
    exact hmul
  let hpairs := exists_pair_of_leftSumProducts_ne_zero s.pref xs hleft
  let p := Classical.choose hpairs
  have hpairsSpec : p ∈ xs ∧ (s.pref * p.1) * p.2 ≠ 0 := by
    simpa [p] using Classical.choose_spec hpairs
  exact {
    last := p.1
    pref := s.pref * p.1
    tail := p.2
    last_mem := (hxs p hpairsSpec.1).1
    tail_mem := (hxs p hpairsSpec.1).2
    nonzero := hpairsSpec.2
  }

theorem step_pref {R : Type u} [SemiringLike R] {I : R → Prop}
    (hSq : SquareSpanned I) (s : FactorState I) :
    (step hSq s).pref = s.pref * (step hSq s).last := by
  rfl

noncomputable def states {R : Type u} [SemiringLike R] {I : R → Prop}
    (hSq : SquareSpanned I) (s0 : FactorState I) : Nat → FactorState I
  | 0 => s0
  | n + 1 => step hSq (states hSq s0 n)

theorem prefixProduct_states {R : Type u} [SemiringLike R] {I : R → Prop}
    (hSq : SquareSpanned I) (s0 : FactorState I) (hinit : s0.pref = s0.last) (n : Nat) :
    prefixProduct (fun k => (states hSq s0 k).last) (n + 1) =
      (states hSq s0 n).pref := by
  induction n with
  | zero =>
      simp [prefixProduct, states, hinit]
  | succ n ih =>
      change prefixProduct (fun k => (states hSq s0 k).last) (n + 1) *
        (states hSq s0 (n + 1)).last = (states hSq s0 (n + 1)).pref
      rw [ih]
      change (states hSq s0 n).pref *
        (step hSq (states hSq s0 n)).last =
        (step hSq (states hSq s0 n)).pref
      rw [step_pref]

theorem eq_zero_of_squareSpanned_rightTNilpotent {R : Type u} [SemiringLike R]
    {I : R → Prop} (hSq : SquareSpanned I) (hT : RightTNilpotent I) :
    ∀ x, I x → x = 0 := by
  classical
  intro x hx
  by_cases hx0 : x = 0
  · exact hx0
  ·
    obtain ⟨xs, hxs, hsum⟩ := hSq x hx
    have hsumNe : sumProducts xs ≠ 0 := by
      intro hz
      apply hx0
      rw [← hsum]
      exact hz
    obtain ⟨p, hp, hpne⟩ := exists_pair_of_sumProducts_ne_zero xs hsumNe
    let s0 : FactorState I := {
      last := p.1
      pref := p.1
      tail := p.2
      last_mem := (hxs p hp).1
      tail_mem := (hxs p hp).2
      nonzero := hpne
    }
    have hinit : s0.pref = s0.last := rfl
    let seq : Nat → R := fun n => (states hSq s0 n).last
    have hseq : ∀ n, I (seq n) := by
      intro n
      exact (states hSq s0 n).last_mem
    obtain ⟨n, hn, hzero⟩ := hT seq hseq
    cases n with
    | zero => simp at hn
    | succ n =>
        have hpref := prefixProduct_states hSq s0 hinit n
        have hzeroPref : (states hSq s0 n).pref = 0 := by
          change prefixProduct (fun k => (states hSq s0 k).last) (n + 1) = 0 at hzero
          rw [hpref] at hzero
          exact hzero
        have hprod : (states hSq s0 n).pref * (states hSq s0 n).tail = 0 := by
          simp [hzeroPref]
        exact False.elim ((states hSq s0 n).nonzero hprod)

end TNilpotentIdeal

#print axioms TNilpotentIdeal.eq_zero_of_squareSpanned_rightTNilpotent
