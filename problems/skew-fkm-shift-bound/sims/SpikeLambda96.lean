import Lean

namespace SpikeLambda96

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def signed (n v : Nat) : Int :=
  if n % 2 = 0 then (v : Int) else -(v : Int)

def sumInt : List Int → Int
  | [] => 0
  | x :: xs => x + sumInt xs

def cutCoefficient (p q r : Nat) : Int :=
  sumInt ((List.range (r + 1)).flatMap fun a =>
    (List.range (q - r + 1)).map fun b =>
      if r - a ≤ 1 ∧ q - r - b ≤ 1 then
        signed (a + b) ((fact (p + q + 1) /
          fact (p + a + b + 1)) * fact (a + b + 1))
      else 0)

def closedFormula (p q r : Nat) : Int :=
  if r = 0 ∨ r = q then
    signed (q - 1) (p * fact q)
  else
    signed q (p * (p + 1) * fact (q - 1))

theorem exact_spike_formula_upto_20 :
    ∀ p ∈ List.range 20, ∀ q ∈ List.range 20,
      ∀ r ∈ List.range (q + 1),
        cutCoefficient (p + 1) (q + 1) r =
          closedFormula (p + 1) (q + 1) r := by
  native_decide

end SpikeLambda96
