import Lean

namespace ProjectionCutoff36

-- Projection of a high conductor after restriction of index h.
theorem highWeight (p h j : Nat) :
    h * ((p-1)*j) = (p-1)*(h*j) := by ac_rfl

-- Mixed level pays the entire collapsed lower part.
theorem mixedSurplus (p h : Nat) (hp : 3 <= p) (hh : 0 < h) :
    p*h-1 <= 2*((p-1)*h-1) := by
  have h1 : (p-2)*h >= 1 := by
    have := Nat.mul_le_mul (show 1 <= p-2 by omega) hh
    omega
  have h2 : (p-1)*h >= 1 := by
    have := Nat.mul_le_mul (show 1 <= p-1 by omega) hh
    omega
  have h3 : p*h = (p-1)*h+h := by
    calc
      p*h = (p-1+1)*h := by congr 1 <;> omega
      _ = (p-1)*h+h := by simp [Nat.add_mul]
  have h4 : (p-1)*h = (p-2)*h+h := by
    calc
      (p-1)*h = (p-2+1)*h := by congr 1 <;> omega
      _ = (p-2)*h+h := by simp [Nat.add_mul]
  omega

-- Pair-top orbit cost exceeds both coordinate orders.
theorem pairTop (p q a b : Nat) (hp : 3 <= p) (hq : 5 <= q)
    (ha : 0 < a) (hb : 0 < b) :
    p*a+q*b <= ((p-1)*a)*((q-1)*b) := by
  have hG : a <= a*b := by simpa using Nat.mul_le_mul_left a hb
  have hH : b <= a*b := by simpa using Nat.mul_le_mul_right b ha
  have hx : p-1 = (p-3)+2 := by omega
  have hy : q-1 = (q-5)+4 := by omega
  have hxy : (p-1)*(q-1) >= p+q := by
    rw [hx,hy]
    have he : ((p-3)+2)*((q-5)+4) = (p-3)*(q-5)+4*(p-3)+2*(q-5)+8 := by
      simp [Nat.add_mul,Nat.mul_add,Nat.mul_comm,Nat.add_assoc,Nat.add_left_comm]
    rw [he]; omega
  have hm := Nat.mul_le_mul_right (a*b) hxy
  have hl : p*a+q*b <= (p+q)*(a*b) := by
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.mul_le_mul_left p hG) (Nat.mul_le_mul_left q hH)
  exact Nat.le_trans hl (by simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hm)

-- If effective largest axis remains larger, the minimum weighted partition
-- is the one keeping that axis separate.
theorem partitionOrder (M Y Z : Nat) (hm : Y <= M) (hz : 1 <= Z) :
    M + Z*Y <= Z*M + Y := by
  have hd : M = Y+(M-Y) := by omega
  have hn : M-Y <= Z*(M-Y) := by simpa using Nat.mul_le_mul_right (M-Y) hz
  calc
    M + Z*Y = Y+(M-Y)+Z*Y := by omega
    _ <= Z*Y+Z*(M-Y)+Y := by omega
    _ = Z*M+Y := by rw [<- Nat.mul_add, <- hd]

end ProjectionCutoff36

#print axioms ProjectionCutoff36.highWeight
#print axioms ProjectionCutoff36.mixedSurplus
#print axioms ProjectionCutoff36.pairTop
#print axioms ProjectionCutoff36.partitionOrder
