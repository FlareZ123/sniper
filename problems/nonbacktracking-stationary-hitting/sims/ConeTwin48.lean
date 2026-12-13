import Std

/- Arithmetic obstruction for the exact equal-degree true-twin identity.
   s is base order, d the common full degree, S the base degree sum in the cone.
   z is the integer d*S/(S+s), forced by the grounded Green identity. -/
theorem coneTrueTwinArithmetic
    (s d S z : Nat)
    (hd : 3 <= d) (hds : d < s)
    (hz : z * (S + s) = d * S)
    (hS : S + d*d + s*d = s*d*d + z) : False := by
  have hdpos : 0 < d := by omega
  have hspos : 0 < s := by omega
  have hdd : d*d < s*d := Nat.mul_lt_mul_of_pos_right hds hdpos
  have h3 : 3*(s*d) <= s*d*d := by
    calc
      3*(s*d) = s*(3*d) := by ac_rfl
      _ <= s*(d*d) := Nat.mul_le_mul_left s (Nat.mul_le_mul_right d hd)
      _ = s*d*d := by rw [Nat.mul_assoc]
  have hlarge : s*d < S := by omega
  have hp : 0 < d*s := Nat.mul_pos hdpos hspos
  have hzs : z*(S+s) < d*(S+s) := by
    rw [hz, Nat.mul_add]
    omega
  have hzlt : z < d := Nat.lt_of_mul_lt_mul_right hzs
  have hzle : z+1 <= d := by omega
  have hbound := Nat.mul_le_mul_right (S+s) hzle
  rw [Nat.add_mul, hz, Nat.one_mul, Nat.mul_add] at hbound
  rw [Nat.mul_comm d s] at hbound
  omega

#print axioms coneTrueTwinArithmetic
