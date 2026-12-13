import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ForestRatio

def coeff (fs : List Nat) (n : Nat) : Nat := (fs[n]?).getD 0

def sumRange (n : Nat) (f : Nat → Nat) : Nat :=
  (List.range n).foldl (fun s i => s + f i) 0

def tripleCoeff (fs : List Nat) (k : Nat) : Nat :=
  sumRange (k + 1) (fun a =>
    sumRange (k - a + 1) (fun b =>
      coeff fs a * coeff fs b * coeff fs (k - a - b)))

def pairCoeff (fs : List Nat) (k : Nat) : Nat :=
  sumRange (k + 1) (fun b =>
    if 2 * b ≤ k then coeff fs (k - 2 * b) * coeff fs b else 0)

def thirdCycleCoeff (fs : List Nat) (k : Nat) : Nat :=
  if k % 3 = 0 then coeff fs (k / 3) else 0

/-- The coefficient of x^n in x/6*(F(x)^3+3F(x)F(x^2)+2F(x^3)). -/
def treeCoeff (fs : List Nat) (n : Nat) : Nat :=
  if n = 0 then 0 else
    (tripleCoeff fs (n - 1) + 3 * pairCoeff fs (n - 1) +
      2 * thirdCycleCoeff fs (n - 1)) / 6

/-- Sum_{d|n} d*t_d, with t_d computed from the already available forest prefix. -/
def divisorSum (fs : List Nat) (n : Nat) : Nat :=
  sumRange (n + 1) (fun d =>
    if d > 0 && n % d = 0 then d * treeCoeff fs d else 0)

/-- Euler-transform recurrence for the next forest coefficient. -/
def nextForest (fs : List Nat) : Nat :=
  let n := fs.length
  if n = 0 then 0 else
    (sumRange (n + 1) (fun j =>
      if j > 0 then divisorSum fs j * coeff fs (n - j) else 0)) / n

/-- Build f_0,...,f_n by the exact cycle-index and Euler-transform recurrences. -/
def build : Nat → List Nat
  | 0 => [1]
  | n + 1 =>
      let fs := build n
      fs ++ [nextForest fs]

def f11 : Nat := coeff (build 11) 11
def t12 : Nat := treeCoeff (build 11) 12

theorem exact_f11 : f11 = 61403 := by decide
theorem exact_t12 : t12 = 123998 := by decide
theorem lower_bound_at_12 : 2 * f11 < t12 := by decide

end ForestRatio

#print axioms ForestRatio.exact_f11
#print axioms ForestRatio.exact_t12
#print axioms ForestRatio.lower_bound_at_12
