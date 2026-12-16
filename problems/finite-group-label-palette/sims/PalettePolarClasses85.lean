import Std

namespace PalettePolarClasses85

def hi (d r : Nat) : Nat := (d + 2*r) / 4 % 2

-- Toggle an arbitrary even number of incident edges, not just a pair.
-- a and b count the formerly red and formerly nonred toggled edges.
theorem evenToggle (d r a b k : Nat) (hab : a+b=2*k) :
    (hi d (r+a) + hi d (r+b)) % 2 = (k+a) % 2 := by
  simp [hi]
  omega

-- Polar contribution of the cross terms of the red-count quadratic.
def zpar : List (Bool × Bool) → Bool
  | [] => false
  | (a,_) :: t => xor a (zpar t)

def wpar : List (Bool × Bool) → Bool
  | [] => false
  | (_,b) :: t => xor b (wpar t)

def diag : List (Bool × Bool) → Bool
  | [] => false
  | (a,b) :: t => xor (a && b) (diag t)

def offdiag : List (Bool × Bool) → Bool
  | [] => false
  | (a,b) :: t => xor (xor (a && wpar t) (b && zpar t)) (offdiag t)

theorem polarIdentity (xs : List (Bool × Bool)) :
    offdiag xs = xor (zpar xs && wpar xs) (diag xs) := by
  induction xs with
  | nil => rfl
  | cons ab xs ih =>
    obtain ⟨a,b⟩ := ab
    simp only [offdiag, zpar, wpar, diag, ih]
    cases a <;> cases b <;> cases zpar xs <;> cases wpar xs <;> cases diag xs <;> rfl

-- In a parity-preserving direction both sums vanish.
theorem evenPolar (xs : List (Bool × Bool))
    (hz : zpar xs = false) (hw : wpar xs = false) : offdiag xs = diag xs := by
  rw [polarIdentity, hz, hw]
  cases diag xs <;> rfl

-- The endpoint sum of a product is the same as its contribution
-- through the corresponding cut; internal edges cancel in F2.
theorem cutProduct (a b z w : Bool) :
    xor (a && z && w) (b && z && w) = (xor a b && z && w) := by
  cases a <;> cases b <;> cases z <;> cases w <;> rfl

-- Gauss elimination of a polar pair: a,b may depend affinely on the
-- remaining coordinates. The four signed terms reduce exactly to one.
def sgn (x : Bool) : Int := if x then -1 else 1

theorem gaussPair (a b c : Bool) :
    sgn c + sgn (xor c a) + sgn (xor c b) +
      sgn (xor (xor (xor c a) b) true) =
    2 * sgn (xor c (a && b)) := by
  cases a <;> cases b <;> cases c <;> decide

-- Removing a polar-zero combination of equations is sound: if the
-- linear relation fixes one output, checking all others plus that
-- relation is equivalent to checking the original pair.
theorem xorConstraint (a b t u : Bool) :
    (a=t ∧ b=u) ↔ (a=t ∧ xor a b = xor t u) := by
  cases a <;> cases b <;> cases t <;> cases u <;> decide

#print axioms evenToggle
#print axioms polarIdentity
#print axioms evenPolar
#print axioms cutProduct
#print axioms gaussPair
#print axioms xorConstraint

end PalettePolarClasses85
