import Std

namespace LiftSpectral66

-- Coefficients of exp(sum_{j>=3} z^j/(2*j)).
def cs : Nat -> List Rat
| 0 => [1]
| j+1 =>
  let l := cs j
  l ++ [((l.take (j-1)).foldl (· + ·) (0 : Rat)) / (2 * ((j+1 : Nat) : Rat))]

def x : Rat := 2 / 3

def deletionMargin : Rat :=
  1 - x - x^3 / 12 -
  6 * ((List.range 8).foldl (fun s i =>
    s + ((cs 20)[2*i+6]?.getD 0) * x^(2*i+3)) 0) -
  6 * x^19 / (1-x^2)

theorem deletion_margin : deletionMargin > 1/100 := by decide +kernel

-- The fixed constant in the spectral transfer: 16^(5/2) = 1024.
theorem coupling_margin : (3/100 : Rat) - 9/1024 > 1/50 := by decide +kernel

theorem spectral_margin : (1/2 : Rat) * (12/25) / 4 = 3/50 := by decide +kernel

#print axioms deletion_margin
#print axioms coupling_margin
#print axioms spectral_margin
end LiftSpectral66
