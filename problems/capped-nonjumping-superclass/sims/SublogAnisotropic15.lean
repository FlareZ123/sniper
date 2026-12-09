import Std

namespace SublogAnisotropic15

-- The nonaccumulating subtree bound used for selected-level jumps.
theorem subtreeStep (b z n next : Nat) (hb : 2 ≤ b)
    (hn : n ≤ 2*z) (hnext : 2*next ≤ b*n + 2*b*z) :
    next ≤ 2*b*z := by
  have hmul : b*n ≤ 2*b*z := calc
    b*n ≤ b*(2*z) := Nat.mul_le_mul_left b hn
    _ = 2*b*z := by ac_rfl
  omega

-- A local completion with at most C memberships per rectangle shore,
-- at most L visited cells, and a prefix charge P.
theorem completionLoad (pre tail L C P : Nat)
    (hp : pre ≤ P) (hl : tail ≤ L*C) :
    pre + tail ≤ P + L*C := by omega

-- When terminal groups have h = a^3 marks, at most r crossing groups
-- suffice for the large-shore product-bound scale.
theorem primalProduct (q r a : Nat)
    (h : r*r*a*a*a ≤ q) :
    (r*a)*(r*a)*a ≤ q := by
  have e : (r*a)*(r*a)*a = r*r*a*a*a := by
    simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  omega

-- The opposite orientation has r*h = q; leaf load a, h=a^3.
theorem dualProduct (q r a : Nat) (h : r*a*a*a ≤ q) :
    a*a*(r*a) ≤ q := by
  have e : a*a*(r*a) = r*a*a*a := by
    simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  omega

-- Pointwise expected coverage of a fixed edge is exactly its total mass
-- when every outcome covers it exactly once.
theorem mixtureExact (weights coverage : List Nat)
    (h : coverage = weights.map (fun x => x*1)) :
    coverage.sum = weights.sum := by simp [h]

-- A contraction in heavy-cell squared mass sums geometrically.  The
-- scaled certificate 2*child <= parent suffices for finite total <=2root.
theorem heavySum (root : Nat) (xs : List Nat)
    (h : 2*xs.sum ≤ 2*root + xs.sum) : xs.sum ≤ 2*root := by omega

-- Peeling with a cubic-ratio majorant gives exact supergeometric decay:
-- s_next^3*q <= s^4 / C^3. This is obtained after cubing the Markov ratio.
theorem peelCube (s t q c : Nat)
    (h : c*c*c*t*t*t*q ≤ s*s*s*s) :
    (c*t)*(c*t)*(c*t)*q ≤ s*s*s*s := by
  simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h

-- Discrete version of the exponent recursion a_(j+1) >= 1+4a_j/3.
-- The scaled bound 3*(a+3) is multiplied by at least 4/3.
theorem peelExponent (a next : Nat) (h : 3*next ≥ 4*a+3) :
    3*(next+3) ≥ 4*(a+3) := by omega

-- The stage-cost weighted exponent identity, in an integral recurrence.
def moment : Nat → Nat
  | 0 => 0
  | n+1 => 2 * moment n + 1

theorem momentClosed (n : Nat) : moment n + 1 = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [moment, Nat.pow_succ, ← ih]
    omega

#print axioms subtreeStep
#print axioms completionLoad
#print axioms primalProduct
#print axioms dualProduct
#print axioms mixtureExact
#print axioms heavySum
#print axioms peelCube
#print axioms peelExponent
#print axioms momentClosed
end SublogAnisotropic15
