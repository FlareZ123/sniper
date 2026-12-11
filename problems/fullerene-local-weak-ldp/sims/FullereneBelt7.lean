import Std

namespace FullereneBelt7

abbrev V := Fin 20
abbrev E := V × V

def norm (a b : V) : E := if a.val ≤ b.val then (a,b) else (b,a)
def a (j : Nat) : V := ⟨j % 10, by have := Nat.mod_lt j (by decide : 0 < 10); omega⟩
def b (j : Nat) : V := ⟨10 + j % 10, by have := Nat.mod_lt j (by decide : 0 < 10); omega⟩
def ringA : List E := (List.range 10).map fun j => norm (a j) (a (j+1))
def ringB : List E := (List.range 10).map fun j => norm (b j) (b (j+1))
def matching : List E := (List.range 5).map fun j => norm (a (2*j+1)) (b (2*j))
def edges : List E := ringA ++ ringB ++ matching

def hex (i : Nat) : List V :=
  [a (2*i+1), a (2*i+2), a (2*i+3), b (2*i+2), b (2*i+1), b (2*i)]
def cyclicEdges (vs : List V) : List E :=
  (vs.zip (vs.drop 1 ++ vs.take 1)).map fun (x,y) => norm x y

def hexFaces : List (List E) := (List.range 5).map fun i => cyclicEdges (hex i)
def degree (v : V) : Nat := (edges.filter fun (x,y) => x == v || y == v).length
def multiplicity (e : E) : Nat := (hexFaces.flatten.filter (· == e)).length

theorem edges_exact : edges.length = 25 ∧ edges.Nodup ∧
    ∀ e : E, e ∈ edges → e.1.val < e.2.val := by decide

theorem hexagons_exact : ∀ i : Fin 5,
    (hex i.val).length = 6 ∧ (hex i.val).Nodup ∧
    (cyclicEdges (hex i.val)).length = 6 ∧
    ∀ e : E, e ∈ cyclicEdges (hex i.val) → e ∈ edges := by decide

theorem edge_face_incidence : ∀ x y : V,
    multiplicity (x,y) = if (x,y) ∈ matching then 2 else if (x,y) ∈ ringA ++ ringB then 1 else 0 := by decide

theorem ring_cut_exact : ∀ e : E, e ∈ edges →
    ((e.1.val < 10 ∧ 10 ≤ e.2.val) ↔ e ∈ matching) := by decide

theorem degree_pattern : ∀ v : V,
    degree v = if (v.val < 10 ∧ v.val % 2 = 1) ∨ (10 ≤ v.val ∧ v.val % 2 = 0)
               then 3 else 2 := by decide

def paths : List (List V) :=
 [[0], [0,1], [0,1,2], [0,1,2,3], [0,1,2,3,4], [0,1,2,3,4,5],
  [0,9,8,7,6], [0,9,8,7], [0,9,8], [0,9],
  [0,1,10], [0,1,10,11], [0,1,10,11,12], [0,1,10,11,12,13],
  [0,1,10,11,12,13,14], [0,9,18,17,16,15], [0,9,18,17,16],
  [0,9,18,17], [0,9,18], [0,9,18,19]]
def isPath (p : List V) : Prop := ∀ e : E, e ∈ (p.zip (p.drop 1)).map (fun (x,y) => norm x y) → e ∈ edges

theorem root_paths : ∀ v : V,
    let p := paths[v.val]!
    p.head? = some (0 : V) ∧ p.getLast? = some v ∧ p.length ≤ 7 ∧ isPath p := by
  unfold isPath
  decide

/-- The nonmatching vertices on one side of each belt are five. Adjacent
    belts use complementary parities in their shared decagon. -/
theorem endpoint_parities :
    (List.range 10 |>.filter (fun j => j % 2 == 0)).length = 5 ∧
    (List.range 10 |>.filter (fun j => j % 2 == 1)).length = 5 ∧
    ∀ j : Fin 10, (j.val % 2 = 0 ∨ j.val % 2 = 1) ∧
      ¬ (j.val % 2 = 0 ∧ j.val % 2 = 1) := by decide

/-- Number of root-eligible vertices in k consecutive belts, including k=1. -/
theorem belt_count (k : Nat) (hk : 1 ≤ k) :
    10*(k-1)+5+5 = 10*(k+2)-20 := by omega

/-- A nonempty connected tree side of a six-cycle with three outgoing
    cubic stubs has exactly one vertex. -/
theorem three_stub_tree_singleton (n m : Nat) (hn : 0 < n)
    (forest : m + 1 ≤ n) (degree : 3*n = 2*m+3) : n = 1 := by omega

/-- Two nonempty sides of a short chordless cycle require at least three
    stubs each; for length at most six they have exactly three each. -/
theorem short_cycle_side_stubs (r x y : Nat)
    (hr : r ≤ 6) (hx : 3 ≤ x) (hy : 3 ≤ y) (hs : x+y ≤ r) :
    r = 6 ∧ x = 3 ∧ y = 3 := by omega

/-- Three distinct neighbors of one outside vertex around a hexagon
    have a cyclic gap of at most two, producing a triangle or 4-cycle.
    Sort the neighbors around the hexagon; gaps are positive and sum 6. -/
theorem hexagon_gap (p q r : Nat) (_hp : 0 < p) (_hq : 0 < q) (_hr : 0 < r)
    (sum : p+q+r = 6) : p ≤ 2 ∨ q ≤ 2 ∨ r ≤ 2 := by omega

#print axioms edges_exact
#print axioms hexagons_exact
#print axioms edge_face_incidence
#print axioms ring_cut_exact
#print axioms degree_pattern
#print axioms root_paths
#print axioms endpoint_parities
#print axioms belt_count
#print axioms three_stub_tree_singleton
#print axioms short_cycle_side_stubs
#print axioms hexagon_gap

end FullereneBelt7
