import Std
namespace PartialPetersen81

abbrev V := Fin 10
abbrev W := Fin 9

def petersenEdges : List (V × V) :=
  [(0,1),(0,4),(0,5),(1,2),(1,6),(2,3),(2,7),(3,4),(3,8),
   (4,9),(5,7),(5,8),(6,8),(6,9),(7,9)]

def adj (a b : V) : Bool :=
  petersenEdges.any (fun e => (e.1 == a && e.2 == b) || (e.1 == b && e.2 == a))

def adjCell (a b : W) : Bool := adj ⟨a.val, by omega⟩ ⟨b.val, by omega⟩

def walkOK : List V → Bool
  | [] => true
  | [_] => true
  | a::b::xs => adj a b && walkOK (b::xs)

def closeOK (xs : List V) : Bool :=
  match xs.head?, xs.getLast? with
  | some a, some b => adj a b
  | _, _ => false

def cycleOK (xs : List V) (deleted : V) : Prop :=
  xs.length = 9 ∧ xs.Nodup ∧ deleted ∉ xs ∧ walkOK xs = true ∧ closeOK xs = true

theorem cycle_del9 : cycleOK [0,1,6,8,5,7,2,3,4] 9 := by unfold cycleOK; decide

theorem cycle_del4 : cycleOK [0,1,2,3,8,6,9,7,5] 4 := by unfold cycleOK; decide

theorem cycle_del6 : cycleOK [0,1,2,3,8,5,7,9,4] 6 := by unfold cycleOK; decide

theorem cycle_del7 : cycleOK [0,1,2,3,4,9,6,8,5] 7 := by unfold cycleOK; decide

-- DFS of all simple continuations, with a proof of completeness for actual
-- lists of vertices (not just evaluation of a path-count constant).
def search : Nat → W → W → List W → Bool
  | 0, current, goal, _ => current == goal
  | n+1, current, goal, used =>
    (List.finRange 9).any (fun v => !used.contains v && adjCell current v && search n v goal (v::used))

def GoodRest (current goal : W) (used : List W) : List W → Prop
  | [] => current = goal
  | v::rest => v ∉ used ∧ adjCell current v = true ∧ GoodRest v goal (v::used) rest

theorem search_complete (xs : List W) (current goal : W) (used : List W)
    (h : GoodRest current goal used xs) : search xs.length current goal used = true := by
  induction xs generalizing current used with
  | nil =>
    simp only [GoodRest] at h
    simp [search,h]
  | cons v rest ih =>
    simp only [GoodRest] at h
    simp only [List.length_cons, search, List.any_eq_true]
    refine ⟨v, ?_, ?_⟩
    · simp
    · simp [h.1,h.2.1,ih v (v::used) h.2.2]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem no_port_path_bool :
  search 8 4 6 [4] = false ∧ search 8 6 4 [6] = false ∧
  search 8 4 7 [4] = false ∧ search 8 7 4 [7] = false ∧
  search 8 6 7 [6] = false ∧ search 8 7 6 [7] = false := by decide

def isPort (v : W) : Prop := v = 4 ∨ v = 6 ∨ v = 7

theorem no_spanning_port_path (a b : W) (ha : isPort a) (hb : isPort b) (hne : a ≠ b)
    (rest : List W) (hlen : rest.length = 8) : ¬ GoodRest a b [a] rest := by
  intro h
  have hsearch := search_complete rest a b [a] h
  rw [hlen] at hsearch
  rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;> subst a <;> subst b
  all_goals first | exact hne rfl | simp_all [no_port_path_bool]

-- Local degree excess for a forest with c components and d active ports.
-- The sum of special vertices is at least the absolute excess and has
-- the same parity. The non-Hamiltonian spanning-path exclusion supplies
-- the only extra condition (d=2,c=1).
theorem local_state_lower (d c leaves branches : Nat)
    (hd : 1 ≤ d ∧ d ≤ 3) (hc : 1 ≤ c ∧ c ≤ d)
    (hexcess : branches + 2*c = leaves + d)
    (hpath : d = 2 → c = 1 → 0 < leaves + branches) :
    1 + (if d = 2 then 1 else 0) + (if c = 3 then 2 else 0) ≤ leaves + branches := by
  split <;> split <;> omega

-- An injective assignment of one edge to a bad endpoint on a path
-- cannot use only its internal vertices. This is the parity-exchange
-- pigeonhole, with edge count equal to internal count plus one.
theorem assigned_path_not_all_internal {α : Type} [DecidableEq α]
    (internal assigned : List α) (hn : assigned.Nodup)
    (hsub : assigned ⊆ internal) (hlen : assigned.length = internal.length+1) : False := by
  have h := hn.length_le_of_subset hsub
  omega

-- Exact arithmetic connecting the special-vertex count, terminal deficiency,
-- and the leaf number. H is the skeleton and s/u partition its vertices.
theorem terminal_leaf_identity (s u pairs leaves branches : Nat)
    (hpair : 2*pairs ≤ u)
    (htree : leaves = branches+2)
    (hspecial : leaves+branches = s+(u-2*pairs)) :
    2*leaves + 2*pairs = s+u+2 := by omega

#print axioms cycle_del9
#print axioms cycle_del4
#print axioms cycle_del6
#print axioms cycle_del7
#print axioms search_complete
#print axioms no_port_path_bool
#print axioms no_spanning_port_path
#print axioms local_state_lower
#print axioms assigned_path_not_all_internal
#print axioms terminal_leaf_identity
end PartialPetersen81
