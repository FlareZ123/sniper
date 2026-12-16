import Std

/-- Exponent map induced by (X,Y,Z,W) = (z1*z2^a,z2*z3^a,z3*z4^a,z4). -/
def monoForward (a x y z w : Int) : Int × Int × Int × Int :=
  (x, a * x + y, a * y + z, a * z + w)

def monoInverse (a x y z w : Int) : Int × Int × Int × Int :=
  (x, y - a * x, z - a * (y - a * x), w - a * (z - a * (y - a * x)))

theorem mono_inverse_left (a x y z w : Int) :
    monoInverse a (monoForward a x y z w).1
      (monoForward a x y z w).2.1
      (monoForward a x y z w).2.2.1
      (monoForward a x y z w).2.2.2 = (x, y, z, w) := by
  simp only [monoForward, monoInverse, Prod.mk.injEq]
  constructor
  · trivial
  · constructor
    · omega
    · constructor
      · have h : a * x + y - a * x = y := by omega
        rw [h]
        omega
      · have h1 : a * x + y - a * x = y := by omega
        have h2 : a * y + z - a * y = z := by omega
        rw [h1, h2]
        omega

theorem mono_inverse_right (a x y z w : Int) :
    monoForward a (monoInverse a x y z w).1
      (monoInverse a x y z w).2.1
      (monoInverse a x y z w).2.2.1
      (monoInverse a x y z w).2.2.2 = (x, y, z, w) := by
  simp only [monoForward, monoInverse, Prod.mk.injEq]
  constructor
  · trivial
  · constructor <;> omega

/-- Generic join-profile weight identity. -/
theorem profile_weight_identity (A B C r m e t : Int) :
    A * (r + m) - B * (r * m + e) + C * (r * e + t) - r * t
      = (A * m - B * e + C * t) + r * (A - B * m + C * e - t) := by
  simp only [Int.mul_add, Int.mul_sub]
  have h1 : r * A = A * r := Int.mul_comm r A
  have h2 : r * (B * m) = B * (r * m) := by
    calc
      r * (B * m) = (r * B) * m := (Int.mul_assoc r B m).symm
      _ = (B * r) * m := by rw [Int.mul_comm r B]
      _ = B * (r * m) := Int.mul_assoc B r m
  have h3 : r * (C * e) = C * (r * e) := by
    calc
      r * (C * e) = (r * C) * e := (Int.mul_assoc r C e).symm
      _ = (C * r) * e := by rw [Int.mul_comm r C]
      _ = C * (r * e) := Int.mul_assoc C r e
  omega

theorem profile_weight_strict (A B C a r m e t : Int)
    (hr : r < a) (hd : 0 < A - B * m + C * e - t) :
    A * (r + m) - B * (r * m + e) + C * (r * e + t) - r * t
      < (A * m - B * e + C * t) + a * (A - B * m + C * e - t) := by
  rw [profile_weight_identity]
  have hmul := Int.mul_lt_mul_of_pos_right hr hd
  omega

#print axioms mono_inverse_left
#print axioms mono_inverse_right
#print axioms profile_weight_identity
#print axioms profile_weight_strict
