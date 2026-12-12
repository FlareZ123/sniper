import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace LiteralK5

abbrev V := Fin 7
abbrev Graph := V → V → Bool

def vs : List V := List.finRange 7

def edgeList (es : List (V × V)) : Graph := fun u v =>
  es.any (fun (a,b) => (u == a && v == b) || (u == b && v == a))

-- Common cone apex 6. P: triangulated hexagon 0,1,3,5,2,4.
-- N: K4 on 0,1,2,3 plus 0-5-4-3 ear.
def cone (es : List (V × V)) : Graph := edgeList
  (es ++ [(0,6),(1,6),(2,6),(3,6),(4,6),(5,6)])

def P : Graph := cone [(0,1),(1,3),(3,5),(5,2),(2,4),(4,0),(0,3),(3,4),(4,5)]
def N : Graph := cone [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3),(0,5),(5,4),(4,3)]

def simple (G : Graph) : Prop :=
  (∀ v, G v v = false) ∧ (∀ u v, G u v = G v u)

-- This counts ALL vertices at graph distance one and exactly two.
-- The third condition below ensures that no further positive distance occurs.
def deg (G : Graph) (u : V) : Nat := (vs.filter (G u)).length

def atTwo (G : Graph) (u v : V) : Bool :=
  (u != v) && !(G u v) && vs.any (fun w => G u w && G w v)

def dds (G : Graph) (u : V) : Nat × Nat :=
  (deg G u, (vs.filter (atTwo G u)).length)

def diameterTwo (G : Graph) : Prop :=
  ∀ u v, u ≠ v → G u v = true ∨ atTwo G u v = true

-- Explicit vertex bijection, avoiding any reliance on a sorting algorithm.
def phi (v : V) : V := ([1,4,5,0,3,2,6] : List V)[v.val]!

theorem simple_P : simple P := by unfold simple; decide
theorem simple_N : simple N := by unfold simple; decide
theorem diameterTwo_P : diameterTwo P := by unfold diameterTwo; decide
theorem diameterTwo_N : diameterTwo N := by unfold diameterTwo; decide

theorem profiles_P : vs.map (dds P) = [(4,2),(3,3),(3,3),(5,1),(5,1),(4,2),(6,0)] := by decide
theorem profiles_N : vs.map (dds N) = [(5,1),(4,2),(4,2),(5,1),(3,3),(3,3),(6,0)] := by decide
theorem phi_inj : ∀ u v : V, phi u = phi v → u = v := by decide
theorem phi_surj : ∀ v : V, ∃ u : V, phi u = v := by decide
theorem equal_profiles : ∀ u : V, dds P u = dds N (phi u) := by decide

def branches : List V := [0,1,2,3,6]
theorem literal_clique : branches.Nodup ∧ branches.length = 5 ∧
    ∀ u v, u ∈ branches → v ∈ branches → u ≠ v → N u v = true := by decide

-- A route of length <= k in the induced surviving graph, permitting walks.
-- If a walk exists a simple path exists by loop erasure. Start and end are alive.
def reach (G : Graph) (dead : List V) (v w : V) : Nat → Bool
  | 0 => v == w
  | k+1 => (v == w) || vs.any (fun u => !(dead.contains u) && G v u && reach G dead u w k)

-- All 0, 1, 2 vertex deletions; duplicated choices are harmless.
def deletions : List (List V) := [[]] ++ vs.map (fun v => [v]) ++
  vs.flatMap (fun v => vs.map (fun w => [v,w]))

def threeConnectedCheck (G : Graph) : Bool :=
  deletions.all (fun dead => vs.all (fun v => vs.all (fun w =>
    dead.contains v || dead.contains w || reach G dead v w 4)))

-- Instead of trusting a connectivity library, this literal check verifies
-- routes of length at most four after every choice of deleted vertices.
theorem connected_P : threeConnectedCheck P = true := by decide
theorem connected_N : threeConnectedCheck N = true := by decide

#print axioms simple_P
#print axioms simple_N
#print axioms diameterTwo_P
#print axioms diameterTwo_N
#print axioms profiles_P
#print axioms profiles_N
#print axioms phi_inj
#print axioms phi_surj
#print axioms equal_profiles
#print axioms literal_clique
#print axioms connected_P
#print axioms connected_N
end LiteralK5
