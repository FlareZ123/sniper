import Std

-- The XOR of the four values of a binary quadratic block is its polar
-- coefficient, regardless of the constant and linear coefficients.
theorem fourOptionXor (c a b s : Bool) :
    (c ^^ (c ^^ a) ^^ (c ^^ b) ^^ (c ^^ a ^^ b ^^ s)) = s := by
  cases c <;> cases a <;> cases b <;> cases s <;> decide

theorem pairDifferenceXor (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = (a ^^ b ^^ c ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem criticalPowerParity (k r : Nat) (h : r <= k) :
    2^(k-r)%2 = if r=k then 1 else 0 := by
  by_cases he : r=k
  · subst r
    simp
  · have hp : k-r = (k-r-1)+1 := by omega
    rw [hp, Nat.pow_succ]
    simp [he]

-- A path's cut-incidence parity depends only on its endpoints.
def crossing (a : Bool) : List Bool → Bool
  | [] => false
  | b::xs => (a ^^ b) ^^ crossing b xs

def lastFrom (a : Bool) : List Bool → Bool
  | [] => a
  | b::xs => lastFrom b xs

theorem crossingTelescope (a : Bool) (xs : List Bool) :
    crossing a xs = (a ^^ lastFrom a xs) := by
  induction xs generalizing a with
  | nil => cases a <;> rfl
  | cons b xs ih =>
    simp only [crossing, lastFrom, ih]
    generalize lastFrom b xs = z
    cases a <;> cases b <;> cases z <;> decide

theorem cutDotPolar (a b c d : Bool) :
    (((a ^^ c) && (b ^^ d)) ^^ (a && b) ^^ (c && d)) =
    ((a && d) ^^ (b && c)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms fourOptionXor
#print axioms pairDifferenceXor
#print axioms criticalPowerParity
#print axioms crossingTelescope
#print axioms cutDotPolar
