import Std

namespace RankFiveSpatial96

-- A nonzero binary linear functional on V4 cannot be invariant under
-- the cyclic permutation of its three nonzero elements.
def bitDot (f v : Nat) : Nat := ((f % 2)*(v % 2) + (f/2 % 2)*(v/2 % 2)) % 2

def cycleV : Nat → Nat
  | 0 => 0
  | 1 => 2
  | 2 => 3
  | _ => 1

theorem noInvariantFunctional :
  (List.range 4).all (fun f =>
    !(List.range 4).all (fun v => bitDot f v == bitDot f (cycleV v)) || f == 0) = true := by decide

-- A5 harmonic-quadratic character on the five rotation conjugacy classes.
def char5 : List Int := [5,1,-1,0,0]
def classSizes : List Int := [1,15,20,12,12]

theorem norm5 : (List.zipWith (fun n c => n*c*c) classSizes char5).sum = 60 := by decide
theorem characterDimensions : (1:Nat)^2+3^2+3^2+4^2+5^2=60 := by decide

-- On unordered pairs of five letters, J1=one-overlap and J2=disjoint
-- have spectra on constants, the centered letter span, and its complement.
def j1 : List Int := [6,1,-2]
def j2 : List Int := [3,-2,1]

theorem johnsonComplement : List.zipWith (· + ·) j1 j2 = [9,-1,-1] := by decide
theorem johnsonTrace : (List.zipWith (· * ·) [1,4,5] j1).sum=0 ∧
    (List.zipWith (· * ·) [1,4,5] j2).sum=0 := by decide

#print axioms noInvariantFunctional
#print axioms norm5
#print axioms characterDimensions
#print axioms johnsonComplement
#print axioms johnsonTrace
end RankFiveSpatial96
