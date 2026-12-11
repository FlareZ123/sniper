import Lean
namespace ParallelPathCurrentAverage82

def parallelMoment (r : Nat) (s totalLength q : Rat) : Rat :=
  totalLength / 6 + ((r : Rat) - 2 + 6 * q) / (6 * s)

def normalizedMoment (r : Nat) (s t q : Rat) : Rat :=
  (1 : Rat) / 6 + ((r : Rat) - 2 + 6 * q) / (6 * s * t)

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

end ParallelPathCurrentAverage82
