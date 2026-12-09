import Std

abbrev Vertex := Fin 30

def tail (x : Vertex) : Nat := x.val / 5
def rem (x : Vertex) : Nat := x.val % 5
def head (x : Vertex) : Nat := if rem x < tail x then rem x else rem x + 1

def adjacent (x y : Vertex) : Bool :=
  decide (x ≠ y) &&
    ((tail x == tail y) || (tail x == head y) || (head x == tail y)) &&
    !(tail x == head y && head x == tail y)

def vertices : List Vertex := List.finRange 30

theorem coordinates_valid : ∀ x : Vertex,
    tail x < 6 ∧ head x < 6 ∧ tail x ≠ head x := by decide

theorem coordinates_injective : ∀ x y : Vertex,
    tail x = tail y → head x = head y → x = y := by decide

def color (x : Vertex) : Nat :=
  if tail x = 5 then head x
  else if head x = 5 then tail x
  else (3 * (tail x + head x)) % 5

def orbitCode (x : Vertex) : Nat :=
  if tail x = 5 then 0
  else if head x = 5 then 1
  else (head x + 5 - tail x) % 5 + 1

def inColor (c : Nat) (x : Vertex) : Bool := color x == c
def inOrbit (r : Nat) (x : Vertex) : Bool := orbitCode x == r

def neighborCount (x : Vertex) (p : Vertex → Bool) : Nat :=
  (vertices.filter (fun y => adjacent x y && p y)).length

theorem adjacency_symmetric : ∀ x y : Vertex, adjacent x y = adjacent y x := by decide

theorem degree_twelve : ∀ x : Vertex,
    (vertices.filter (fun y => adjacent x y)).length = 12 := by decide

theorem color_range : ∀ x : Vertex, color x < 5 := by decide

theorem orbit_range : ∀ x : Vertex, orbitCode x < 6 := by decide

theorem color_cell_size : ∀ c : Nat, c < 5 →
    (vertices.filter (inColor c)).length = 6 := by decide

theorem orbit_cell_size : ∀ r : Nat, r < 6 →
    (vertices.filter (inOrbit r)).length = 5 := by decide

theorem cross_intersection_singleton : ∀ c : Fin 5, ∀ r : Fin 6,
    (vertices.filter (fun x => inColor c.val x && inOrbit r.val x)).length = 1 := by decide

theorem color_quotient_counts : ∀ x : Vertex, ∀ c : Fin 5,
    neighborCount x (inColor c.val) = if color x = c.val then 0 else 3 := by decide

theorem color_partition_equitable : ∀ x y : Vertex, color x = color y →
    ∀ c : Nat, c < 5 →
      neighborCount x (inColor c) = neighborCount y (inColor c) := by decide

theorem orbit_partition_equitable : ∀ x y : Vertex, orbitCode x = orbitCode y →
    ∀ r : Nat, r < 6 →
      neighborCount x (inOrbit r) = neighborCount y (inOrbit r) := by decide

#print axioms coordinates_valid
#print axioms coordinates_injective
#print axioms adjacency_symmetric
#print axioms degree_twelve
#print axioms color_quotient_counts
#print axioms color_partition_equitable
#print axioms orbit_partition_equitable
#print axioms cross_intersection_singleton
