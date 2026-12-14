import Std

/-!
Finite, literal-index covariance obstructions for MO 516934.

The main theorems quantify over every symmetric rational matrix C.  They
constrain C only at pairs whose literal positive-integer indices divide one
another.  Positive semidefiniteness means nonnegativity of the actual double
sum v^T C v for every rational vector, not a certificate-specific substitute.

Integer certificate evaluation and cancellation are kernel-decided.  A
separate general algebraic theorem connects those integers to the quadratic
forms of an arbitrary C.  There is no native_decide, sorry, or extra axiom.

This file does not define the real numbers or Gaussian families.  Its finite
integer identities have the same polynomial meaning over the reals; that
bridge, and positivity on all divisibility chains, are analytic obligations
in the accompanying manuscript, not claimed formal results here.
-/

namespace DivisibilityCovariance96

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def sumQ {α : Type} : List α → (α → Rat) → Rat
  | [], _ => 0
  | i :: is, f => f i + sumQ is f

def sumZ {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | i :: is, f => f i + sumZ is f

theorem sumQ_congr {α : Type} (is : List α) (f g : α → Rat)
    (h : ∀ i, f i = g i) : sumQ is f = sumQ is g := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [sumQ, h i, ih]

theorem sumQ_add {α : Type} (is : List α) (f g : α → Rat) :
    sumQ is (fun i => f i + g i) = sumQ is f + sumQ is g := by
  induction is with
  | nil => simp only [sumQ]; grind
  | cons i is ih => simp only [sumQ, ih]; grind

theorem sumQ_mul {α : Type} (is : List α) (c : Rat) (f : α → Rat) :
    sumQ is (fun i => c * f i) = c * sumQ is f := by
  induction is with
  | nil => simp only [sumQ]; grind
  | cons i is ih => simp only [sumQ, ih]; grind

theorem sumQ_intCast {α : Type} (is : List α) (f : α → Int) :
    sumQ is (fun i => (f i : Rat)) = (sumZ is f : Rat) := by
  induction is with
  | nil => simp only [sumQ, sumZ, Rat.intCast_zero]
  | cons i is ih => simp only [sumQ, sumZ, ih, Rat.intCast_add]

def quadratic {n : Nat} (C : Fin n → Fin n → Rat) (v : Fin n → Rat) : Rat :=
  sumQ (List.finRange n) (fun i =>
    sumQ (List.finRange n) (fun j => v i * v j * C i j))

def PositiveSemidefinite {n : Nat} (C : Fin n → Fin n → Rat) : Prop :=
  ∀ v : Fin n → Rat, 0 ≤ quadratic C v

def Symmetric {n : Nat} (C : Fin n → Fin n → Rat) : Prop :=
  ∀ i j, C i j = C j i

def MatchesDivisibility {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (C : Fin n → Fin n → Rat) : Prop :=
  ∀ i j, indices i ∣ indices j →
    2 * C i j = (profile (indices j / indices i) : Rat)

-- Entries not prescribed by divisibility are set to zero only in this
-- bookkeeping table.  C itself is never constrained there.  Their total
-- witness coefficient is separately required to be zero.
def doubledTable {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (i j : Fin n) : Int :=
  if indices i ∣ indices j then profile (indices j / indices i)
  else if indices j ∣ indices i then profile (indices i / indices j)
  else 0

def pairCoefficient {n : Nat} (a b : Fin n → Int) (i j : Fin n) : Int :=
  a i * a j + b i * b j

def integerCertificate {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (a b : Fin n → Int) : Int :=
  sumZ (List.finRange n) (fun i => sumZ (List.finRange n) (fun j =>
    pairCoefficient a b i j * doubledTable indices profile i j))

theorem twice_pair_expansion {n : Nat} (C : Fin n → Fin n → Rat)
    (a b : Fin n → Int) :
    2 * (quadratic C (fun i => (a i : Rat)) +
         quadratic C (fun i => (b i : Rat))) =
      sumQ (List.finRange n) (fun i => sumQ (List.finRange n) (fun j =>
        2 * ((a i : Rat) * (a j : Rat) + (b i : Rat) * (b j : Rat)) * C i j)) := by
  unfold quadratic
  rw [← sumQ_add, ← sumQ_mul]
  apply sumQ_congr
  intro i
  rw [← sumQ_add, ← sumQ_mul]
  apply sumQ_congr
  intro j
  grind

theorem prescribed_cell_identity {n : Nat} (indices : Fin n → Nat)
    (profile : Nat → Int) (a b : Fin n → Int)
    (hcancel : ∀ i j, ¬ indices i ∣ indices j → ¬ indices j ∣ indices i →
      pairCoefficient a b i j = 0)
    (C : Fin n → Fin n → Rat) (hs : Symmetric C)
    (hm : MatchesDivisibility indices profile C) (i j : Fin n) :
    2 * ((a i : Rat) * (a j : Rat) + (b i : Rat) * (b j : Rat)) * C i j =
      ((pairCoefficient a b i j * doubledTable indices profile i j : Int) : Rat) := by
  by_cases hij : indices i ∣ indices j
  · have h := hm i j hij
    simp only [doubledTable, if_pos hij, pairCoefficient,
      Rat.intCast_mul, Rat.intCast_add]
    grind
  · by_cases hji : indices j ∣ indices i
    · have h := hm j i hji
      rw [hs j i] at h
      simp only [doubledTable, if_neg hij, if_pos hji, pairCoefficient,
        Rat.intCast_mul, Rat.intCast_add]
      grind
    · have h := congrArg (fun z : Int => (z : Rat)) (hcancel i j hij hji)
      simp only [pairCoefficient, Rat.intCast_mul, Rat.intCast_add,
        Rat.intCast_zero] at h
      simp only [doubledTable, if_neg hij, if_neg hji,
        Int.mul_zero, Rat.intCast_zero]
      grind

theorem universal_certificate_identity {n : Nat} (indices : Fin n → Nat)
    (profile : Nat → Int) (a b : Fin n → Int)
    (hcancel : ∀ i j, ¬ indices i ∣ indices j → ¬ indices j ∣ indices i →
      pairCoefficient a b i j = 0)
    (C : Fin n → Fin n → Rat) (hs : Symmetric C)
    (hm : MatchesDivisibility indices profile C) :
    2 * (quadratic C (fun i => (a i : Rat)) +
         quadratic C (fun i => (b i : Rat))) =
      (integerCertificate indices profile a b : Rat) := by
  rw [twice_pair_expansion]
  calc
    _ = sumQ (List.finRange n) (fun i => sumQ (List.finRange n) (fun j =>
          ((pairCoefficient a b i j * doubledTable indices profile i j : Int) : Rat))) := by
      apply sumQ_congr
      intro i
      apply sumQ_congr
      intro j
      exact prescribed_cell_identity indices profile a b hcancel C hs hm i j
    _ = _ := by simp only [integerCertificate, sumQ_intCast]

def indices12 (i : Fin 12) : Nat :=
  match i.val with
  | 0 => 2 | 1 => 3 | 2 => 12 | 3 => 18 | 4 => 72 | 5 => 108
  | 6 => 432 | 7 => 648 | 8 => 2592 | 9 => 3888 | 10 => 15552 | _ => 23328

def a12 (i : Fin 12) : Int :=
  match i.val with
  | 0 => -3 | 1 => -1 | 2 => 6 | 3 => -1 | 4 => -6 | 5 => 4
  | 6 => 4 | 7 => -6 | 8 => -1 | 9 => 6 | 10 => -1 | _ => -3

def b12 (i : Fin 12) : Int :=
  match i.val with
  | 0 => 1 | 1 => -3 | 2 => 1 | 3 => 6 | 4 => -4 | 5 => -6
  | 6 => 6 | 7 => 4 | 8 => -6 | 9 => -1 | 10 => 3 | _ => -1

def twoSupport (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

theorem twelve_literal_indices :
    (List.finRange 12).map indices12 =
      [2,3,12,18,72,108,432,648,2592,3888,15552,23328] := by decide +kernel

theorem twelve_distinct_positive :
    (∀ i : Fin 12, 0 < indices12 i) ∧
    (∀ i j : Fin 12, indices12 i = indices12 j → i = j) := by decide +kernel

theorem twelve_unknown_cancel :
    ∀ i j : Fin 12, ¬ indices12 i ∣ indices12 j → ¬ indices12 j ∣ indices12 i →
      pairCoefficient a12 b12 i j = 0 := by decide +kernel

theorem twelve_integer_certificate :
    integerCertificate indices12 twoSupport a12 b12 = -4 := by decide +kernel

theorem twelve_trace_identity (C : Fin 12 → Fin 12 → Rat)
    (hs : Symmetric C) (hm : MatchesDivisibility indices12 twoSupport C) :
    quadratic C (fun i => (a12 i : Rat)) + quadratic C (fun i => (b12 i : Rat)) =
      -2 := by
  have h := universal_certificate_identity indices12 twoSupport a12 b12
    twelve_unknown_cancel C hs hm
  rw [twelve_integer_certificate] at h
  simp only [Rat.intCast_neg, Rat.intCast_ofNat] at h
  grind

theorem twelve_no_psd_completion (C : Fin 12 → Fin 12 → Rat)
    (hs : Symmetric C) (hm : MatchesDivisibility indices12 twoSupport C) :
    ¬ PositiveSemidefinite C := by
  intro hp
  have he := twelve_trace_identity C hs hm
  have ha := hp (fun i => (a12 i : Rat))
  have hb := hp (fun i => (b12 i : Rat))
  grind

def indices8 (i : Fin 8) : Nat :=
  match i.val with
  | 0 => 2 | 1 => 3 | 2 => 12 | 3 => 18 | 4 => 72 | 5 => 108 | 6 => 432 | _ => 648

def a8 (i : Fin 8) : Int :=
  match i.val with
  | 0 => 1 | 1 => 0 | 2 => -1 | 3 => -1 | 4 => 0 | 5 => 2 | 6 => 1 | _ => -1

def b8 (i : Fin 8) : Int :=
  match i.val with
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => -1 | 4 => -2 | 5 => 0 | 6 => 1 | _ => 1

def threeSupport (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 then -1 else if q = 6 ∨ q = 9 then 1 else 0

theorem eight_literal_indices :
    (List.finRange 8).map indices8 = [2,3,12,18,72,108,432,648] := by decide +kernel

theorem eight_distinct_positive :
    (∀ i : Fin 8, 0 < indices8 i) ∧
    (∀ i j : Fin 8, indices8 i = indices8 j → i = j) := by decide +kernel

theorem eight_unknown_cancel :
    ∀ i j : Fin 8, ¬ indices8 i ∣ indices8 j → ¬ indices8 j ∣ indices8 i →
      pairCoefficient a8 b8 i j = 0 := by decide +kernel

theorem eight_integer_certificate :
    integerCertificate indices8 threeSupport a8 b8 = -4 := by decide +kernel

theorem eight_trace_identity (C : Fin 8 → Fin 8 → Rat)
    (hs : Symmetric C) (hm : MatchesDivisibility indices8 threeSupport C) :
    quadratic C (fun i => (a8 i : Rat)) + quadratic C (fun i => (b8 i : Rat)) = -2 := by
  have h := universal_certificate_identity indices8 threeSupport a8 b8
    eight_unknown_cancel C hs hm
  rw [eight_integer_certificate] at h
  simp only [Rat.intCast_neg, Rat.intCast_ofNat] at h
  grind

theorem eight_no_psd_completion (C : Fin 8 → Fin 8 → Rat)
    (hs : Symmetric C) (hm : MatchesDivisibility indices8 threeSupport C) :
    ¬ PositiveSemidefinite C := by
  intro hp
  have he := eight_trace_identity C hs hm
  have ha := hp (fun i => (a8 i : Rat))
  have hb := hp (fun i => (b8 i : Rat))
  grind

#print axioms universal_certificate_identity
#print axioms twelve_literal_indices
#print axioms twelve_distinct_positive
#print axioms twelve_unknown_cancel
#print axioms twelve_integer_certificate
#print axioms twelve_trace_identity
#print axioms twelve_no_psd_completion
#print axioms eight_integer_certificate
#print axioms eight_trace_identity
#print axioms eight_no_psd_completion

end DivisibilityCovariance96
