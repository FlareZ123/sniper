import Std.Tactic

namespace SunCarriers44

theorem factor_bound (a b c : Nat) (ha : c ≤ a) (hb : c ≤ b) :
    c * (a + b) ≤ a * b + c * c := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hb
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm x c]
  omega

-- A factor pair with both factors at least B collides well below n.
theorem balanced_pair_small (R B n d q r : Nat)
    (hB : 4*R+4 = B) (hR : 0 < R) (hn : 2*B ≤ n)
    (hd : d ≤ R*n) (hq : B ≤ q) (hr : B ≤ r)
    (hprod : q*r = 2*d) : q+r ≤ n := by
  have h := factor_bound q r B hq hr
  have h1 := Nat.mul_le_mul_left 2 hd
  have h2 := Nat.mul_le_mul_right n (show 4*R ≤ B by omega)
  have h3 := Nat.mul_le_mul_left B hn
  simp only [Nat.mul_assoc] at *
  have h4 : 4*(R*n) ≤ B*n := by
    simpa [Nat.mul_assoc] using h2
  have h5 : 2*(B*B) ≤ B*n := by
    simpa [Nat.mul_left_comm, Nat.mul_assoc] using h3
  have hs : B*(q+r) ≤ B*n := by omega
  exact Nat.le_of_mul_le_mul_left hs (by omega)

-- If x <= y and t >= 1, replacing (x*t,y) with (x,y*t)
-- does not lower the sum. This is the exact minimization core.
theorem transfer_to_larger (x y t : Nat) (hxy : x ≤ y) (ht : 1 ≤ t) :
    x*t+y ≤ x+y*t := by
  obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le hxy
  obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le ht
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one]
  omega

theorem dyadic_min_pair (h P q t : Nat) (hh : h = q*t)
    (ht : 1 ≤ t) (hq : q ≤ 2*P) :
    h+2*P ≤ q+2*P*t := by
  subst h
  exact transfer_to_larger q (2*P) t hq ht

theorem large_odd_min_without_Q (Q c q t : Nat) (hc : c = q*t)
    (ht : 1 ≤ t) (hQ : 2*c ≤ Q) :
    Q+2*c ≤ q+2*Q*t := by
  have h := Nat.mul_le_mul_left (2*Q) ht
  simp only [Nat.mul_one] at h
  omega

theorem large_odd_min_with_Q (Q c z t : Nat) (hc : c = z*t)
    (hz : 1 ≤ z) (ht : 2*t ≤ Q) :
    Q+2*c ≤ Q*z+2*t := by
  have h := transfer_to_larger (2*t) Q z ht hz
  subst c
  simpa [Nat.mul_assoc, Nat.mul_comm z t, Nat.add_comm] using h

theorem dyadic_gap (n B L P h : Nat)
    (hP : n ≤ 2*B*P) (hh : h < B) (hL : 8*B*L ≤ n)
    (hLB : 2*B*B ≤ n) (hB : 0 < B) :
    h+2*L ≤ 2*P := by
  have h1 := Nat.mul_le_mul_right L (show 2*B ≤ 8*B by omega)
  have h2 : B*(h+2*L) ≤ 2*B*P := by
    have hb := Nat.mul_le_mul_left B (show h ≤ B by omega)
    simp only [Nat.mul_add, Nat.mul_assoc] at *
    have hb2 : B*(2*L) = 2*(B*L) := by simp [Nat.mul_left_comm]
    have hb3 : 2*B*P = B*(2*P) := by simp [Nat.mul_left_comm, Nat.mul_assoc]
    omega
  apply Nat.le_of_mul_le_mul_left (c := B)
  · simpa [Nat.mul_left_comm, Nat.mul_assoc] using h2
  · exact hB

theorem dyadic_carrier_close (n B h P : Nat)
    (hh : h < B) (hc : 2*n+1 ≤ h+2*P) : n ≤ P+B := by omega

theorem odd_carrier_close (n B Q c : Nat)
    (hc : 2*c < B) (hn : 2*n+1 ≤ Q+2*c) : n ≤ (Q+1)/2+B := by omega

theorem cofactor_half (m b t : Nat) (hm : m = t*b) (ht : 2 ≤ t) : 2*b ≤ m := by
  rw [hm]
  exact Nat.mul_le_mul_right b ht

-- Iterate the doubling argument, independent of any asymptotic assumption.
theorem doubling_chain (x : Nat → Nat) (h0 : 1 ≤ x 0)
    (hd : ∀ i, 2*x i ≤ x (i+1)) (k : Nat) : 2^k ≤ x k := by
  induction k with
  | zero => simpa using h0
  | succ k ih =>
    rw [Nat.pow_succ]
    have hm := Nat.mul_le_mul_left 2 ih
    have hs := hd k
    omega

#print axioms balanced_pair_small
#print axioms transfer_to_larger
#print axioms dyadic_min_pair
#print axioms large_odd_min_without_Q
#print axioms large_odd_min_with_Q
#print axioms dyadic_gap
#print axioms dyadic_carrier_close
#print axioms odd_carrier_close
#print axioms cofactor_half
#print axioms doubling_chain

end SunCarriers44
