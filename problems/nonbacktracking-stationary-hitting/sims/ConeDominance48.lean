import Std

/- a=d-2, d<=e<s, X=(d-1)s-d, Y=(d-1)e-d.
   The off-diagonal Green equation forces a*S=X*Y+z and
   z*(S+s)=a*e*S. -/
theorem coneClosedNeighborhoodDominanceArithmetic
    (a s d e S z X Y : Nat)
    (ha : 0 < a) (hd : d = a+2) (hde : d <= e) (hes : e < s)
    (hx : X+d = (a+1)*s) (hy : Y+d = (a+1)*e)
    (hz : z*(S+s) = a*e*S) (hS : a*S = X*Y+z) : False := by
  have he : 0 < e := by omega
  have hs : 0 < s := by omega
  rw [Nat.add_mul, Nat.one_mul] at hx hy
  have hx' : a*s < X := by omega
  have hy' : a*e <= Y := by omega
  have hae : 0 < a*e := Nat.mul_pos ha he
  have hp : (a*s)*(a*e) < X*Y :=
    Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right hx' hae)
      (Nat.mul_le_mul_left X hy')
  have heq : (a*s)*(a*e) = a*(a*e*s) := by ac_rfl
  rw [heq] at hp
  have hbig : a*(a*e*s) < a*S := by omega
  have hlarge : a*e*s < S := Nat.lt_of_mul_lt_mul_left hbig
  have hpos : 0 < a*e*s := Nat.mul_pos hae hs
  have hzlt' : z*(S+s) < (a*e)*(S+s) := by
    rw [hz, Nat.mul_add]
    omega
  have hzlt : z < a*e := Nat.lt_of_mul_lt_mul_right hzlt'
  have hzb : z+1 <= a*e := by omega
  have hbound := Nat.mul_le_mul_right (S+s) hzb
  rw [Nat.add_mul, hz, Nat.one_mul, Nat.mul_add] at hbound
  omega

#print axioms coneClosedNeighborhoodDominanceArithmetic
