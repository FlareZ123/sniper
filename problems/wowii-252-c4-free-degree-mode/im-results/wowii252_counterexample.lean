import Std
namespace Wowii252
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- The adjacency masks encode the 104 edges of the explicit graph.
def masks : Array Nat := #[
  68719509250, 137441018113, 274942951944, 550764610564, 1107099256864, 2226009673744,
  4443429412992, 8852499087424, 17452498947, 5, 2203318231049, 17,
  33, 5497566528577, 8865888338049, 34368126982, 8796160393226, 18,
  6597103386658, 137589948482, 130, 4536559222796, 4311744788, 17179910180,
  2267747450948, 262276, 1202590908440, 524328, 328, 17179869320,
  2113584, 80, 4195472, 96, 545259936, 67141824,
  83902465, 2621442, 4, 8, 67117072, 17040416,
  2367552, 82048
]
def adj (u v : Fin 44) : Bool := (masks[u.val]!).testBit v.val

def vertices : List (Fin 44) := List.ofFn id

def degree (v : Fin 44) : Nat := vertices.countP (adj v)
def freq (d : Nat) : Nat := vertices.countP (fun v => degree v == d)
def selected : List (Fin 44) := [0,1,2,3,4,5,6,7]

theorem adj_symm : ∀ u v : Fin 44, adj u v = adj v u := by decide
theorem adj_irrefl : ∀ u : Fin 44, adj u u = false := by decide

def common (u v : Fin 44) : Nat := vertices.countP (fun w => adj u w && adj v w)

theorem codegree_le_one : ∀ u v : Fin 44, u ≠ v → common u v ≤ 1 := by decide

theorem tds : ∀ v : Fin 44, selected.any (adj v) = true := by decide
theorem tds_size : selected.length = 8 := by decide

theorem mode_nine : freq 9 = 8 := by decide
theorem all_other_degrees_lower : ∀ d : Fin 44, d.val ≠ 9 → freq d.val < 8 := by decide
theorem degree_bound : ∀ v : Fin 44, degree v < 44 := by decide

theorem unique_mode : ∀ d : Nat, d ≠ 9 → freq d < freq 9 := by
  intro d hd
  rw [mode_nine]
  by_cases h : d < 44
  · exact all_other_degrees_lower ⟨d,h⟩ hd
  · have hz : freq d = 0 := by
      unfold freq
      apply List.countP_eq_zero.mpr
      intro v hv
      have hb := degree_bound v
      simp
      omega
    omega

-- Explicit walks to vertex 0 certify connectivity.
def rootWalks : Array (List (Fin 44)) := #[
  [0], [1,0], [2,9,0], [3,10,0], [4,11,0],
  [5,12,0], [6,13,0], [7,14,0], [8,0], [9,0],
  [10,0], [11,0], [12,0], [13,0], [14,0],
  [15,1,0], [16,1,0], [17,1,0], [18,1,0], [19,1,0],
  [20,1,0], [21,14,0], [22,8,0], [23,13,0], [24,36,0],
  [25,2,9,0], [26,36,0], [27,3,10,0], [28,8,0], [29,3,10,0],
  [30,14,0], [31,4,11,0], [32,10,0], [33,5,12,0], [34,8,0],
  [35,6,13,0], [36,0], [37,1,0], [38,2,9,0], [39,3,10,0],
  [40,13,0], [41,10,0], [42,13,0], [43,14,0]
]
def rootWalk (v : Fin 44) : List (Fin 44) := rootWalks[v.val]!
def validFrom (prev : Option (Fin 44)) : List (Fin 44) → Bool
| [] => true
| a :: l => (match prev with | none => true | some p => adj p a) && validFrom (some a) l

theorem connectivity_witness : ∀ v : Fin 44,
  (rootWalk v).head? = some v ∧ (rootWalk v).getLast? = some 0 ∧ validFrom none (rootWalk v) = true := by decide

#print axioms adj_symm
#print axioms codegree_le_one
#print axioms tds
#print axioms unique_mode
#print axioms connectivity_witness
end Wowii252
