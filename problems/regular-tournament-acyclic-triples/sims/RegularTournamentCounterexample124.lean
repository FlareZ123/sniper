import Lean

def rowMask : Fin 9 → Nat := fun i =>
  ([294, 120, 90, 449, 393, 92, 401, 39, 166][i.val]!)

def edge (i j : Fin 9) : Bool := Nat.testBit (rowMask i) j.val
def edgeNat (i : Fin 9) (j : Nat) : Bool := Nat.testBit (rowMask i) j

def tripleEq (a b c x y z : Fin 9) : Bool :=
  ((a == x) && (b == y) && (c == z)) ||
  ((a == x) && (b == z) && (c == y)) ||
  ((a == y) && (b == x) && (c == z)) ||
  ((a == y) && (b == z) && (c == x)) ||
  ((a == z) && (b == x) && (c == y)) ||
  ((a == z) && (b == y) && (c == x))

def memC (a b c : Fin 9) : Bool :=
  tripleEq a b c 0 1 2 || tripleEq a b c 0 1 5 ||
  tripleEq a b c 0 2 5 || tripleEq a b c 1 2 7 ||
  tripleEq a b c 1 2 8 || tripleEq a b c 1 5 7 ||
  tripleEq a b c 1 5 8 || tripleEq a b c 2 5 7 ||
  tripleEq a b c 2 5 8

def transitive (a b c : Fin 9) : Bool :=
  (edge a b && edge a c && edge b c) ||
  (edge a c && edge a b && edge c b) ||
  (edge b a && edge b c && edge a c) ||
  (edge b c && edge b a && edge c a) ||
  (edge c a && edge c b && edge a b) ||
  (edge c b && edge c a && edge b a)

def replaceA (a u v : Fin 9) : Fin 9 := if u == a then v else a
def replaceB (b u v : Fin 9) : Fin 9 := if u == b then v else b
def replaceC (c u v : Fin 9) : Fin 9 := if u == c then v else c

def outCount (i : Fin 9) : Nat :=
  ((List.range 9).filter (fun j => edgeNat i j)).length

theorem matrix_is_loopless : ∀ i : Fin 9, edge i i = false := by decide

theorem matrix_is_tournament :
  ∀ i j : Fin 9, i ≠ j →
    (edge i j = true ∧ edge j i = false) ∨
    (edge j i = true ∧ edge i j = false) := by decide

theorem matrix_is_regular : ∀ i : Fin 9, outCount i = 4 := by decide

theorem sink_triples_are_transitive :
  ∀ a b c : Fin 9, memC a b c = true → transitive a b c = true := by decide

theorem sink_set_is_outgoing_closed :
  ∀ a b c u v : Fin 9,
    memC a b c = true →
    (u = a ∨ u = b ∨ u = c) →
    v ≠ a → v ≠ b → v ≠ c →
    edge u v = true →
    transitive (replaceA a u v) (replaceB b u v)
      (replaceC c u v) = true →
    memC (replaceA a u v) (replaceB b u v)
      (replaceC c u v) = true := by decide

theorem outside_transitive_triple :
  transitive (0 : Fin 9) 1 7 = true ∧ memC 0 1 7 = false := by decide

theorem sink_set_nonempty : memC (0 : Fin 9) 1 2 = true := by decide

#print axioms matrix_is_loopless
#print axioms matrix_is_tournament
#print axioms matrix_is_regular
#print axioms sink_triples_are_transitive
#print axioms sink_set_is_outgoing_closed
#print axioms outside_transitive_triple
