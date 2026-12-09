import Std
/-! Finite and arithmetic core of the sign-even common-row exclusion.
    CP4=DNN4, PSD face descent, and real moment arguments are in the manuscript. -/
namespace SignEvenRowDescent35

theorem terminal_rank_three (z : Nat) (h : 3*(3+1)/2-z <= 3) : 3 <= z := by omega
theorem terminal_rank_four (z : Nat) (h : 4*(4+1)/2-z <= 4) : 6 <= z := by omega
theorem three_edges (z : Nat) (hz : 3 <= z) : 6-z <= 3 := by omega
theorem no_edges (z : Nat) (hz : 6 <= z) : 6-z = 0 := by omega

def edges : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def triangles : List (List Nat) := [[0,1,3],[0,2,4],[1,2,5],[3,4,5]]
def present (mask : Nat) : List Nat := (List.range 6).filter fun i => mask.testBit i
def hasTriangle (mask : Nat) : Bool := triangles.any fun t => t.all fun i => mask.testBit i
-- With at most three edges, any triangle is the entire edge set.
def graphCheck (mask : Nat) : Bool :=
  if (present mask).length <= 3 && hasTriangle mask then
    (present mask).length == 3 && triangles.any (fun t => t == present mask)
  else true

theorem graph_classification : (List.range 64).all graphCheck = true := by decide +kernel

theorem triangle_count : triangles.length = 4 := by decide

-- Collision certificate for three fair binary blocks and one four-point block.
def masks : List Nat := [1,2,3,4,5,6,8,15]
def collisions (i : Nat) : Nat := (masks.filter fun s => s.testBit i).length
def doubleCollisions (i j : Nat) : Nat := (masks.filter fun s => s.testBit i && s.testBit j).length

theorem collision_mass : masks.length = 8 := by decide +kernel
theorem collision_marginals : (List.range 4).map collisions = [4,4,4,2] := by decide +kernel
theorem collision_pairs : ([(0,1),(0,2),(1,2),(0,3),(1,3),(2,3)] : List (Nat × Nat)).map
    (fun p => doubleCollisions p.1 p.2) = [2,2,2,1,1,1] := by decide +kernel
theorem collision_all : doubleCollisions 0 3 = 1 ∧ (masks.filter (· == 15)).length = 1 := by decide +kernel

theorem reserve_factor : 16*1-8 = (8 : Nat) := by decide
theorem two_group_budget : 8+8 = (16 : Nat) := by decide

theorem pair_support_budget (m : Nat) (h : m <= 4) : 2*(m+3) <= 16 := by omega
theorem planar_triangle_budget (m k : Nat) (hm : 1 <= m) (hm' : m <= 4) (hk : k <= 6) :
    k+3*(m-1)+1 <= 16 := by omega
theorem angular_triangle_budget (m : Nat) (hm : m <= 4) : 6+m <= 16 := by omega

end SignEvenRowDescent35
#print axioms SignEvenRowDescent35.terminal_rank_three
#print axioms SignEvenRowDescent35.graph_classification
#print axioms SignEvenRowDescent35.collision_pairs
#print axioms SignEvenRowDescent35.planar_triangle_budget
