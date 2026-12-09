import Std

/-! Scalar obligations for the two-deletion subset-sum obstruction.
The Fourier and combinatorial reductions are in the accompanying manuscript. -/
namespace DoublePuncture81

theorem even_case_bound (k d n : Nat) (hd : 0 < d)
    (hn : 2*k+1 <= n-2) (heq : d*(n-2) = k*(k-1))
    (hk : 2 <= k) : 2*d < k := by
  by_cases h : 2*d < k
  · exact h
  have h1 : k <= 2*d := by omega
  have h2 := Nat.mul_le_mul_right d hn
  have h3 := Nat.mul_le_mul_right k h1
  rw [← Nat.mul_comm d (2*k+1)] at h2
  have h2' : d*(2*k+1) <= k*(k-1) := by simpa [Nat.mul_comm, heq] using h2
  have h4 : k*(k-1) < k*k := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  have h5 : d*(2*k+1) = 2*d*k+d := by
    simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  omega

theorem odd_case_bound (k d n : Nat) (hd : 0 < d)
    (hn : 2*k+1 <= n-2) (heq : (d+1)*(n-2) = k*(k+1))
    (hk : 2 <= k) : 2*d+1 < k := by
  by_cases h : 2*d+1 < k
  · exact h
  have h1 : k+1 <= 2*(d+1) := by omega
  have h2 := Nat.mul_le_mul_right (d+1) hn
  have h2' : (d+1)*(2*k+1) <= k*(k+1) := by
    calc
      _ = (2*k+1)*(d+1) := Nat.mul_comm ..
      _ <= (n-2)*(d+1) := h2
      _ = (d+1)*(n-2) := Nat.mul_comm ..
      _ = _ := heq
  have h3 := Nat.mul_le_mul_left k h1
  have h4 : (d+1)*(2*k+1) = k*(2*(d+1))+(d+1) := by
    simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm]
  omega

theorem even_case_one (d n : Nat) (hd : 0 < d)
    (heq : d*(n-2) = (2*d+1)*(2*d)) : n-2 = 4*d+2 := by
  have h : (2*d+1)*(2*d) = d*(4*d+2) := by
    grind
  rw [h] at heq
  exact Nat.eq_of_mul_eq_mul_left hd heq

theorem even_case_two_divides (d n : Nat)
    (heq : d*(n-2) = (2*d+2)*(2*d+1)) : d ∣ 2 := by
  have h : (2*d+2)*(2*d+1) = d*(4*d+6)+2 := by
    grind
  rw [h] at heq
  have h1 : d ∣ d*(4*d+6)+2 := ⟨n-2, heq.symm⟩
  exact (Nat.dvd_add_iff_right (Nat.dvd_mul_right d (4*d+6))).mpr h1

theorem odd_case_two (d n : Nat)
    (heq : (d+1)*(n-2) = (2*d+2)*(2*d+3)) : n-2 = 4*d+6 := by
  have h : (2*d+2)*(2*d+3) = (d+1)*(4*d+6) := by
    grind
  rw [h] at heq
  exact Nat.eq_of_mul_eq_mul_left (by omega) heq

-- Equal signed binomial transforms and equal differences force equal coefficients.
theorem rigid_counts (a b c u v w u' v' w' : Int)
    (hpos : 0 < a+2*b+c) (htot : u+v+w = u'+v'+w')
    (hdiff : u-w = u'-w')
    (hzero : a*u-b*v+c*w = a*u'-b*v'+c*w') : u = u' ∧ w = w' := by
  have h1 : w-w' = u-u' := by omega
  have h2 : v-v' = -2*(u-u') := by omega
  have h3 : (a+2*b+c)*(u-u') = 0 := by
    calc
      _ = a*(u-u') - b*(v-v') + c*(w-w') := by rw [h1,h2]; grind
      _ = 0 := by grind
  have hz : u-u' = 0 := (Int.mul_eq_zero.mp h3).resolve_left (by omega)
  omega

-- The two-term terminal equation cannot vanish when gcd(m-2,p-1)=1.
theorem terminal_divisibility (m s p u : Nat) (hm : 2 <= m)
    (h : u*(m-2) = (p-1)*s) (hc : Nat.Coprime (m-2) (p-1)) :
    p-1 ∣ u := by
  have hd : p-1 ∣ u*(m-2) := ⟨s,h⟩
  exact hc.symm.dvd_of_dvd_mul_right hd

#print axioms even_case_bound
#print axioms odd_case_bound
#print axioms even_case_one
#print axioms even_case_two_divides
#print axioms odd_case_two
#print axioms rigid_counts
#print axioms terminal_divisibility
end DoublePuncture81
