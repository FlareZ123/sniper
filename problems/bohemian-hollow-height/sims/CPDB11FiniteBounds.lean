import Lean

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def choose (n k : Nat) : Nat :=
  if k ≤ n then fact n / (fact k * fact (n - k)) else 0

def sumTo (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | n + 1 => sumTo f n + f (n + 1)

def signBound (n r parity : Nat) : Nat :=
  if r < 2 then 0 else
    sumTo (fun k =>
      if 0 < k ∧ k ≤ r / 2 ∧ k % 2 = parity then
        2 ^ k * choose (r - k - 1) (k - 1) * choose (n - r + k) k
      else 0) (r / 2)

def max2 (a b : Nat) : Nat := if a < b then b else a

def maxThrough (n : Nat) : Nat → Nat
  | 0 => 1
  | r + 1 => max2 (maxThrough n r)
      (if 2 ≤ r + 1 then max2 (signBound n (r + 1) 0) (signBound n (r + 1) 1) else 1)

def maxBound (n : Nat) : Nat := maxThrough n n

example : maxBound 2 = 2 := by decide
example : maxBound 3 = 4 := by decide
example : maxBound 4 = 6 := by decide
example : maxBound 5 = 12 := by decide
example : maxBound 6 = 24 := by decide
example : maxBound 7 = 48 := by decide
example : maxBound 8 = 100 := by decide
example : maxBound 9 = 246 := by decide
example : maxBound 10 = 488 := by decide
example : signBound 6 4 0 = 24 := by decide
example : signBound 6 5 0 = 24 := by decide
example : 40 * 81^5 + 3200 * 81^4 + 2 * 40^6 > 81^6 := by decide
