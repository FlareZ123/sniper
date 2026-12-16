import Std

namespace RankOneCyclic80

theorem dense_reserve (h J i x y : Nat)
    (hJ : 32 * J ≤ h) (hi : i < J) (hx : 5 * h ≤ 8 * x)
    (hy : x ≤ y + 4*i + 1) : h + 6 ≤ 2*y := by omega

theorem small_kernel (h a k : Nat) (hh : 2 ≤ h)
    (ha : 16*h ≤ a) (hk : a ≤ k + 4*(h-2) + 3) : 3*a ≤ 4*k := by omega

theorem large_kernel (a k h : Nat) (hk : 3 ≤ k)
    (hd : 8*a < 5*(k*h)) : 17*a < 16*((k-1)*h) := by
  have h3 : 3*h ≤ k*h := Nat.mul_le_mul_right h hk
  have hm : (k-1)*h + h = k*h := by
    calc
      (k-1)*h+h = (k-1)*h+1*h := by simp
      _ = ((k-1)+1)*h := by rw [Nat.add_mul]
      _ = k*h := by congr 1; omega
  omega

theorem boundary (s g b alpha : Nat)
    (hg : g ≤ 3*s) (hb : s*s ≤ 4*b)
    (hpay : g*b ≤ alpha*(2*b+4*g)) : g ≤ 2*alpha+72 := by
  by_cases hc : g ≤ 2*alpha+72
  · exact hc
  exfalso
  have h : 2*alpha+72 < g := by omega
  have h2 : (2*alpha)*g ≤ g*g := Nat.mul_le_mul_right g (by omega)
  have h3 : g*g ≤ (3*s)*(3*s) := Nat.mul_le_mul hg hg
  have h2' : 2*(alpha*g) ≤ g*g := by simpa [Nat.mul_assoc] using h2
  have h3' : g*g ≤ 9*(s*s) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h3
  have hpay' : g*b ≤ 2*(alpha*b)+4*(alpha*g) := by
    simpa [Nat.mul_add, Nat.mul_left_comm] using hpay
  have hpos : 0 < b := by
    by_cases hz : 0 < b
    · exact hz
    exfalso
    have hb0 : b = 0 := by omega
    simp [hb0, Nat.mul_eq_zero] at hb
    omega
  have hstrict : (2*alpha+72)*b < g*b := Nat.mul_lt_mul_of_pos_right h hpos
  rw [Nat.add_mul, Nat.mul_assoc] at hstrict
  omega

theorem descent (m s R : Nat) (hm : 2^28 ≤ m)
    (hs : m ≤ 2*s) (hR : 23*R ≤ m)
    (hend : s*(s+1) ≤ 129*(R*R)+R) : False := by
  have hsq : (23*R)*(23*R) ≤ m*m := Nat.mul_le_mul hR hR
  have hss : m*m ≤ (2*s)*(2*s) := Nat.mul_le_mul hs hs
  have hstep : m ≤ m*m := by
    have h := Nat.mul_le_mul_right m (show 1 ≤ m by omega)
    simpa [Nat.mul_comm] using h
  have hstep' : 92*m ≤ 13*(m*m) := by
    have h := Nat.mul_le_mul_right m (show 92 ≤ 13*m by omega)
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have hsq' : 529*(R*R) ≤ m*m := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hsq
  have hss' : m*m ≤ 4*(s*s) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hss
  rw [Nat.mul_add] at hend
  simp only [Nat.mul_one] at hend
  omega

#print axioms dense_reserve
#print axioms small_kernel
#print axioms large_kernel
#print axioms boundary
#print axioms descent
end RankOneCyclic80
