import Std

namespace Cayley1221Problem42

/-- Pascal-recursive binomial coefficient, with zero outside its natural support. -/
def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Finite sum over the indices 0 through n-1. -/
def sumRange : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n + 1, f => sumRange n f + f n

theorem sumRange_congr (n : Nat) (f g : Nat → Nat)
    (h : ∀ i, i < n → f i = g i) :
    sumRange n f = sumRange n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      sumRange (n + 1) f = sumRange n f + f n := rfl
      _ = sumRange n g + g n := by
        rw [ih (fun i hi => h i (by omega)), h n (by omega)]
      _ = sumRange (n + 1) g := rfl

theorem binom_zero_of_gt (n k : Nat) (h : n < k) : binom n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [binom]
      simp [ih k (by omega), ih (k + 1) (by omega)]

/-- The negative-shift binomial coefficient, with the original zero convention. -/
def wNeg (i t : Nat) : Nat :=
  if i ≤ t then binom (2*t - i - 1) (t - 1) else 0

theorem wNeg_zero_of_gt (i t : Nat) (h : t < i) : wNeg i t = 0 := by
  simp [wNeg, Nat.not_le.mpr h]

/-- The positive-shift binomial coefficient. The problem only uses positive t. -/
def wPos (r t : Nat) : Nat :=
  binom (2*t + r - 1) (t - 1)

/-- Sum of the positive shifts 1 through i. -/
def positivePrefix (i t : Nat) : Nat :=
  sumRange i (fun r => wPos (r + 1) t)

/-- Exact split-dependent correction in the first ordinary coefficient. -/
def firstCorrection (a b h : Nat) : Nat :=
  sumRange (h - 1) (fun i =>
    wNeg (i + 1) a * positivePrefix (i + 1) b +
      wNeg (i + 1) b * positivePrefix (i + 1) a)

/-- Exact first ordinary coefficient from the 1221 three-run formula. -/
def firstCoefficient (a b h : Nat) : Int :=
  (binom (2*(a+b)) (a+b) : Int) - (firstCorrection a b h : Int)

/-- The auxiliary all-height injectivity question, modulo reversal of the outer runs. -/
def FirstOrdinarySeparationAt (h : Nat) : Prop :=
  ∀ a b c d : Nat,
    1 ≤ a → a ≤ b → 1 ≤ c → c ≤ d → a+b = c+d → a < c →
      firstCoefficient a b h ≠ firstCoefficient c d h

/-- The unrestricted-height version of the auxiliary first-coefficient question. -/
def FirstOrdinarySeparation : Prop :=
  ∀ h : Nat, 2 ≤ h → FirstOrdinarySeparationAt h

theorem firstCorrection_symmetric (a b h : Nat) :
    firstCorrection a b h = firstCorrection b a h := by
  unfold firstCorrection
  apply sumRange_congr
  intro i hi
  simp [Nat.add_comm, Nat.mul_comm]

theorem firstCoefficient_symmetric (a b h : Nat) :
    firstCoefficient a b h = firstCoefficient b a h := by
  simp [firstCoefficient, firstCorrection_symmetric, Nat.add_comm]

theorem firstCoefficient_eq_iff_correction_eq
    (a b c d h : Nat) (hs : a+b = c+d) :
    firstCoefficient a b h = firstCoefficient c d h ↔
      firstCorrection a b h = firstCorrection c d h := by
  simp [firstCoefficient, hs]
  omega

theorem firstOrdinarySeparationAt_iff_correction_injective (h : Nat) :
    FirstOrdinarySeparationAt h ↔
      ∀ a b c d : Nat,
        1 ≤ a → a ≤ b → 1 ≤ c → c ≤ d → a+b = c+d → a < c →
          firstCorrection a b h ≠ firstCorrection c d h := by
  constructor
  · intro hsep a b c d ha hab hc hcd hs hac hEq
    apply hsep a b c d ha hab hc hcd hs hac
    exact (firstCoefficient_eq_iff_correction_eq a b c d h hs).2 hEq
  · intro hsep a b c d ha hab hc hcd hs hac hEq
    apply hsep a b c d ha hab hc hcd hs hac
    exact (firstCoefficient_eq_iff_correction_eq a b c d h hs).1 hEq

/-- Small literal values from the h=3, s=6 row, independently matching the dossier. -/
example : firstCoefficient 1 5 3 = 574 := by decide
example : firstCoefficient 2 4 3 = 502 := by decide
example : firstCoefficient 3 3 3 = 528 := by decide

#print axioms sumRange_congr
#print axioms binom_zero_of_gt
#print axioms wNeg_zero_of_gt
#print axioms firstCorrection_symmetric
#print axioms firstCoefficient_symmetric
#print axioms firstCoefficient_eq_iff_correction_eq
#print axioms firstOrdinarySeparationAt_iff_correction_injective

end Cayley1221Problem42
