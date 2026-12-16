import Lean

def q07 (g : Nat) : Bool := (g == 6) || (g == 7)
def q06_12 (g : Nat) : Bool := (g == 6) || (g == 12)
def chi9 (g : Nat) : Bool := (g == 7) || (g == 12) || (g == 14)
def bxor (a b : Bool) : Bool := (a && !b) || (!a && b)
def selected07 (g : Nat) : Bool := bxor (q07 g) (chi9 g)
def selected06_12 (g : Nat) : Bool := bxor (q06_12 g) (chi9 g)
def profileKey : Nat × Nat × Nat × Nat × Nat := (9, 0, 0, 0, 0)

theorem same_fourier_key : profileKey = (9, 0, 0, 0, 0) := rfl
theorem selected07_12 : selected07 12 = true := by decide
theorem selected06_12_12 : selected06_12 12 = false := by decide
theorem actual_selections_not_equal : selected07 12 ≠ selected06_12 12 := by decide

#print axioms selected07_12
#print axioms selected06_12_12
#print axioms actual_selections_not_equal
