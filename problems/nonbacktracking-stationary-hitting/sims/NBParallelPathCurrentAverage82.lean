import Lean
namespace ParallelPathCurrentAverage82

def parallelMoment (r : Nat) (s totalLength q : Rat) : Rat :=
  totalLength / 6 + ((r : Rat) - 2 + 6 * q) / (6 * s)

def normalizedMoment (r : Nat) (s totalLength q : Rat) : Rat :=
  (1 : Rat) / 6 + ((r : Rat) - 2 + 6 * q) / (6 * s * totalLength)

def correctionNumerator (r q : Nat) : Nat := r - 2 + 6 * q

theorem correctionNumerator_nonneg (r q : Nat) :
    0 <= correctionNumerator r q := by
  exact Nat.zero_le _

-- Two equal-length parallel paths with Q=0 attain the lower-bound equality.
example : parallelMoment 2 2 2 0 = (1 : Rat) / 3 := by decide
example : normalizedMoment 2 2 2 0 = (1 : Rat) / 6 := by decide

-- Three equal-length parallel paths with Q=1/4 give the exact value 23/108.
example : parallelMoment 3 3 3 ((1 : Rat) / 4) = (23 : Rat) / 36 := by decide
example : normalizedMoment 3 3 3 ((1 : Rat) / 4) = (23 : Rat) / 108 := by decide
example : (23 : Rat) / 108 > (1 : Rat) / 6 := by decide

-- K5: alternative resistance 2/3 and effective resistance 2/5 of an edge length.
example : (1 : Rat) / (3 / 2) = (2 : Rat) / 3 := by decide
example : (1 : Rat) / (1 + (3 : Rat) / 2) = (2 : Rat) / 5 := by decide

def k5EdgeAntiderivative (s : Rat) : Rat :=
  (4 * s + 9 * s ^ 2 / 2 - 3 * s ^ 3) / 25

example : k5EdgeAntiderivative 1 - k5EdgeAntiderivative 0 =
    (11 : Rat) / 50 := by decide
example : (11 : Rat) / 50 > (1 : Rat) / 6 := by decide

-- Global K5 average from T=10L, D=56L/25, and R_nu=L/5.
example :
    (1 : Rat) / 6 + ((56 : Rat) / 25) / (6 * 10) +
      ((1 : Rat) / 5) / (2 * 10) = (107 : Rat) / 500 := by decide
example : (107 : Rat) / 500 > (1 : Rat) / 6 := by decide

-- Exact score of the six-vertex K5 core with one edge subdivided at the root.
def k5CoreScore : Rat := 2 * ((31 : Rat) / 104) + 3 * ((91 : Rat) / 680)
example : k5CoreScore = (8819 : Rat) / 8840 := by decide

-- The exact H_(8,2) cap score from the existing variational formula.
def a82 : Rat := (1393 : Rat) / 3224
def k5CompletedCapScore : Rat := k5CoreScore + 10 * a82
example : k5CompletedCapScore = (1457439 : Rat) / 274040 := by decide

-- Candidate bound for a 96-vertex degree-eight 1-cap: 95*c_8 + M_1.
def c8 : Rat := (1156379 : Rat) / 17539800
def m1 : Rat := -((6129403 : Rat) / 38002900)
def k5CompletedCapBound : Rat := 95 * c8 + m1
example : k5CompletedCapScore < k5CompletedCapBound := by decide
example : k5CompletedCapScore / 96 < c8 := by decide

end ParallelPathCurrentAverage82
