import Std

namespace LiftCoefficients66

-- c_j counts unoriented cycle collections divided by j!, with cycles >= 3.
def cs : Nat -> List Rat
| 0 => [1]
| j+1 =>
  let l := cs j
  l ++ [((l.take (j-1)).foldl (· + ·) (0 : Rat)) / (2 * ((j+1 : Nat) : Rat))]

def a (l : Nat) : Rat :=
  if l = 4 then 1 else
  ((List.range (l+1)).drop 3).foldl (fun s h =>
    s + (3 * (h-2 : Nat) : Rat) / h * ((cs l)[l-h]?.getD 0)) 0

def x : Rat := 13 / 25

def partialSum : Rat :=
  ((List.range 7).map (fun i => 2*i+1)).foldl
    (fun s t => s + a (t+3) * x^t) 0

def tailBound : Rat := 3 * x^15 * (16 - 15*x) / (1-x)^2

theorem c_initial : cs 6 = [1,0,0,1/6,1/8,1/10,7/72] := by decide +kernel

theorem a_initial : a 3 = 1 ∧ a 4 = 1 ∧ a 6 = 13/6 := by decide +kernel

theorem finite_tail_margin : partialSum + tailBound < 99/100 := by decide +kernel

-- Ratio comparison used to bound the nonnegative convolution.  Clearing
-- denominators, (r-j)/(r-j+h-1) <= r/(r+h-1).
theorem ratio_cross (a j t : Nat) :
  a*(a+j+t) ≤ (a+j)*(a+t) := by
  simp only [Nat.mul_add, Nat.add_mul]
  rw [Nat.mul_comm a j]
  omega

#print axioms c_initial
#print axioms a_initial
#print axioms finite_tail_margin
#print axioms ratio_cross
end LiftCoefficients66
