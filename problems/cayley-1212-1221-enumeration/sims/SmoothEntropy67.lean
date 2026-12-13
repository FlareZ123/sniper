import Std

namespace SmoothEntropy67

-- The cross-multiplied two-channel marker inequality. A is the
-- active source mass, R the younger neighbor, L the older neighbor,
-- B the older source birth-child mass, and d the source private degree.
theorem marker (A B R L d : Nat) (hd : d <= A) (hb : A+R <= B) :
    d * (A+R) * (B+L) <= A * B * (A+R+L) := by
  have h1 : (A+R)*(B+L) <= B*(A+R+L) := by
    have h2 : (A+R)*L <= B*L := Nat.mul_le_mul_right L hb
    rw [Nat.mul_add, Nat.mul_add, Nat.mul_comm B (A+R)]
    exact Nat.add_le_add_left h2 _
  calc
    d*(A+R)*(B+L) = d*((A+R)*(B+L)) := Nat.mul_assoc ..
    _ <= A*((A+R)*(B+L)) := Nat.mul_le_mul_right _ hd
    _ <= A*(B*(A+R+L)) := Nat.mul_le_mul_left A h1
    _ = A*B*(A+R+L) := (Nat.mul_assoc ..).symm

-- Only one born/live boundary; B is its source birth-child mass.
theorem marker_one (A B L d : Nat) (hd : d <= A) (hb : A <= B) :
    d * (B+L) <= B * (A+L) := by
  rw [Nat.mul_add, Nat.mul_add]
  exact Nat.add_le_add (by rw [Nat.mul_comm B A]; exact Nat.mul_le_mul_right B hd)
    (Nat.mul_le_mul_right L (Nat.le_trans hd hb))

theorem child_mass (a b c p : Nat) (h : a+b+c=p) : a+b <= p := by omega

theorem redistribute (a b c : Nat) :
    a <= a+c ∧ b <= b ∧ (a+c)+b=a+b+c := by omega

#print axioms marker
#print axioms marker_one
#print axioms child_mass
#print axioms redistribute
end SmoothEntropy67
