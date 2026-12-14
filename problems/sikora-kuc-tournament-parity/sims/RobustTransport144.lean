import Std

namespace RobustTransport144

def bx (a b : Bool) : Bool := Bool.xor a b
infixl:65 " ^. " => bx

def bit (b : Bool) : Nat := if b then 1 else 0

-- a = B_xy, b = B_xv, t = B_(x_j,x_e), fx = f(x).
theorem sameOriginalConflict : ∀ a b t fx : Bool,
    (t ^. a ^. fx) ^. (!t ^. b ^. fx) = true ^. a ^. b := by decide

-- z = B_vy.  When the two mates have the same f-value,
-- the old exterior disagreements detect the clone-edge conflict.
theorem originalTripleCharge : ∀ a b z fy fv : Bool,
    fy = fv → (!b ^. z ^. fv) ^. (!a ^. !z ^. fy) = true ^. a ^. b := by decide

theorem conflictLeSum : ∀ x y : Bool, bit (x ^. y) ≤ bit x + bit y := by decide

theorem orientationChoice : ∀ a b fx : Bool,
    ∃ t : Bool, bit (t ^. a ^. fx) + bit (!t ^. b ^. fx) = bit (true ^. a ^. b) := by decide

theorem blockPathCharge : ∀ a b c : Bool, bit (a ^. c) ≤ bit (a ^. b) + bit (b ^. c) := by decide

-- Scalar entry of the symmetric bilinear refinement identity.  Sum this
-- identity over coordinates to obtain the matrix version in the manuscript.
def mask (sx sy qx qy Q : Bool) := (sx && qy) ^. (qx && sy) ^. (sx && Q && sy)

theorem refineMask : ∀ sx sy qx qy dx dy Q : Bool,
    mask sx sy qx qy Q ^. mask (sx ^. dx) (sy ^. dy) (qx ^. (Q && dx)) (qy ^. (Q && dy)) Q
      = mask dx dy qx qy Q := by decide

theorem quadraticProfile : ∀ Bx By hx hy hz : Bool,
    hx ^. hy = true → (Bx ^. (hx && hz)) ^. (By ^. (hy && hz)) = Bx ^. By ^. hz := by decide

theorem antiProfile : ∀ Bx By cx cy cz : Bool,
    cx ^. cy = true → (Bx ^. cx ^. cz) ^. (By ^. cy ^. cz) = Bx ^. By ^. true := by decide

-- Weighted two-edge charge for integer capacities; the proof for real
-- nonnegative weights is the same monotonicity of multiplication.
theorem capacityCharge (alpha p a b d : Nat) (h : a+b ≤ p) :
    alpha * (a*d) + alpha * (b*d) ≤ alpha * (p*d) := by
  have h1 := Nat.mul_le_mul_right d h
  have h2 := Nat.mul_le_mul_left alpha h1
  simpa [Nat.add_mul, Nat.mul_add] using h2

#print axioms sameOriginalConflict
#print axioms originalTripleCharge
#print axioms conflictLeSum
#print axioms orientationChoice
#print axioms blockPathCharge
#print axioms refineMask
#print axioms quadraticProfile
#print axioms antiProfile
#print axioms capacityCharge

end RobustTransport144
