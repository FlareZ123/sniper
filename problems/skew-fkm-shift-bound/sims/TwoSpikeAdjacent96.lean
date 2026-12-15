import Lean

namespace TwoSpikeAdjacent96

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def signed (n : Nat) (v : Int) : Int :=
  if n % 2 = 0 then v else -v

def scaledD (p s q a b : Nat) : Nat :=
  let n := p + s + q + 1
  let separate := (fact n / (fact (p + a + 1) * fact (s + b + 1))) *
    (fact (a + 1) * fact (b + 1))
  let joined := (fact n / fact (p + s + a + b + 2)) * fact (a + b + 2)
  separate - joined

def reducedCoefficient (p s q r : Nat) : Int :=
  signed (q - 1)
    ((scaledD p s q r (q - r - 1) : Int)
      - (scaledD p s q r (q - r - 2) : Int)
      - (scaledD p s q (r - 1) (q - r - 1) : Int)
      + (scaledD p s q (r - 1) (q - r - 2) : Int))

def closedMixed (p s q a b : Nat) : Nat :=
  let n := p + s + q + 1
  let P := p + s
  let separate := (fact n / (fact (p + a + 1) * fact (s + b + 1))) *
    (p * s * fact a * fact b)
  let joined := (fact n / fact (P + a + b + 2)) *
    (P * (P + 1) * fact (a + b))
  separate - joined

def closedCoefficient (p s q r : Nat) : Int :=
  signed (q - 1) (closedMixed p s q r (q - r - 1) : Int)

theorem exact_mixed_difference_upto_8 :
    ∀ p ∈ List.range 8, ∀ s ∈ List.range 8,
      ∀ q ∈ List.range 8, ∀ r ∈ List.range q,
        reducedCoefficient (p + 1) (s + 1) (q + 3) (r + 1) =
          closedCoefficient (p + 1) (s + 1) (q + 3) (r + 1) := by
  native_decide

theorem mixed_difference_positive_upto_12 :
    ∀ p ∈ List.range 12, ∀ s ∈ List.range 12,
      ∀ a ∈ List.range 12, ∀ b ∈ List.range 12,
        0 < closedMixed (p + 1) (s + 1) (a + b + 3) (a + 1) (b + 1) := by
  native_decide

end TwoSpikeAdjacent96
