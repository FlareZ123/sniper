import Std

namespace LeafCells81

-- The actual graph P minus two adjacent vertices, with the two preferred
-- port pairs (0,4) and (2,3).
abbrev V := Fin 8

def cellEdges : List (V × V) :=
  [(0,1),(0,5),(1,2),(1,6),(2,7),(3,5),(3,6),(4,6),(4,7),(5,7)]

def adj (a b : V) : Bool :=
  cellEdges.any (fun e => (e.1 == a && e.2 == b) || (e.1 == b && e.2 == a))

def pathOK : List V → Bool
  | [] => true
  | [_] => true
  | a :: b :: xs => adj a b && pathOK (b :: xs)

def coversOnce (paths : List (List V)) : Prop :=
  paths.flatten.Nodup ∧ ∀ v : V, v ∈ paths.flatten

def preferredA : List V := [0,5,3,6,1,2,7,4]
def preferredB : List V := [2,7,4,6,1,0,5,3]
def splitA : List V := [0,1,6,4]
def splitB : List V := [2,7,5,3]

theorem singleA : pathOK preferredA = true ∧
    preferredA.head? = some 0 ∧ preferredA.getLast? = some 4 ∧
    coversOnce [preferredA] := by unfold coversOnce; decide

theorem singleB : pathOK preferredB = true ∧
    preferredB.head? = some 2 ∧ preferredB.getLast? = some 3 ∧
    coversOnce [preferredB] := by unfold coversOnce; decide

theorem doublePaths : pathOK splitA = true ∧ pathOK splitB = true ∧
    splitA.head? = some 0 ∧ splitA.getLast? = some 4 ∧
    splitB.head? = some 2 ∧ splitB.getLast? = some 3 ∧
    coversOnce [splitA,splitB] := by unfold coversOnce; decide

-- General connected-graph vertex-cover inequality from a spanning-tree
-- two-coloring. Lists represent vertices and edges, so parallel edges and
-- loops are allowed. The output list need not be duplicate-free: its
-- length is an upper bound on the cardinality of its underlying set.

def inside {α : Type} (col : α → Bool) (b : Bool) (e : α × α) : Bool :=
  col e.1 == b && col e.2 == b

def crossing {α : Type} (col : α → Bool) (e : α × α) : Bool :=
  col e.1 != col e.2

def cover {α : Type} (vs : List α) (es : List (α × α)) (col : α → Bool)
    (b : Bool) : List α :=
  vs.filter (fun v => col v == b) ++ (es.filter (inside col (!b))).map Prod.fst

def IsCover {α : Type} (es : List (α × α)) (c : List α) : Prop :=
  ∀ e ∈ es, e.1 ∈ c ∨ e.2 ∈ c

theorem cover_valid {α : Type} (vs : List α) (es : List (α × α))
    (col : α → Bool) (b : Bool)
    (hv : ∀ e ∈ es, e.1 ∈ vs ∧ e.2 ∈ vs) : IsCover es (cover vs es col b) := by
  intro e he
  have h := hv e he
  by_cases h1 : col e.1 = b
  · left
    simp [cover, h.1, h1]
  · by_cases h2 : col e.2 = b
    · right
      simp [cover, h.2, h2]
    · left
      have hx : col e.1 = !b := by cases b <;> cases hh : col e.1 <;> simp_all
      have hy : col e.2 = !b := by cases b <;> cases hh : col e.2 <;> simp_all
      have he' : e ∈ es.filter (inside col (!b)) := by simp [he, inside, hx, hy]
      have hm : e.1 ∈ (es.filter (inside col (!b))).map Prod.fst :=
        List.mem_map.mpr ⟨e, he', rfl⟩
      exact List.mem_append.mpr (Or.inr hm)

theorem vertex_partition {α : Type} (vs : List α) (col : α → Bool) :
    (vs.filter col).length +
    (vs.filter (fun v => !col v)).length = vs.length := by
  induction vs with
  | nil => rfl
  | cons v vs ih => cases h : col v <;> simp [h] at * <;> omega

theorem edge_partition {α : Type} (es : List (α × α)) (col : α → Bool) :
    (es.filter (inside col true)).length + (es.filter (inside col false)).length +
    (es.filter (crossing col)).length = es.length := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    cases h1 : col e.1 <;> cases h2 : col e.2 <;>
      simp [inside, crossing, h1, h2] at * <;> omega

theorem two_cover_sum {α : Type} (vs : List α) (es : List (α × α))
    (col : α → Bool)
    (hc : vs.length ≤ 1 + (es.filter (crossing col)).length) :
    (cover vs es col true).length + (cover vs es col false).length ≤ es.length + 1 := by
  have h1 := vertex_partition vs col
  have h2 := edge_partition es col
  simp [cover]
  change (vs.filter col).length + (es.filter (inside col false)).length +
    ((vs.filter (fun v => !col v)).length + (es.filter (inside col true)).length) ≤ es.length + 1
  omega

theorem small_cover {α : Type} (vs : List α) (es : List (α × α))
    (col : α → Bool)
    (hv : ∀ e ∈ es, e.1 ∈ vs ∧ e.2 ∈ vs)
    (hc : vs.length ≤ 1 + (es.filter (crossing col)).length) :
    ∃ c : List α, IsCover es c ∧ 2 * c.length ≤ es.length + 1 := by
  have hs := two_cover_sum vs es col hc
  by_cases h : 2 * (cover vs es col true).length ≤ es.length + 1
  · exact ⟨cover vs es col true, cover_valid vs es col true hv, h⟩
  · refine ⟨cover vs es col false, cover_valid vs es col false hv, ?_⟩
    omega

-- For k cells, an upper bound of max(2, floor((k+1)/2)) leaves implies
-- the exact Chu--Fujita integer target whenever 8*k >= 10.
theorem rounding (k leaves : Nat) (hk : k ≥ 2)
    (hl : leaves ≤ max 2 ((k+1)/2)) :
    leaves ≤ (k+2)/2 := by omega

theorem matching_target (k leaves : Nat) (hk : k ≥ 2)
    (hl : leaves ≤ max 2 ((k+1)/2)) :
    8*k/2 + 1 - leaves ≥ (7*(8*k)+8)/16 := by
  have h := rounding k leaves hk hl
  omega

#print axioms singleA
#print axioms singleB
#print axioms doublePaths
#print axioms small_cover
#print axioms matching_target
end LeafCells81
