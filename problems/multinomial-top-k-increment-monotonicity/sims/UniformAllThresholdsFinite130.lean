import Std

/-!
Literal-norm finite certificate for Agent130's all-threshold theorem with
three equal active categories and rank two.

Scope: exactly the 190 early comparisons with 5 <= r <= 23 and
2*r+2 <= s <= 3*r-3.  This file does not formalize the analytic reduction,
the binomial-median theorem, or arbitrary silent-probability thinning.

The integer numerator sums multinomial word counts over every count triple
and evaluates the literal top-two norm for each of the three extra labels.
All closed computation is requested through the ordinary Lean kernel.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace UniformAllThresholdsFinite130

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

/-- Sum of the two largest of four nonnegative coordinates: maximum pair sum. -/
def topTwo (r x y z : Nat) : Nat :=
  max (r + x) (max (r + y) (max (r + z)
    (max (x + y) (max (x + z) (y + z)))))

def positiveLabels (r x y z : Nat) : Nat :=
  let baseline := topTwo (r + 1) x y z
  (if topTwo r (x + 1) y z = baseline + 1 then 1 else 0) +
  (if topTwo r x (y + 1) z = baseline + 1 then 1 else 0) +
  (if topTwo r x y (z + 1) = baseline + 1 then 1 else 0)

def negativeLabels (r x y z : Nat) : Nat :=
  let baseline := topTwo (r + 1) x y z
  (if baseline = topTwo r (x + 1) y z + 1 then 1 else 0) +
  (if baseline = topTwo r x (y + 1) z + 1 then 1 else 0) +
  (if baseline = topTwo r x y (z + 1) + 1 then 1 else 0)

def wordCount (s x y z : Nat) : Nat :=
  factorial s / (factorial x * factorial y * factorial z)

def sumThrough (n : Nat) (f : Nat → Nat) : Nat :=
  ((List.range (n + 1)).map f).foldl (· + ·) 0

/-- Numerator of A_r(s), with probability denominator 3^(s+1). -/
def positiveMass (r s : Nat) : Nat :=
  sumThrough s fun x =>
    sumThrough (s - x) fun y =>
      let z := s - x - y
      wordCount s x y z * positiveLabels r x y z

/-- Numerator of B_r(s), with probability denominator 3^(s+1). -/
def negativeMass (r s : Nat) : Nat :=
  sumThrough s fun x =>
    sumThrough (s - x) fun y =>
      let z := s - x - y
      wordCount s x y z * negativeLabels r x y z

abbrev PositiveDeterminant (r s : Nat) : Prop :=
  positiveMass r s * negativeMass r (s + 1) <
    positiveMass r (s + 1) * negativeMass r s

/-- The complete finite gap left by the all-threshold analytic argument. -/
theorem finite_early_determinants :
    ∀ r : Fin 24, ∀ s : Fin 67,
      5 ≤ r.val → 2 * r.val + 2 ≤ s.val →
      s.val ≤ 3 * r.val - 3 → PositiveDeterminant r.val s.val := by
  decide +kernel

end UniformAllThresholdsFinite130
