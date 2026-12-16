import Std

/-- The quotient identity behind the prime-uniform four-type lift-linear certificate. -/
theorem carry_identity
    (p r t s u a c y z alpha gamma : Nat)
    (hp : 0 < p)
    (hs : s + r * t = p)
    (hc : c + t = a * u)
    (hz : z + r = p)
    (ha : p * alpha = y + a * z)
    (hg : p * gamma = s + u * y + c * z) :
    gamma + t = u * alpha + 1 := by
  have hcz : (c + t) * z = c * z + t * z := Nat.add_mul c t z
  have hrt : (z + r) * t = z * t + r * t := Nat.add_mul z r t
  have hmul : p * (gamma + t) = p * (u * alpha + 1) := by
    calc
      p * (gamma + t) = p * gamma + p * t := Nat.mul_add p gamma t
      _ = (s + u * y + c * z) + p * t := by rw [hg]
      _ = (s + u * y + c * z) + (z + r) * t := by rw [hz]
      _ = (s + u * y + c * z) + (z * t + r * t) := by rw [hrt]
      _ = (s + r * t) + (u * y + (c * z + t * z)) := by
        simp [Nat.mul_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
      _ = p + (u * y + (c + t) * z) := by
        rw [hs, ← hcz]
      _ = p + (u * y + (a * u) * z) := by rw [hc]
      _ = p + u * (y + a * z) := by
        congr 1
        calc
          u * y + (a * u) * z = u * y + u * (a * z) := by
            congr 1
            rw [Nat.mul_comm a u, Nat.mul_assoc]
          _ = u * (y + a * z) := by rw [Nat.mul_add]
      _ = p + u * (p * alpha) := by rw [ha]
      _ = p * (u * alpha + 1) := by
        calc
          p + u * (p * alpha) = p + p * (u * alpha) := by
            congr 1
            calc
              u * (p * alpha) = (u * p) * alpha := by rw [Nat.mul_assoc]
              _ = (p * u) * alpha := by rw [Nat.mul_comm u p]
              _ = p * (u * alpha) := by rw [Nat.mul_assoc]
          _ = p * (u * alpha) + p := by rw [Nat.add_comm]
          _ = p * (u * alpha + 1) := by simp [Nat.mul_add]
  exact Nat.mul_left_cancel hp hmul

/-- The new p=17 profile (A,B,C,D)=(2,2,4,2) has exact quotient data. -/
example : 2 + 7 = 4 * 2 + 1 := by
  apply carry_identity 17 2 7 3 4 2 1 4 15 2 2
  <;> omega

#print axioms carry_identity
