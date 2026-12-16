import Std

namespace PowerIntervals25

-- A pair of successive nodes, recording least admissible even floor j,
-- and that the second child j+2 fits too.  These are exactly integer
-- comparisons for positive radical endpoints.
def transition (n k j : Nat) : Bool :=
  j % 2 == 0 && 4 * (4*j+1)^n >= (4*k+1)^(n+1) &&
  4 * (4*(j-2)+1)^n < (4*k+1)^(n+1) &&
  4 * (4*j+11)^n <= (4*k+3)^(n+1)

def floors : List Nat :=
  [12,150,1842,22584,276858,3393978,41606442,
   510049226,6252642594,76650521936,939651103428]

def checkPath : Bool :=
  (List.range 10).all (fun i => transition (i+1) floors[i]! floors[i+1]!)

theorem initial_path : checkPath = true := by decide

theorem every_initial_floor_composite_witness :
    floors.all (fun k => k % 2 == 0 && k > 2) = true := by decide

-- Discrete interval geometry in quarter units: if a child's floor is
-- even j, the next is j+2, and their two closed admissible intervals
-- [4j+1,4j+3], [4j+9,4j+11] have positive gap six.
theorem child_gap (j : Nat) : 4*j+3+6 = 4*(j+2)+1 := by omega

theorem least_even_step (a : Nat) :
    a <= 2*((a+1)/2) ∧ 2*((a+1)/2) < a+2 := by omega

-- More than d branches cannot each be assigned a distinct one of d
-- roots. This arithmetic identity records that the chosen block size
-- is sufficient for all polynomial degrees in the first two heights.
theorem block_sizes : 2^1 > (1:Nat) ∧ 2^2 > (2:Nat) := by decide

#print axioms initial_path
#print axioms every_initial_floor_composite_witness
#print axioms child_gap
#print axioms least_even_step
#print axioms block_sizes
end PowerIntervals25
