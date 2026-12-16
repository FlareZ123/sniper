import Std

namespace RankOneSpectral80

-- Aggregate coset deficit survives deletion of used antipodal orbits.
theorem orbit_reserve (x y b J i : Nat)
    (hx : b+8*J ≤ 2*x) (hi : i < J) (hy : x ≤ y+4*i+1) : b+6 ≤ 2*y := by omega

-- Every proper kernel with at least three occupied cosets has a 5/4 gap.
theorem aggregate_gap (a c k h : Nat) (hk : 3 ≤ k)
    (ha : 8*c ≤ a) (hc : 2*a ≤ k*h+c) : 5*a ≤ 4*((k-1)*h) := by
  have h3 : 3*h ≤ k*h := Nat.mul_le_mul_right h hk
  have hm : (k-1)*h + h = k*h := by
    calc
      (k-1)*h+h = (k-1)*h+1*h := by simp
      _ = ((k-1)+1)*h := by rw [Nat.add_mul]
      _ = k*h := by congr 1; omega
  omega

-- Kneser and periodicity turn aggregate expansion into a pair-sum loss.
theorem pair_sum (x y b h c : Nat)
    (hp : h ≤ b) (hk : 2*(x+y) ≤ b+h+2*c) : x+y ≤ b+c := by omega

-- Three symmetric fibers cannot have doubling at most 133/64.
theorem three_fibers (a b x y z c : Nat)
    (ha : a = 2*x+y) (h0 : 0 < a) (hc : 8*c ≤ a)
    (_hx : 2*x ≤ z) (hy : 2*y ≤ z)
    (hs : 6*x+2*y+z ≤ b+5*c) : 133*a < 64*b := by omega

-- Positive weights in the short progression do not wrap in the span.
theorem no_wrap (s n w : Nat) (hs : 769 ≤ s)
    (hn : 297*(s*s) ≤ 512*n) (hw : 64*w ≤ 37*(s*s)+96*s) : w < n := by
  have hsq : 769*s ≤ s*s := Nat.mul_le_mul_right s hs
  omega

-- Word-ball slope and averaging give a strict deletion surplus.
theorem deletion_gain (s alpha e : Nat) (hs : 60736 ≤ s)
    (he : 5*s ≤ 64*e+63) (hg : 2*s+e ≤ 2*alpha+72) : 27*s ≤ 26*alpha := by omega

-- A small deletion boundary forbids the indicated word-ball saturation.
theorem radius_gate (s j alpha : Nat) (hs : 0 < s)
    (hj : 10*j ≤ s) (ha : 26*alpha < 27*s) : 8*(j*alpha) < s*s := by
  have h1 : (10*j)*(26*alpha) ≤ s*(27*s) := Nat.mul_le_mul hj (Nat.le_of_lt ha)
  have h2 : 260*(j*alpha) ≤ 27*(s*s) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h1
  have hpos : 0 < s*s := Nat.mul_pos hs hs
  omega

-- The endpoint inequalities of balanced descent cannot both hold.
theorem balanced_endpoint (m s R : Nat) (hm : 2^22 ≤ m)
    (hs : m ≤ 2*s+1) (hR : 15*R ≤ 2*m+60)
    (hend : s*(s+1) ≤ 14*(R*R)+R) : False := by
  have hR' : 2000*R ≤ 267*m := by omega
  have hRm : R ≤ m := by omega
  have hsq : (2000*R)*(2000*R) ≤ (267*m)*(267*m) := Nat.mul_le_mul hR' hR'
  have hss : m*m ≤ (2*s+1)*(2*s+1) := Nat.mul_le_mul hs hs
  have hsq' : 4000000*(R*R) ≤ 71289*(m*m) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hsq
  have hss' : m*m ≤ 4*(s*s)+4*s+1 := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add] at hss
    simp only [Nat.one_mul, Nat.mul_one] at hss
    have hident : (2*s)*(2*s) = 4*(s*s) := by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    rw [hident] at hss
    omega
  have hlarge : 16000002*m ≤ 7816*(m*m) := by
    have hh := Nat.mul_le_mul_right m (show 16000002 ≤ 7816*m by omega)
    simpa [Nat.mul_assoc] using hh
  rw [Nat.mul_add, Nat.mul_one] at hend
  omega

#print axioms orbit_reserve
#print axioms aggregate_gap
#print axioms pair_sum
#print axioms three_fibers
#print axioms no_wrap
#print axioms deletion_gain
#print axioms radius_gate
#print axioms balanced_endpoint
end RankOneSpectral80
