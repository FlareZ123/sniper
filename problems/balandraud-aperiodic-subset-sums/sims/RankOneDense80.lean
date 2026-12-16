import Std

namespace RankOneDense80

-- The integer loss in the strengthened arbitrary-fibre budget is sufficient.
theorem extraction_payment (m r l : Nat) (hr : 64 ≤ r) (hm : 4096 ≤ m)
    : 5*(m*m+2*m+5) < 5*(m*m)+m*r-45*m+20*l := by
  have hmr : 64*m ≤ r*m := Nat.mul_le_mul_right m hr
  have hmr' : 64*m ≤ m*r := by simpa [Nat.mul_comm] using hmr
  omega

-- Aggregate expansion gives a stronger 21/16 gap.
theorem aggregate_gap (a c k h : Nat) (hk : 3 ≤ k)
    (ha : 32*c ≤ a) (hc : 2*a ≤ k*h+c) : 21*a ≤ 16*((k-1)*h) := by
  have h3 : 3*h ≤ k*h := Nat.mul_le_mul_right h hk
  have hm : (k-1)*h + h = k*h := by
    calc
      (k-1)*h+h = (k-1)*h+1*h := by simp
      _ = ((k-1)+1)*h := by rw [Nat.add_mul]
      _ = k*h := by congr 1; omega
  omega

-- Pair selection in the dense integer box retains a witness.
theorem dense_box (s J d i : Nat)
    (hJ : 4*J ≤ 5*s+4) (hd : 2*d ≤ s)
    (hi : 16*i+4 < s) : 0 < 2*(s-2*i)-(J+d) := by omega

-- The prefix box has enough witnesses even for h=1.
theorem prefix_reserve (h i U : Nat) (hh : 1 ≤ h)
    (hU : U = 32*(h+1)) (hi : i ≤ 6+h) : U/2 > 2*h+4*i := by omega

-- If the lower endpoints lie in the prefix, its lost width is paid by holes.
theorem prefix_loss (s h U j D E : Nat) (hh : 1 ≤ h)
    (hU : U = 32*(h+1)) (hj : j ≤ D+2)
    (hs : 256*(D+2) ≤ s) (hE : h*s ≤ 2*E) : 2*U*j ≤ E := by
  have hu : U ≤ 64*h := by omega
  have h1 : U*j ≤ (64*h)*(D+2) := Nat.mul_le_mul hu hj
  have h2 : (256*(D+2))*h ≤ s*h := Nat.mul_le_mul_right h hs
  have hh1 : 4*(U*j) ≤ 256*(h*(D+2)) := by
    have H := Nat.mul_le_mul_left 4 h1
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using H
  have hh2 : 256*(h*(D+2)) ≤ h*s := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h2
  have ht : 4*(U*j) ≤ 2*E := Nat.le_trans hh1 (Nat.le_trans hh2 hE)
  simpa only [Nat.mul_assoc] using (show 2*(U*j) ≤ E by omega)

-- Uniform smaller-support lower bound and deletion surplus.
theorem deletion_gain (s alpha e : Nat) (hs : 4572 ≤ s)
    (he : s ≤ 4*e+3) (hg : 2*s+e ≤ 2*alpha+126) : 10*s ≤ 9*alpha := by omega

-- The two-sided mean of a boundary is at least s^2/11.
theorem mean_gate (s b d : Nat) (hb : s*s ≤ 4*b) (hd : s*s ≤ 7*d)
    : (s*s)*(b+d) ≤ 11*(b*d) := by
  have h1 := Nat.mul_le_mul_right d hb
  have h2 := Nat.mul_le_mul_right b hd
  have h1' : (s*s)*d ≤ 4*(b*d) := by simpa [Nat.mul_assoc] using h1
  have h2' : (s*s)*b ≤ 7*(b*d) := by simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h2
  rw [Nat.mul_add]
  omega

-- An unsaturated ball follows from the mean and small generator boundary.
theorem radius_gate (s j alpha : Nat) (hs : 0 < s)
    (hj : 25*j ≤ 2*s) (ha : 9*alpha < 10*s) : 11*(j*alpha) < s*s := by
  have h1 : (25*j)*(9*alpha) ≤ (2*s)*(10*s) := Nat.mul_le_mul hj (Nat.le_of_lt ha)
  have h2 : 225*(j*alpha) ≤ 20*(s*s) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h1
  have hpos : 0 < s*s := Nat.mul_pos hs hs
  omega

-- Descendants retain enough paired representatives.
theorem paired_ratio (m R s v p : Nat) (hR : m+15 ≤ 5*R)
    (hs : R ≤ s) (hv : 400*v ≤ 37*m+200)
    (hp : s ≤ p+v) : 43*s ≤ 80*p := by omega

theorem paired_square (s p : Nat) (hp : 43*s ≤ 80*p) : 2*(s*s) ≤ 7*(p*p) := by
  have h1 : (43*s)*(43*s) ≤ (80*p)*(80*p) := Nat.mul_le_mul hp hp
  have h2 : 1849*(s*s) ≤ 6400*(p*p) := by
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h1
  omega

-- End of the 1/9-surplus descent, with R=ceil(m/5)+3.
theorem balanced_endpoint (m s R : Nat) (hm : 2^18 ≤ m)
    (hs : m ≤ 2*s+1) (hR : 5*R ≤ m+20)
    (hend : 2*(s*(s+1)) ≤ 11*(R*R)+2*R) : False := by
  have hR' : 24*R ≤ 5*m := by omega
  have hRm : R ≤ m := by omega
  have hsq : (24*R)*(24*R) ≤ (5*m)*(5*m) := Nat.mul_le_mul hR' hR'
  have hss : m*m ≤ (2*s+1)*(2*s+1) := Nat.mul_le_mul hs hs
  have hsq' : 576*(R*R) ≤ 25*(m*m) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hsq
  have hss' : m*m ≤ 4*(s*s)+4*s+1 := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add] at hss
    simp only [Nat.one_mul, Nat.mul_one] at hss
    have hident : (2*s)*(2*s) = 4*(s*s) := by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    rw [hident] at hss
    omega
  have hlarge : 2305*m ≤ 26*(m*m) := by
    have hh := Nat.mul_le_mul_right m (show 2305 ≤ 26*m by omega)
    simpa [Nat.mul_assoc] using hh
  rw [Nat.mul_add, Nat.mul_one] at hend
  omega

#print axioms extraction_payment
#print axioms aggregate_gap
#print axioms dense_box
#print axioms prefix_reserve
#print axioms prefix_loss
#print axioms deletion_gain
#print axioms mean_gate
#print axioms radius_gate
#print axioms paired_ratio
#print axioms paired_square
#print axioms balanced_endpoint
end RankOneDense80
