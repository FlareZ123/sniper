import Std
import Init.Grind.Ordered.Ring

-- The two literal 64-term expansions need a larger deterministic elaboration
-- budget than Lean's default; this does not change the proof or kernel checks.
set_option maxHeartbeats 2000000

/-!
A finite, generic ordered-ring obstruction to the multiplicative-covariance
completion in MathOverflow 516934.

The data are the actual eight positive integer indices, with prescribed
doubled covariance c(1)=2, c(4)=-1, c(6)=c(9)=1, and zero otherwise.
Every unspecified ordered entry is an arbitrary element of the coefficient
ring. No symmetry assumption on those free entries is needed for the
certificate. Hence the result in particular excludes symmetric PSD
completions over the real numbers.

The theorem does not formalize probability theory or all-chain positivity.
The exact source bridge is explained in the accompanying correspondence note.
-/

namespace Covariance124

open Lean.Grind

abbrev Mat8 (R : Type u) := Fin 8 → Fin 8 → R
abbrev Vec8 (R : Type u) := Fin 8 → R

def index (i : Fin 8) : Nat :=
  match i.val with
  | 0 => 2
  | 1 => 3
  | 2 => 12
  | 3 => 18
  | 4 => 72
  | 5 => 108
  | 6 => 432
  | _ => 648

def doubledValue (n : Nat) : Int :=
  if n = 1 then 2
  else if n = 4 then -1
  else if n = 6 ∨ n = 9 then 1
  else 0

/-- Only divisibility-comparable pairs receive a prescribed entry. -/
def given (i j : Fin 8) : Option Int :=
  if index i ∣ index j then some (doubledValue (index j / index i))
  else if index j ∣ index i then some (doubledValue (index i / index j))
  else none

/-- Literal table; its correspondence with integer divisibility is proved below. -/
def pattern (i j : Fin 8) : Option Int :=
  match i.val, j.val with
  | 0, 0 => some (2)
  | 0, 1 => none
  | 0, 2 => some (1)
  | 0, 3 => some (1)
  | 0, 4 => some (0)
  | 0, 5 => some (0)
  | 0, 6 => some (0)
  | 0, 7 => some (0)
  | 1, 0 => none
  | 1, 1 => some (2)
  | 1, 2 => some (-1)
  | 1, 3 => some (1)
  | 1, 4 => some (0)
  | 1, 5 => some (0)
  | 1, 6 => some (0)
  | 1, 7 => some (0)
  | 2, 0 => some (1)
  | 2, 1 => some (-1)
  | 2, 2 => some (2)
  | 2, 3 => none
  | 2, 4 => some (1)
  | 2, 5 => some (1)
  | 2, 6 => some (0)
  | 2, 7 => some (0)
  | 3, 0 => some (1)
  | 3, 1 => some (1)
  | 3, 2 => none
  | 3, 3 => some (2)
  | 3, 4 => some (-1)
  | 3, 5 => some (1)
  | 3, 6 => some (0)
  | 3, 7 => some (0)
  | 4, 0 => some (0)
  | 4, 1 => some (0)
  | 4, 2 => some (1)
  | 4, 3 => some (-1)
  | 4, 4 => some (2)
  | 4, 5 => none
  | 4, 6 => some (1)
  | 4, 7 => some (1)
  | 5, 0 => some (0)
  | 5, 1 => some (0)
  | 5, 2 => some (1)
  | 5, 3 => some (1)
  | 5, 4 => none
  | 5, 5 => some (2)
  | 5, 6 => some (-1)
  | 5, 7 => some (1)
  | 6, 0 => some (0)
  | 6, 1 => some (0)
  | 6, 2 => some (0)
  | 6, 3 => some (0)
  | 6, 4 => some (1)
  | 6, 5 => some (-1)
  | 6, 6 => some (2)
  | 6, 7 => none
  | 7, 0 => some (0)
  | 7, 1 => some (0)
  | 7, 2 => some (0)
  | 7, 3 => some (0)
  | 7, 4 => some (1)
  | 7, 5 => some (1)
  | 7, 6 => none
  | 7, 7 => some (2)
  | _, _ => none

theorem indices_positive : ∀ i : Fin 8, 0 < index i := by
  decide

theorem indices_distinct : ∀ i j : Fin 8, index i = index j → i = j := by
  decide

/-- Checks all sixty-four actual divisibility and quotient calculations. -/
theorem literal_pattern : ∀ i j : Fin 8, given i j = pattern i j := by
  decide

/-- The only missing data are the two off-diagonal entries within each level. -/
theorem missing_exact : ∀ i j : Fin 8,
    given i j = none ↔ i.val / 2 = j.val / 2 ∧ i ≠ j := by
  decide

theorem given_symmetric : ∀ i j : Fin 8, given i j = given j i := by
  decide

theorem given_diagonal : ∀ i : Fin 8, given i i = some 2 := by
  decide

section Ring

variable {R : Type u} [CommRing R]

attribute [local instance] Semiring.natCast Ring.intCast

/-- The ordinary finite sum over all eight coordinates, written without Mathlib. -/
def sum8 (f : Vec8 R) : R :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

/-- The full quadratic form, including every ordered pair. -/
def quadratic (C : Mat8 R) (v : Vec8 R) : R :=
  sum8 (fun i => sum8 (fun j => v i * C i j * v j))

def vectorA (i : Fin 8) : R :=
  match i.val with
  | 0 => 1
  | 1 => 0
  | 2 => -1
  | 3 => -1
  | 4 => 0
  | 5 => 2
  | 6 => 1
  | 7 => -1
  | _ => 0

def vectorB (i : Fin 8) : R :=
  match i.val with
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => -1
  | 4 => -2
  | 5 => 0
  | 6 => 1
  | 7 => 1
  | _ => 0

/-- Free ordered entries are retained exactly at the unspecified locations. -/
def completion (free : Mat8 R) : Mat8 R := fun i j =>
  match given i j with
  | some z => (z : R)
  | none => free i j

/-- The arbitrary matrix C agrees with every prescribed literal datum. -/
def Respects (C : Mat8 R) : Prop :=
  ∀ (i j : Fin 8) (z : Int), given i j = some z → C i j = (z : R)

theorem completion_eq (C : Mat8 R) (h : Respects C) :
    completion C = C := by
  funext i j
  cases hval : given i j with
  | none => simp [completion, hval]
  | some z =>
      simpa [completion, hval] using (h i j z hval).symm

/-- First literal form; the only surviving free coefficients are displayed. -/
theorem quadratic_a (free : Mat8 R) :
    quadratic (completion free) vectorA =
      -2 + free 2 3 + free 3 2 - free 6 7 - free 7 6 := by
  simp [quadratic, sum8, completion, literal_pattern, pattern, vectorA,
    Ring.intCast_zero, Ring.intCast_ofNat, Ring.intCast_neg_one] <;> grind

/-- Second literal form has exactly the opposite unspecified contribution. -/
theorem quadratic_b (free : Mat8 R) :
    quadratic (completion free) vectorB =
      -2 - free 2 3 - free 3 2 + free 6 7 + free 7 6 := by
  simp [quadratic, sum8, completion, literal_pattern, pattern, vectorB,
    Ring.intCast_zero, Ring.intCast_ofNat, Ring.intCast_neg_one] <;> grind

/-- Universal polynomial certificate, valid over any commutative ring. -/
theorem certificate_sum (free : Mat8 R) :
    quadratic (completion free) vectorA +
      quadratic (completion free) vectorB = -4 := by
  rw [quadratic_a, quadratic_b]
  grind

theorem respecting_sum (C : Mat8 R) (h : Respects C) :
    quadratic C vectorA + quadratic C vectorB = -4 := by
  have hc := certificate_sum C
  rw [completion_eq C h] at hc
  exact hc

def doubleMatrix (C : Mat8 R) : Mat8 R := fun i j => 2 * C i j

theorem quadratic_double (C : Mat8 R) (v : Vec8 R) :
    quadratic (doubleMatrix C) v = 2 * quadratic C v := by
  simp only [quadratic, sum8, doubleMatrix]
  grind

section Ordered

variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R]
  [OrderedRing R]

/-- Nonnegativity on every vector, with no restriction to the two test vectors. -/
def PSD (C : Mat8 R) : Prop :=
  ∀ v : Vec8 R, 0 ≤ quadratic C v

theorem no_psd_completion (free : Mat8 R) : ¬ PSD (completion free) := by
  intro hp
  have ha := hp vectorA
  have hb := hp vectorB
  have he := certificate_sum free
  grind

theorem no_psd_respecting (C : Mat8 R) (h : Respects C) : ¬ PSD C := by
  intro hp
  have hc : PSD (completion C) := by
    rw [completion_eq C h]
    exact hp
  exact no_psd_completion C hc

theorem psd_double (C : Mat8 R) (h : PSD C) : PSD (doubleMatrix C) := by
  intro v
  rw [quadratic_double]
  have htwo : (0 : R) ≤ 2 := OrderedRing.ofNat_nonneg 2
  exact OrderedRing.mul_nonneg htwo (h v)

/-- Normalized covariance version: data are imposed on twice the entries.
This avoids assuming division, rational casts, or inverses in the abstract ring. -/
theorem no_psd_normalized (C : Mat8 R)
    (h : ∀ (i j : Fin 8) (z : Int),
      given i j = some z → 2 * C i j = (z : R)) :
    ¬ PSD C := by
  intro hp
  have hd : Respects (doubleMatrix C) := by
    intro i j z hz
    exact h i j z hz
  exact no_psd_respecting (doubleMatrix C) hd (psd_double C hp)

end Ordered
end Ring

#print axioms literal_pattern
#print axioms missing_exact
#print axioms certificate_sum
#print axioms no_psd_respecting
#print axioms no_psd_normalized

end Covariance124
