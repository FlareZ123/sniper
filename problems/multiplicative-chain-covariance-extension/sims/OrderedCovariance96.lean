import Std

/-!
Literal-index finite covariance obstructions over every linearly ordered
commutative ring, for MO 516934.

No rationality assumption and no field or division operation are used.
Matrices are arbitrary R-valued matrices; the hypotheses constrain only
divisibility-comparable pairs among twelve (or eight) literal integers.
Positive semidefiniteness is nonnegativity of the actual double sum for
every R-valued vector.

The integer tables are kernel-decided.  The universal algebraic identity
is proved over an arbitrary commutative ring; the contradiction uses its
compatible linear order with 0 < 1.  In particular the mathematical result
applies over the reals.  This standalone file does not construct Lean's real
numbers or assert that a particular external Real typeclass instance was
checked.  All-chain positivity is a separate theorem in the manuscript.
-/

namespace OrderedCovariance96

set_option maxRecDepth 100000
set_option maxHeartbeats 0

variable {R : Type} [Lean.Grind.CommRing R]
attribute [local instance] Lean.Grind.Ring.intCast

def sumR {α : Type} : List α → (α → R) → R
  | [], _ => 0
  | i :: is, f => f i + sumR is f

def sumZ {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | i :: is, f => f i + sumZ is f

theorem sumR_congr {α : Type} (is : List α) (f g : α → R)
    (h : ∀ i, f i = g i) : sumR is f = sumR is g := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [sumR, h i, ih]

theorem sumR_add {α : Type} (is : List α) (f g : α → R) :
    sumR is (fun i => f i + g i) = sumR is f + sumR is g := by
  induction is with
  | nil => simp only [sumR]; grind
  | cons i is ih => simp only [sumR, ih]; grind

theorem sumR_mul {α : Type} (is : List α) (c : R) (f : α → R) :
    sumR is (fun i => c * f i) = c * sumR is f := by
  induction is with
  | nil => simp only [sumR]; grind
  | cons i is ih => simp only [sumR, ih]; grind

theorem sumR_intCast {α : Type} (is : List α) (f : α → Int) :
    sumR is (fun i => (f i : R)) = (sumZ is f : R) := by
  induction is with
  | nil => simp only [sumR, sumZ, Lean.Grind.Ring.intCast_zero]
  | cons i is ih => simp only [sumR, sumZ, ih, Lean.Grind.Ring.intCast_add]

def quadratic {n : Nat} (C : Fin n → Fin n → R) (v : Fin n → R) : R :=
  sumR (List.finRange n) (fun i =>
    sumR (List.finRange n) (fun j => v i * v j * C i j))

def PositiveSemidefinite {n : Nat} [LE R] (C : Fin n → Fin n → R) : Prop :=
  ∀ v : Fin n → R, 0 ≤ quadratic C v

def Symmetric {n : Nat} (C : Fin n → Fin n → R) : Prop :=
  ∀ i j, C i j = C j i

def MatchesDivisibility {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (C : Fin n → Fin n → R) : Prop :=
  ∀ i j, indices i ∣ indices j →
    2 * C i j = (profile (indices j / indices i) : R)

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

theorem twice_pair_expansion {n : Nat} (C : Fin n → Fin n → R)
    (a b : Fin n → Int) :
    2 * (quadratic C (fun i => (a i : R)) +
         quadratic C (fun i => (b i : R))) =
      sumR (List.finRange n) (fun i => sumR (List.finRange n) (fun j =>
        2 * ((a i : R) * (a j : R) + (b i : R) * (b j : R)) * C i j)) := by
  unfold quadratic
  rw [← sumR_add, ← sumR_mul]
  apply sumR_congr
  intro i
  rw [← sumR_add, ← sumR_mul]
  apply sumR_congr
  intro j
  grind

theorem prescribed_cell_identity {n : Nat} (indices : Fin n → Nat)
    (profile : Nat → Int) (a b : Fin n → Int)
    (hcancel : ∀ i j, ¬ indices i ∣ indices j → ¬ indices j ∣ indices i →
      pairCoefficient a b i j = 0)
    (C : Fin n → Fin n → R) (hs : Symmetric C)
    (hm : MatchesDivisibility indices profile C) (i j : Fin n) :
    2 * ((a i : R) * (a j : R) + (b i : R) * (b j : R)) * C i j =
      ((pairCoefficient a b i j * doubledTable indices profile i j : Int) : R) := by
  by_cases hij : indices i ∣ indices j
  · have h := hm i j hij
    simp only [doubledTable, if_pos hij, pairCoefficient,
      Lean.Grind.Ring.intCast_mul, Lean.Grind.Ring.intCast_add]
    grind
  · by_cases hji : indices j ∣ indices i
    · have h := hm j i hji
      rw [hs j i] at h
      simp only [doubledTable, if_neg hij, if_pos hji, pairCoefficient,
        Lean.Grind.Ring.intCast_mul, Lean.Grind.Ring.intCast_add]
      grind
    · have h := congrArg (fun z : Int => (z : R)) (hcancel i j hij hji)
      simp only [pairCoefficient, Lean.Grind.Ring.intCast_mul, Lean.Grind.Ring.intCast_add,
        Lean.Grind.Ring.intCast_zero] at h
      simp only [doubledTable, if_neg hij, if_neg hji,
        Int.mul_zero, Lean.Grind.Ring.intCast_zero]
      grind

theorem universal_certificate_identity {n : Nat} (indices : Fin n → Nat)
    (profile : Nat → Int) (a b : Fin n → Int)
    (hcancel : ∀ i j, ¬ indices i ∣ indices j → ¬ indices j ∣ indices i →
      pairCoefficient a b i j = 0)
    (C : Fin n → Fin n → R) (hs : Symmetric C)
    (hm : MatchesDivisibility indices profile C) :
    2 * (quadratic C (fun i => (a i : R)) +
         quadratic C (fun i => (b i : R))) =
      (integerCertificate indices profile a b : R) := by
  rw [twice_pair_expansion]
  calc
    _ = sumR (List.finRange n) (fun i => sumR (List.finRange n) (fun j =>
          ((pairCoefficient a b i j * doubledTable indices profile i j : Int) : R))) := by
      apply sumR_congr
      intro i
      apply sumR_congr
      intro j
      exact prescribed_cell_identity indices profile a b hcancel C hs hm i j
    _ = _ := by simp only [integerCertificate, sumR_intCast]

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

theorem twelve_trace_identity [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] (C : Fin 12 → Fin 12 → R)
    (hs : Symmetric C) (hm : MatchesDivisibility indices12 twoSupport C) :
    quadratic C (fun i => (a12 i : R)) + quadratic C (fun i => (b12 i : R)) =
      -2 := by
  have h := universal_certificate_identity indices12 twoSupport a12 b12
    twelve_unknown_cancel C hs hm
  rw [twelve_integer_certificate] at h
  simp only [Lean.Grind.Ring.intCast_neg, Lean.Grind.Ring.intCast_ofNat] at h
  grind

theorem twelve_no_psd_completion [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] (C : Fin 12 → Fin 12 → R)
    (hs : Symmetric C) (hm : MatchesDivisibility indices12 twoSupport C) :
    ¬ PositiveSemidefinite C := by
  intro hp
  have he := twelve_trace_identity C hs hm
  have ha := hp (fun i => (a12 i : R))
  have hb := hp (fun i => (b12 i : R))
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

theorem eight_trace_identity [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] (C : Fin 8 → Fin 8 → R)
    (hs : Symmetric C) (hm : MatchesDivisibility indices8 threeSupport C) :
    quadratic C (fun i => (a8 i : R)) + quadratic C (fun i => (b8 i : R)) = -2 := by
  have h := universal_certificate_identity indices8 threeSupport a8 b8
    eight_unknown_cancel C hs hm
  rw [eight_integer_certificate] at h
  simp only [Lean.Grind.Ring.intCast_neg, Lean.Grind.Ring.intCast_ofNat] at h
  grind

theorem eight_no_psd_completion [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] (C : Fin 8 → Fin 8 → R)
    (hs : Symmetric C) (hm : MatchesDivisibility indices8 threeSupport C) :
    ¬ PositiveSemidefinite C := by
  intro hp
  have he := eight_trace_identity C hs hm
  have ha := hp (fun i => (a8 i : R))
  have hb := hp (fun i => (b8 i : R))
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

end OrderedCovariance96
