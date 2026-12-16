import Std

namespace PaletteCycleSwitch85

def bit (b : Bool) : Nat := if b then 1 else 0

def hi (d r : Nat) : Nat := (d + 2*r) / 4 % 2

-- Toggle the two cycle edges at one vertex; all other red edges are frozen.
theorem highBitSwitch (d r : Nat) (a b : Bool) :
    (hi d (r + bit a + bit b) + hi d (r + bit (!a) + bit (!b))) % 2 =
      bit (a == b) := by
  cases a <;> cases b <;> simp [hi, bit] <;> omega

-- Prefix reconstruction of edge bits from adjacent XOR requirements.
def parity : List Bool → Bool
  | [] => false
  | a :: xs => xor a (parity xs)

def advance (b : Bool) : List Bool → Bool
  | [] => b
  | a :: xs => advance (xor b a) xs

theorem advanceParity (b : Bool) (xs : List Bool) :
    advance b xs = xor b (parity xs) := by
  induction xs generalizing b with
  | nil => cases b <;> rfl
  | cons a xs ih =>
    simp only [advance, parity, ih]
    cases a <;> cases b <;> cases parity xs <;> rfl

theorem cyclicClosure (b : Bool) (xs : List Bool) :
    advance b xs = b ↔ parity xs = false := by
  rw [advanceParity]
  cases b <;> cases parity xs <;> decide

-- A simultaneous complement of both incident cycle bits leaves the slope unchanged.
theorem switchInvariant (a b : Bool) : ((!a) == (!b)) = (a == b) := by
  cases a <;> cases b <;> decide

-- The two-edge red parity is exactly the complement of the high-bit slope.
theorem switchParity (a b : Bool) :
    (bit a + bit b + bit (a == b)) % 2 = 1 := by
  cases a <;> cases b <;> decide

-- Triangle used in the literal strict family: only the pin's high bit changes.
theorem triangleProfile (a : Bool) :
    (a == a) = true ∧ (a == !a) = false ∧ (!a == a) = false := by
  cases a <;> decide

#print axioms highBitSwitch
#print axioms advanceParity
#print axioms cyclicClosure
#print axioms switchInvariant
#print axioms switchParity
#print axioms triangleProfile

end PaletteCycleSwitch85
