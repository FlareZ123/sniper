import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace SevaPaley17

def maxEdges : Array Nat := #[0,0,1,3,5,8,11,14,18]
def adj (i j : Nat) : Bool := [1,2,4,8,9,13,15,16].contains ((j+17-i)%17)
def paleyMask (j : Nat) : Nat := ((List.range j).filter (fun i => adj i j)).foldl (fun x i => x+2^i) 0
def masks : Array Nat := #[0,1,3,6,13,26,52,104,209,419,838,1676,3352,6705,13410,26821,53643]
theorem masks_ok : (List.range 17).map paleyMask = masks.toList := by decide

def pop : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, x => x%2+pop k (x/2)

def sizeAndEdges (mask : Nat) : Nat × Nat :=
  (pop 17 mask, (List.range 17).foldl (fun e j => if mask.testBit j then e+pop j (mask &&& masks[j]!) else e) 0)

-- All nonempty subsets with an edge translate and square-scale to contain 0,1.
-- At a leaf the running counters are the size and number of edges. When size
-- reaches 8 there is no need to test any strict extension for the stated table.
def dfs : Nat → Nat → Nat → Nat → Bool
  | 0, _, n, e => e <= maxEdges[n]!
  | fuel+1, mask, n, e =>
    if n >= 8 then e <= maxEdges[n]!
    else
      let j := 16-fuel
      dfs fuel mask n e &&
      dfs fuel (mask+2^j) (n+1) (e+pop j (mask &&& masks[j]!))

-- 32 possibilities for bits 2,...,6, then a depth-10 exhaustive search.
def blockCheck (block : Nat) : Bool :=
  let mask := 4*block+3
  let (n,e) := sizeAndEdges mask
  dfs 10 mask n e

theorem block0 : blockCheck 0 = true := by decide
theorem block1 : blockCheck 1 = true := by decide
theorem block2 : blockCheck 2 = true := by decide
theorem block3 : blockCheck 3 = true := by decide
theorem block4 : blockCheck 4 = true := by decide
theorem block5 : blockCheck 5 = true := by decide
theorem block6 : blockCheck 6 = true := by decide
theorem block7 : blockCheck 7 = true := by decide
theorem block8 : blockCheck 8 = true := by decide
theorem block9 : blockCheck 9 = true := by decide
theorem block10 : blockCheck 10 = true := by decide
theorem block11 : blockCheck 11 = true := by decide
theorem block12 : blockCheck 12 = true := by decide
theorem block13 : blockCheck 13 = true := by decide
theorem block14 : blockCheck 14 = true := by decide
theorem block15 : blockCheck 15 = true := by decide
theorem block16 : blockCheck 16 = true := by decide
theorem block17 : blockCheck 17 = true := by decide
theorem block18 : blockCheck 18 = true := by decide
theorem block19 : blockCheck 19 = true := by decide
theorem block20 : blockCheck 20 = true := by decide
theorem block21 : blockCheck 21 = true := by decide
theorem block22 : blockCheck 22 = true := by decide
theorem block23 : blockCheck 23 = true := by decide
theorem block24 : blockCheck 24 = true := by decide
theorem block25 : blockCheck 25 = true := by decide
theorem block26 : blockCheck 26 = true := by decide
theorem block27 : blockCheck 27 = true := by decide
theorem block28 : blockCheck 28 = true := by decide
theorem block29 : blockCheck 29 = true := by decide
theorem block30 : blockCheck 30 = true := by decide
theorem block31 : blockCheck 31 = true := by decide

theorem full_check : (List.range 32).all blockCheck = true := by
  simp only [show List.range 32 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31] from by decide, List.all_cons, List.all_nil, block0, block1, block2, block3, block4, block5, block6, block7, block8, block9, block10, block11, block12, block13, block14, block15, block16, block17, block18, block19, block20, block21, block22, block23, block24, block25, block26, block27, block28, block29, block30, block31, Bool.true_and]
#print axioms masks_ok
#print axioms full_check
end SevaPaley17
