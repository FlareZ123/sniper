import Std

/-
Basis-level formal certificate for arbitrary-length two-chain gluing.
A positive index i denotes a^i or b^i, with degree-L endpoints identified.
The linear extension, HSP maps, and ideal arguments are in the manuscript.
-/
set_option linter.unusedSimpArgs false
namespace ChainGlue

inductive Basis where
  | zero
  | a (i : Nat)
  | b (i : Nat)
  | top
  deriving DecidableEq, Repr
open Basis

def valid (L : Nat) : Basis → Prop
  | a i => 0 < i ∧ i < L
  | b i => 0 < i ∧ i < L
  | _ => True

def chainA (L i : Nat) : Basis :=
  if i < L then a i else if i = L then top else zero

def chainB (L i : Nat) : Basis :=
  if i < L then b i else if i = L then top else zero

/-- `two` selects the two-chain algebra, otherwise the single-chain algebra. -/
def mul (two : Bool) (L : Nat) : Basis → Basis → Basis
  | a i, a j => chainA L (i+j)
  | b i, b j => if two then chainB L (i+j) else zero
  | a i, b j => if i=1 ∧ j=1 then top else zero
  | _, _ => zero

@[simp] theorem mul_zero_left (t : Bool) (L : Nat) (x : Basis) : mul t L zero x = zero := by cases x <;> rfl
@[simp] theorem mul_zero_right (t : Bool) (L : Nat) (x : Basis) : mul t L x zero = zero := by cases x <;> rfl
@[simp] theorem mul_top_left (t : Bool) (L : Nat) (x : Basis) : mul t L top x = zero := by cases x <;> rfl
@[simp] theorem mul_top_right (t : Bool) (L : Nat) (x : Basis) : mul t L x top = zero := by cases x <;> rfl

theorem chainA_valid {L n : Nat} (h : 0 < n) : valid L (chainA L n) := by
  by_cases h1 : n < L
  · simp [chainA, h1, valid, h]
  · by_cases h2 : n = L <;> simp [chainA, h1, h2, valid]

theorem chainB_valid {L n : Nat} (h : 0 < n) : valid L (chainB L n) := by
  by_cases h1 : n < L
  · simp [chainB, h1, valid, h]
  · by_cases h2 : n = L <;> simp [chainB, h1, h2, valid]

theorem closed {t : Bool} {L : Nat} {x y : Basis} (hx : valid L x) (hy : valid L y) :
    valid L (mul t L x y) := by
  cases x <;> cases y <;> simp [mul, valid] at *
  · apply chainA_valid; omega
  · rename_i i j
    by_cases h : i = 1 ∧ j = 1 <;> simp [h]
  · cases t <;> simp [valid]
    apply chainB_valid; omega

/-- The actual one-chain carrier excludes all b-indices except 1. -/
def smallValid (L : Nat) : Basis → Prop
  | a i => 0 < i ∧ i < L
  | b i => i = 1 ∧ 1 < L
  | _ => True

theorem small_valid_implies_valid {L : Nat} {x : Basis} (hx : smallValid L x) : valid L x := by
  cases x <;> simp [smallValid, valid] at *
  · exact hx
  · omega

theorem small_closed {L : Nat} {x y : Basis} (hx : smallValid L x) (hy : smallValid L y) :
    smallValid L (mul false L x y) := by
  cases x <;> cases y <;> simp [mul, smallValid] at *
  · rename_i i j
    by_cases h : i+j < L
    · simp [chainA, h, smallValid]; omega
    · by_cases h2 : i+j=L <;> simp [chainA, h, h2, smallValid]
  · rename_i i j
    by_cases h : i=1 ∧ j=1 <;> simp [h, smallValid]

/-- Two same-chain multiplication helpers, without a finite length bound. -/
theorem a_left (t : Bool) {L n k : Nat} (hk : 0 < k) :
    mul t L (chainA L n) (a k) = chainA L (n+k) := by
  by_cases hn : n < L
  · simp [chainA, hn, mul]
  · have h1 : ¬ n+k < L := by omega
    have h2 : n+k ≠ L := by omega
    by_cases he : n=L
    · subst n; simp [chainA, h1, h2, Nat.ne_of_gt hk]
    · simp [chainA, hn, he, h1, h2]

theorem a_right (t : Bool) {L n k : Nat} (hk : 0 < k) :
    mul t L (a k) (chainA L n) = chainA L (k+n) := by
  by_cases hn : n < L
  · simp [chainA, hn, mul]
  · have h1 : ¬ k+n < L := by omega
    have h2 : k+n ≠ L := by omega
    by_cases he : n=L
    · subst n; simp [chainA, h1, h2, Nat.ne_of_gt hk]
    · simp [chainA, hn, he, h1, h2]

theorem b_left {L n k : Nat} (hk : 0 < k) :
    mul true L (chainB L n) (b k) = chainB L (n+k) := by
  by_cases hn : n < L
  · simp [chainB, hn, mul]
  · have h1 : ¬ n+k < L := by omega
    have h2 : n+k ≠ L := by omega
    by_cases he : n=L
    · subst n; simp [chainB, h1, h2, Nat.ne_of_gt hk]
    · simp [chainB, hn, he, h1, h2]

theorem b_right {L n k : Nat} (hk : 0 < k) :
    mul true L (b k) (chainB L n) = chainB L (k+n) := by
  by_cases hn : n < L
  · simp [chainB, hn, mul]
  · have h1 : ¬ k+n < L := by omega
    have h2 : k+n ≠ L := by omega
    by_cases he : n=L
    · subst n; simp [chainB, h1, h2, Nat.ne_of_gt hk]
    · simp [chainB, hn, he, h1, h2]

@[simp] theorem a_b_mixed (t : Bool) {L n k : Nat} (hn : 1 < n) :
    mul t L (chainA L n) (b k) = zero := by
  by_cases h1 : n < L
  · have hn1 : n ≠ 1 := by omega
    simp [chainA, h1, mul, hn1]
  · by_cases h2 : n=L <;> simp [chainA, h1, h2]

@[simp] theorem b_a_mixed (t : Bool) (L n k : Nat) :
    mul t L (b k) (chainA L n) = zero := by
  by_cases h1 : n < L
  · simp [chainA, h1, mul]
  · by_cases h2 : n=L <;> simp [chainA, h1, h2]

@[simp] theorem b_a_mixed' (t : Bool) (L n k : Nat) :
    mul t L (chainB L n) (a k) = zero := by
  by_cases h1 : n < L
  · simp [chainB, h1, mul]
  · by_cases h2 : n=L <;> simp [chainB, h1, h2]

@[simp] theorem a_b_mixed' (t : Bool) {L n k : Nat} (hn : 1 < n) :
    mul t L (a k) (chainB L n) = zero := by
  by_cases h1 : n < L
  · have hn1 : n ≠ 1 := by omega
    simp [chainB, h1, mul, hn1]
  · by_cases h2 : n=L <;> simp [chainB, h1, h2]

@[simp] theorem cross_left (t : Bool) (L i j : Nat) (x : Basis) :
    mul t L (if i=1 ∧ j=1 then top else zero) x = zero := by split <;> simp
@[simp] theorem cross_right (t : Bool) (L i j : Nat) (x : Basis) :
    mul t L x (if i=1 ∧ j=1 then top else zero) = zero := by split <;> simp

@[simp] theorem mul_b_a (t : Bool) (L i j : Nat) : mul t L (b i) (a j) = zero := rfl

/-- Associativity, checking the literal multiplication on all basis triples. -/
theorem assoc {t : Bool} {L : Nat} {x y z : Basis}
    (hx : valid L x) (hy : valid L y) (hz : valid L z) :
    mul t L (mul t L x y) z = mul t L x (mul t L y z) := by
  cases t <;> cases x <;> cases y <;> cases z <;>
    simp only [mul_zero_left, mul_zero_right, mul_top_left, mul_top_right, mul_b_a, mul.eq_1, mul.eq_2, mul.eq_3, Bool.false_eq_true, ite_false, ite_true, cross_left, cross_right, b_a_mixed, b_a_mixed', valid.eq_1, valid.eq_2] at *
  all_goals try rfl
  all_goals try (rw [a_left, a_right] <;> first | rw [Nat.add_assoc] | omega)
  all_goals try (apply a_b_mixed; omega)
  all_goals try (symm; apply a_b_mixed'; omega)
  all_goals try (rw [b_left, b_right] <;> first | rw [Nat.add_assoc] | omega)

/-- The noncommuting basis pair is exactly a_1,b_1. -/
theorem noncommuting_pair {t : Bool} {L : Nat} {x y : Basis}
    (h : mul t L x y ≠ mul t L y x) :
    (x = a 1 ∧ y = b 1) ∨ (x = b 1 ∧ y = a 1) := by
  cases x <;> cases y <;> simp_all [mul, Nat.add_comm]
  all_goals split at h <;> simp_all

theorem witness (t : Bool) (L : Nat) :
    mul t L (a 1) (b 1) = top ∧ mul t L (b 1) (a 1) = zero := by
  simp [mul]

theorem a_reaches_top {t : Bool} {L i : Nat} (hi : 0 < i ∧ i < L) :
    valid L (a (L-i)) ∧ mul t L (a i) (a (L-i)) = top := by
  have h : i + (L-i) = L := by omega
  simp [valid, mul, chainA, h]
  omega

theorem b_reaches_top {L i : Nat} (hi : 0 < i ∧ i < L) :
    valid L (b (L-i)) ∧ mul true L (b i) (b (L-i)) = top := by
  have h : i + (L-i) = L := by omega
  simp [valid, mul, chainB, h]
  omega

theorem dimension_gap {L : Nat} (h : 3 ≤ L) :
    L + 1 < 2*(L-1)+1 ∧ (2*(L-1)+1) - (L+1) = L-2 := by omega

theorem gap_unbounded (N : Nat) :
    ∃ L : Nat, 3 ≤ L ∧ (2*(L-1)+1) - (L+1) > N := by
  refine ⟨N+3, ?_, ?_⟩ <;> omega

#print axioms closed
#print axioms small_closed
#print axioms small_valid_implies_valid
#print axioms assoc
#print axioms noncommuting_pair
#print axioms witness
#print axioms a_reaches_top
#print axioms b_reaches_top
#print axioms dimension_gap
#print axioms gap_unbounded
end ChainGlue
