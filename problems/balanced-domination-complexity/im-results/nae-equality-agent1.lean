import Std

def nae (x y z : Bool) : Bool := !((x == y) && (y == z))

def eqSat (x y a b c d e f g h i : Bool) : Bool :=
  nae x a b && nae y c d && nae y e f && nae a c g && nae a e d &&
  nae a h i && nae b e h && nae b f h && nae b g i && nae c e i &&
  nae c f g && nae d g h && nae d f i

-- All 2^11 assignments: exact equality and unique auxiliary assignment.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem eq_unique : ∀ x y a b c d e f g h i : Bool,
    eqSat x y a b c d e f g h i = true ↔
    x = y ∧ a = !x ∧ b = !x ∧ c = !x ∧ d = !x ∧ e = x ∧
    f = !x ∧ g = x ∧ h = x ∧ i = x := by
  intro x y a b c d e f g h i
  cases x <;> cases y <;> cases a <;> cases b <;> cases c <;> cases d <;>
    cases e <;> cases f <;> cases g <;> cases h <;> cases i <;> decide

#print axioms eq_unique
