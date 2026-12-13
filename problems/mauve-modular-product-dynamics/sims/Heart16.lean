import Std

namespace Heart16

def heart (a b : Nat) := (a*b) % (a+b)

theorem heart_comm (a b : Nat) : heart a b = heart b a := by
  simp [heart, Nat.mul_comm, Nat.add_comm]

theorem scale (d a b : Nat) : heart (d*a) (d*b) = d * ((d*a*b) % (a+b)) := by
  unfold heart
  rw [← Nat.mul_add]
  rw [show d*a*(d*b) = d*(d*a*b) by ac_rfl]
  exact Nat.mul_mod_mul_left d (d*a*b) (a+b)

theorem scale_criterion {d a b c : Nat} (hd : 0 < d) :
    heart (d*a) (d*b) = d*c ↔ (d*a*b) % (a+b) = c := by
  rw [scale]
  exact ⟨fun h => Nat.eq_of_mul_eq_mul_left hd h, fun h => congrArg (d * ·) h⟩

theorem no_two_cycle {a b : Nat} (ha : heart a b = a) (hb : heart b a = b) : a = b := by
  rw [heart_comm a b] at ha
  exact ha.symm.trans hb

theorem gcd_monotone (a b : Nat) : a.gcd b ∣ b.gcd (heart a b) := by
  apply Nat.dvd_gcd (Nat.gcd_dvd_right a b)
  unfold heart
  exact (Nat.dvd_mod_iff (Nat.dvd_add (Nat.gcd_dvd_left a b) (Nat.gcd_dvd_right a b))).mpr (Nat.dvd_mul_right_of_dvd (Nat.gcd_dvd_left a b) b)

theorem affine_coprime {M x y k : Nat} (h : y = x + k) (hk : k ∣ M) :
    Nat.Coprime (M*x+1) (M*y+1) := by
  rw [Nat.Coprime, Nat.gcd_eq_one_iff]
  intro c hc1 hc2
  have hdiff : c ∣ M*k := by
    subst y
    rw [Nat.mul_add, Nat.add_right_comm] at hc2
    exact (Nat.dvd_add_iff_right hc1).mpr hc2
  have hMM : c ∣ M*M := Nat.dvd_trans hdiff (Nat.mul_dvd_mul_left M hk)
  have hMX : c ∣ (M*x)*(M*x) := by
    have heq : (M*x)*(M*x) = (M*M)*(x*x) := by ac_rfl
    rw [heq]
    exact Nat.dvd_mul_right_of_dvd hMM (x*x)
  have h3 : c ∣ (M*x+1)*(M*x) := Nat.dvd_mul_right_of_dvd hc1 _
  have h4 : c ∣ M*x := by
    rw [Nat.add_mul, Nat.one_mul] at h3
    exact (Nat.dvd_add_iff_right hMX).mpr h3
  have h5 : c ∣ 1 := (Nat.dvd_add_iff_right h4).mpr hc1
  exact Nat.dvd_one.mp h5

theorem coprime_product_sum {a b : Nat} (h : Nat.Coprime a b) :
    Nat.Coprime (a*b) (a+b) := by
  have ha : Nat.Coprime a (a+b) := by simpa [Nat.Coprime] using h
  have hb : Nat.Coprime b (a+b) := by
    simpa [Nat.Coprime, Nat.gcd_comm b a] using h.symm
  exact Nat.Coprime.mul_left ha hb

theorem doubled_gcd {u v : Nat} (h : Nat.Coprime u v) :
    Nat.gcd (2*u) (2*v) = 2 := by
  rw [Nat.gcd_mul_left, h, Nat.mul_one]

theorem invalid_triple (d : Nat) (hd : 0 < d) : heart (d*2) (d*2) ≠ d*1 := by
  intro h
  have heq := (scale_criterion hd).mp h
  omega

theorem invalid_four (d : Nat) (hd : 0 < d) :
    ¬ (heart (d*11) (d*14) = d*13 ∧ heart (d*13) (d*12) = d*11) := by
  intro h
  have h1 := (scale_criterion hd).mp h.1
  have h2 := (scale_criterion hd).mp h.2
  omega

#print axioms heart_comm
#print axioms scale
#print axioms scale_criterion
#print axioms no_two_cycle
#print axioms gcd_monotone
#print axioms affine_coprime
#print axioms coprime_product_sum
#print axioms doubled_gcd
#print axioms invalid_triple
#print axioms invalid_four
end Heart16
