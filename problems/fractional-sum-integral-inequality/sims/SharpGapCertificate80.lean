import Std
import Init.Data.Rat

/-!
Exact rational certificate for SharpGap.md and SharpGapCertificate.py.

Scope: rational square enclosures, the thirteen finite endpoint upper
bounds, and the rational constants in the tail and pi estimates.
This file does NOT formalize differentiation, integration, or the analytic
reduction of the original inequality to these arithmetic statements.

All arithmetic uses Lean's standard reduced rational type Rat.  All closed
arithmetic proofs use `decide +kernel`, so their decision procedures are
reduced and checked by the ordinary Lean kernel.  Kernel reduction unfolds
the standard Rat arithmetic definitions marked irreducible to the elaborator.  No native_decide, custom axioms, or admitted proofs.
-/

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace SharpGapCertificate80

def lowerNumerator : Nat → Nat
  | 0 => 0
  | 1 => 1000000
  | 2 => 1414213
  | 3 => 1732050
  | 4 => 2000000
  | 5 => 2236067
  | 6 => 2449489
  | 7 => 2645751
  | 8 => 2828427
  | 9 => 3000000
  | 10 => 3162277
  | 11 => 3316624
  | 12 => 3464101
  | 13 => 3605551
  | 14 => 3741657
  | 15 => 3872983
  | 16 => 4000000
  | _ => 0

def upperNumerator (k : Nat) : Nat :=
  if k = 0 ∨ k = 1 ∨ k = 4 ∨ k = 9 ∨ k = 16 then
    lowerNumerator k
  else lowerNumerator k + 1

def lo (k : Nat) : Rat := (lowerNumerator k : Rat) / 1000000
def hi (k : Nat) : Rat := (upperNumerator k : Rat) / 1000000

theorem square_enclosures_fin : ∀ k : Fin 17,
    0 ≤ lo k.val ∧ lo k.val ≤ hi k.val ∧
    lo k.val ^ (2 : Nat) ≤ (k.val : Rat) ∧
    (k.val : Rat) ≤ hi k.val ^ (2 : Nat) := by
  decide +kernel

theorem square_enclosures (k : Nat) (hk : k ≤ 16) :
    0 ≤ lo k ∧ lo k ≤ hi k ∧
    lo k ^ (2 : Nat) ≤ (k : Rat) ∧
    (k : Rat) ≤ hi k ^ (2 : Nat) :=
  square_enclosures_fin ⟨k, by omega⟩

def cDenominator (m : Nat) : Rat :=
  2 * (m : Rat) * lo m * lo (m + 1) * (lo m + lo (m + 1))

def cUpper (m : Nat) : Rat := 1 / cDenominator m

def integralUpper (k : Nat) : Rat :=
  (4 / 3 : Rat) *
    (((4 : Rat) * (k : Rat) - 3) * hi k -
     ((4 : Rat) * (k : Rat) - 1) * lo (k - 1))

def meanLower (k : Nat) : Rat :=
  if k = 1 then 4 / 5 else 1 / 2

def endpointTerm (n m : Nat) : Rat :=
  cUpper m * integralUpper (n - m) *
    (1 - meanLower (n - m) / ((m : Rat) + 1))

/-- Sum of endpointTerm n m for m = 1,...,M. -/
def endpointSum (n : Nat) : Nat → Rat
  | 0 => 0
  | M + 1 => endpointSum n M + endpointTerm n (M + 1)

def endpointUpper (n : Nat) : Rat :=
  (n : Rat) * hi n * endpointSum n (n - 1)

def finiteTarget (n : Nat) : Rat :=
  if n = 3 then 11 / 50 else if n = 4 then 17 / 100 else 7 / 50

theorem input_positivity :
    (∀ m : Fin 15, 0 < cDenominator (m.val + 1)) ∧
    (∀ k : Fin 15, 0 < integralUpper (k.val + 1)) := by
  decide +kernel

/-- Every one of the thirteen finite bounds used by the analytic proof. -/
theorem finite_upper_bounds (n : Nat) (hn : 3 ≤ n) (hn' : n ≤ 15) :
    endpointUpper n < finiteTarget n := by
  have h : n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨
      n = 9 ∨ n = 10 ∨ n = 11 ∨ n = 12 ∨ n = 13 ∨ n = 14 ∨ n = 15 := by
    omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl
  all_goals decide +kernel

theorem small_endpoint_lower_bounds :
    (11 / 10 : Rat) < 6 - 2 * hi 6 ∧
    (107 / 100 : Rat) < 8 - 4 * hi 3 := by
  decide +kernel

def coefficientTailUpper : Rat := (13 / 300 : Rat) / lo 5

theorem coefficient_tail_constants :
    cUpper 2 < (649 / 20000 : Rat) ∧
    cUpper 3 < (129 / 10000 : Rat) ∧
    cUpper 4 < (33 / 5000 : Rat) ∧
    coefficientTailUpper < (97 / 5000 : Rat) ∧
    (649 / 20000 + 129 / 10000 + 33 / 5000 + 97 / 5000 : Rat) =
      1427 / 20000 ∧
    (1427 / 20000 : Rat) < 1 / 14 := by
  decide +kernel

def largePieceOne : Rat := cUpper 1 / 6 * (8 / 7) * hi 8 / lo 7
def largePieceTwo : Rat := (1 / 84) * (16 / 7) * hi 16 / lo 7
def largePieceThree : Rat := (64 / 675) / lo 15
def largePieceFour : Rat := hi 2 / 32

theorem large_endpoint_constants :
    largePieceOne < (3 / 100 : Rat) ∧
    largePieceTwo < (103 / 2500 : Rat) ∧
    largePieceThree < (49 / 2000 : Rat) ∧
    largePieceFour < (221 / 5000 : Rat) ∧
    (3 / 100 + 103 / 2500 + 49 / 2000 + 221 / 5000 : Rat) =
      1399 / 10000 ∧
    (1399 / 10000 : Rat) < 7 / 50 := by
  decide +kernel

def atanLower (x : Rat) : Rat :=
  x - x ^ (3 : Nat) / 3 + x ^ (5 : Nat) / 5 - x ^ (7 : Nat) / 7

def piLower : Rat := 4 * (atanLower (1 / 2) + atanLower (1 / 3))

/-- The rational expression is checked; its analytic relation to pi is not. -/
theorem pi_rational_bound :
    piLower = (1538665 / 489888 : Rat) ∧ (157 / 50 : Rat) < piLower := by
  decide +kernel

theorem auxiliary_constants :
    (2 : Rat) < (3 / 2 : Rat) ^ (2 : Nat) ∧
    (3 / 2 - (32 / 75) * (3 / 2) : Rat) = 43 / 50 ∧
    (5 / 2 : Rat) < 1 + 1 + 1 / 2 + 1 / 6 := by
  decide +kernel

end SharpGapCertificate80
