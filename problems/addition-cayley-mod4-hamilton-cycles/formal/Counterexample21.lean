import Std.Tactic.BVDecide

/- Exact finite certificate for the Z/21 sum graph with S={0,1,5}.
   Bit i records whether edge i is selected. -/

def edges : List (Nat × Nat) :=
  [(0,1), (0,5), (1,4), (1,20), (2,3), (2,19), (2,20), (3,18), (3,19), (4,17), (4,18), (5,16), (5,17), (6,15), (6,16), (6,20), (7,14), (7,15), (7,19), (8,13), (8,14), (8,18), (9,12), (9,13), (9,17), (10,11), (10,12), (10,16), (11,15), (12,14)]

theorem edges_exact : ∀ x y : Fin 21,
    edges.contains (x.val, y.val) = true ↔
      x.val < y.val ∧ ((x.val + y.val) % 21 = 0 ∨
                      (x.val + y.val) % 21 = 1 ∨
                      (x.val + y.val) % 21 = 5) := by decide

def b (m : BitVec 30) (i : Nat) : Bool := m.getLsbD i

def exactlyTwo (x y z : Bool) : Bool :=
  (x && y && !z) || (x && !y && z) || (!x && y && z)

def valid (m : BitVec 30) : Bool :=
  (b m 0 && b m 1) &&
  (exactlyTwo (b m 0) (b m 2) (b m 3)) &&
  (exactlyTwo (b m 4) (b m 5) (b m 6)) &&
  (exactlyTwo (b m 4) (b m 7) (b m 8)) &&
  (exactlyTwo (b m 2) (b m 9) (b m 10)) &&
  (exactlyTwo (b m 1) (b m 11) (b m 12)) &&
  (exactlyTwo (b m 13) (b m 14) (b m 15)) &&
  (exactlyTwo (b m 16) (b m 17) (b m 18)) &&
  (exactlyTwo (b m 19) (b m 20) (b m 21)) &&
  (exactlyTwo (b m 22) (b m 23) (b m 24)) &&
  (exactlyTwo (b m 25) (b m 26) (b m 27)) &&
  (b m 25 && b m 28) &&
  (exactlyTwo (b m 22) (b m 26) (b m 29)) &&
  (b m 19 && b m 23) &&
  (exactlyTwo (b m 16) (b m 20) (b m 29)) &&
  (exactlyTwo (b m 13) (b m 17) (b m 28)) &&
  (exactlyTwo (b m 11) (b m 14) (b m 27)) &&
  (exactlyTwo (b m 9) (b m 12) (b m 24)) &&
  (exactlyTwo (b m 7) (b m 10) (b m 21)) &&
  (exactlyTwo (b m 5) (b m 8) (b m 18)) &&
  (exactlyTwo (b m 3) (b m 6) (b m 15))

def separated (m : BitVec 30) : Bool :=
  (!b m 2 && !b m 6 && !b m 12 && !b m 13 && !b m 27) ||
  (!b m 3 && !b m 10 && !b m 11 && !b m 24) ||
  (!b m 6 && !b m 7 && !b m 18) ||
  (!b m 2 && !b m 7 && !b m 12 && !b m 20 && !b m 22) ||
  (!b m 11 && !b m 15 && !b m 17 && !b m 26) ||
  (!b m 13 && !b m 18 && !b m 20 && !b m 22 && !b m 27) ||
  (!b m 16 && !b m 21 && !b m 24 && !b m 26)

theorem no_connected_two_factor (m : BitVec 30) (h : valid m = true) :
    separated m = true := by
  simp only [valid, separated, exactlyTwo, Bool.and_eq_true, Bool.or_eq_true] at *
  grind

#print axioms edges_exact
#print axioms no_connected_two_factor
