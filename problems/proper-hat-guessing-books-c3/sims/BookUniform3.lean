import Std

/-! Arithmetic kernel for the large-dimension proper-book proof.
All inequalities are cross-multiplied natural-number statements. The
ordinary projection recurrence and analytic Loomis--Whitney estimates are
proved or cited in the accompanying manuscript, not assumed as axioms here. -/
namespace BookUniform3

set_option maxHeartbeats 1000000

/-- The middle-interval secant estimate has a strictly positive margin. -/
theorem middle_gap (k d A C B t : Nat)
    (hk : 37 ≤ k) (hd : d + 1 = k)
    (hA : 3*C < 5*A) (hB : d*B = C) (ht : 12*t ≤ C) :
    k*B + 2*t < 2*A := by
  have hd' : 36*k ≤ 37*d := by omega
  have h1 := Nat.mul_le_mul_right B hd'
  have h2 : 36*(k*B) ≤ 37*C := by simpa [Nat.mul_assoc, hB] using h1
  omega

/-- Every large-index hull vertex lies below the 39/(20k) ray. -/
theorem vertex_ray (k j V y T delta : Nat)
    (hk : 37 ≤ k) (hj : k ≤ j+6)
    (hV : V = (j+1)*y) (hT : 5*T ≤ 2*V) (hD : T+delta=V) :
    20*k*y ≤ 39*delta := by
  have ha : 100*k ≤ 117*(j+1) := by omega
  have hb : 100*k*y ≤ 117*(j+1)*y := Nat.mul_le_mul_right y ha
  have hc : 117*(j+1)*y = 117*V := by rw [hV, Nat.mul_assoc]
  rw [hc] at hb
  have hbd : 100*(k*y) ≤ 117*V := by simpa [Nat.mul_assoc] using hb
  have hfin : 5*(20*(k*y)) ≤ 5*(39*delta) := by omega
  simpa [Nat.mul_assoc] using Nat.le_of_mul_le_mul_left hfin (by decide : 0 < 5)

/-- Uniform power bound for the small-index intercept. -/
theorem small_vertex (k j : Nat) (hk : 37 ≤ k) (hj : j+7 ≤ k) :
    (j+1)^(j-1)*k^7 ≤ k^(k-1) := by
  have hpos : 0 < k := by omega
  have hbase : j+1 ≤ k := by omega
  have hexp : j-1 ≤ k-8 := by omega
  have h1 : (j+1)^(j-1) ≤ k^(j-1) := Nat.pow_le_pow_left hbase _
  have h2 : k^(j-1) ≤ k^(k-8) := Nat.pow_le_pow_right hpos hexp
  have h3 := Nat.mul_le_mul_right (k^7) (Nat.le_trans h1 h2)
  rw [← Nat.pow_add] at h3
  have h4 : k-8+7 = k-1 := by omega
  simpa [h4] using h3

/-- The two secant inequalities imply the claimed small excess. -/
theorem excess_raw (k delta beta t : Nat)
    (h : 20*k + 40*delta ≤ 39*delta + 20*k*beta + 40*t) :
    delta ≤ 20*k*beta + 40*t := by omega

/-- The last rational comparison in the small-slice theorem. -/
theorem excess_scaled (k K delta beta t : Nat)
    (hk : 37 ≤ k) (hK : k^9 ≤ K) (ht : t ≤ k^2)
    (hb : beta*k^7 ≤ K) (hd : delta ≤ 20*k*beta + 40*t) :
    delta*k^5 ≤ K := by
  have hpos : 0 < k := by omega
  have h1 : 20*k*beta*k^5*k ≤ 20*K := by
    have h := Nat.mul_le_mul_left 20 hb
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have h2a : 40*t*k^5*k ≤ 40*k^8 := by
    have h := Nat.mul_le_mul_left 40 (Nat.mul_le_mul_right (k^5*k) ht)
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have h2b : 40*k^8 ≤ 2*K := by
    have h20 : 20 ≤ k := by omega
    have h := Nat.mul_le_mul_right (k^8) h20
    have hh : 20*k^8 ≤ k^9 := by simpa [Nat.pow_succ, Nat.mul_comm] using h
    have h' := Nat.mul_le_mul_left 2 (Nat.le_trans hh hK)
    simpa [← Nat.mul_assoc] using h'
  have hh := Nat.mul_le_mul_right (k^5*k) hd
  have hs : delta*k^5*k ≤ 20*k*beta*k^5*k + 40*t*k^5*k := by
    simpa [Nat.add_mul, Nat.mul_assoc] using hh
  have h3 : delta*k^5*k ≤ 22*K := by omega
  have h22 : 22*K ≤ k*K := Nat.mul_le_mul_right K (by omega)
  have h4 := Nat.le_trans h3 h22
  exact Nat.le_of_mul_le_mul_right (by simpa [Nat.mul_comm k K] using h4) hpos

/-- The selected minimum slice is on the small rather than reflected side. -/
theorem reflected_exclusion (k K L t n y D : Nat)
    (hk : 37 ≤ k) (hK : 0 < K)
    (hL : 5*L ≤ 2*K) (hav : (k+1)*n ≤ k*K+L+t)
    (hy : n+y = K+L+t) (hD : D*k^5 ≤ K) :
    L+D < y := by
  by_cases h : L+D < y
  · exact h
  have h' : y ≤ L+D := by omega
  have hn : K+t ≤ n+D := by omega
  have h1 := Nat.mul_le_mul_left (k+1) hn
  have h2 : (k+1)*K+(k+1)*t ≤ (k+1)*n+(k+1)*D := by
    simpa [Nat.mul_add] using h1
  have h3 : K ≤ L+(k+1)*D := by
    have h4 : t ≤ (k+1)*t := by
      simpa using Nat.mul_le_mul_right t (by omega : 1 ≤ k+1)
    simp [Nat.add_mul] at h2
    simp [Nat.add_mul] at hav ⊢
    omega
  have h10 : 10*k ≤ k*k := Nat.mul_le_mul_right k (by omega)
  have h5 : 5*(k+1) ≤ k*k := by omega
  have hpow : k*k ≤ k^5 := by
    simpa [Nat.pow_succ] using Nat.pow_le_pow_right (by omega : 0 < k) (by decide : 2 ≤ 5)
  have hp := Nat.le_trans h5 hpow
  have hh := Nat.mul_le_mul_right D hp
  have hh' : 5*((k+1)*D) ≤ K := by
    exact Nat.le_trans (by simpa [Nat.mul_assoc] using hh) (by simpa [Nat.mul_comm] using hD)
  omega

/-- The total discarded mass is too small to hide any shared palette color. -/
theorem collision_margin (k K D : Nat)
    (hk : 37 ≤ k) (hK : 0 < K) (hD : D*k^5 ≤ K) :
    k*((1+16*k^3)*D) < K := by
  by_cases h0 : D=0
  · simp [h0, hK]
  have hpos : 0 < D := by omega
  have hpowpos : 0 < k^3 := Nat.pow_pos (by omega)
  have h1 : 37*k^3 ≤ k*k^3 := Nat.mul_le_mul_right _ hk
  have h2 : 1+16*k^3 < k*k^3 := by omega
  have h3 := Nat.mul_lt_mul_of_pos_left h2 (by omega : 0 < k)
  have h4 : k*(1+16*k^3) < k^5 := by
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h3
  have h5 := Nat.mul_lt_mul_of_pos_right h4 hpos
  exact Nat.lt_of_lt_of_le (by simpa [Nat.mul_assoc] using h5) (by simpa [Nat.mul_comm] using hD)

#print axioms middle_gap
#print axioms vertex_ray
#print axioms small_vertex
#print axioms excess_raw
#print axioms excess_scaled
#print axioms reflected_exclusion
#print axioms collision_margin
end BookUniform3
