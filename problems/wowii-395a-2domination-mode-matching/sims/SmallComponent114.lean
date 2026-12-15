/-- The 66-case local lemma used in the one-leaf exclusion for WOWII 395a.
    Vertex 0 is the exceptional degree-two vertex, with fixed neighbours 1,2.
    Other vertices have external selected-neighbour credit max(0,3-degree). -/

def edgeIndex (i j : Nat) : Nat :=
  if i == 1 && j == 2 then 0 else
  if i == 1 && j == 3 then 1 else
  if i == 1 && j == 4 then 2 else
  if i == 2 && j == 3 then 3 else
  if i == 2 && j == 4 then 4 else 5

def adj5 (m : Fin 64) (i j : Nat) : Bool :=
  if i == j then false else
  if (i == 0 && (j == 1 || j == 2)) || (j == 0 && (i == 1 || i == 2)) then true
  else if i >= 1 && j >= 1 then Nat.testBit m.val (edgeIndex (min i j) (max i j))
  else false

def degree5 (m : Fin 64) (v : Nat) : Nat :=
  (List.range 5).foldl (fun n u => if adj5 m v u then n + 1 else n) 0

def externalCredit5 (m : Fin 64) (v : Nat) : Nat :=
  if v == 0 then 0 else 3 - degree5 m v

def selectedNeighbours5 (m : Fin 64) (s : List Nat) (v : Nat) : Nat :=
  s.foldl (fun n u => if adj5 m v u then n + 1 else n) 0

def dominates5 (m : Fin 64) (s : List Nat) : Bool :=
  (List.range 5).all (fun v =>
    s.contains v || decide (selectedNeighbours5 m s v + externalCredit5 m v >= 2))

def pairs5 : List (List Nat) :=
  [[0,1], [0,2], [0,3], [0,4], [1,2], [1,3], [1,4], [2,3], [2,4], [3,4]]

def hasPair5 (m : Fin 64) : Bool := pairs5.any (dominates5 m)

/-- Every graph on five vertices with the prescribed exceptional 2-star
    has a 2-set which, together with the guaranteed exterior credits,
    2-dominates the component. All 64 remaining edge patterns are checked
    by kernel reduction. -/
theorem five_vertex_component_local_lemma : ∀ m : Fin 64, hasPair5 m = true := by
  decide

/-- The order-three case has the singleton witness {0}. -/
def adj3 (m : Fin 2) (i j : Nat) : Bool :=
  if i == j then false else if (i == 0 && j == 1) || (j == 0 && i == 1) then true
  else if (i == 0 && j == 2) || (j == 0 && i == 2) then true
  else if (i == 1 && j == 2) || (j == 1 && i == 2) then m.val == 1
  else false

def degree3 (m : Fin 2) (v : Nat) : Nat :=
  (List.range 3).foldl (fun n u => if adj3 m v u then n + 1 else n) 0

def externalCredit3 (m : Fin 2) (v : Nat) : Nat :=
  if v == 0 then 0 else 3 - degree3 m v

def singletonWitness3 (m : Fin 2) : Bool :=
  (List.range 3).all (fun v =>
    v == 0 || decide ((if adj3 m v 0 then 1 else 0) + externalCredit3 m v >= 2))

/-- The order-three case is verified for both possible edges among 1,2. -/
theorem three_vertex_component_local_lemma : ∀ m : Fin 2, singletonWitness3 m = true := by
  decide

#print axioms five_vertex_component_local_lemma
#print axioms three_vertex_component_local_lemma
