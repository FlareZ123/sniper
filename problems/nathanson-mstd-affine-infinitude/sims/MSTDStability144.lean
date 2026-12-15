import Lean

/-- The incidence estimate for the untouched pair count is linear. -/
theorem mixed_rank_charge (k s e z d t r : Nat)
    (hk : k = 2*s+e+z)
    (ht : t+d ≤ s+e)
    (hr : s ≤ r+3*t)
    (hm : 4*r < e+1) : 12*d < 4*k+9*e+1 := by
  omega

/-- Exact half-dimension arithmetic, after polynomial expansion. -/
theorem half_dim_final (k m d r : Int)
    (_hk : k ≥ 1) (hm : m ≥ 0) (hd : r = k-2*m)
    (he : r = 2*d+2-k)
    (hf : (r-3)*(k+2*m)+2 < 0) : 2*d ≤ k := by
  by_cases h : 2*d ≤ k
  · exact h
  · have hr : r-3 ≥ 0 := by omega
    have hkm : k+2*m ≥ 0 := by omega
    have hh : (r-3)*(k+2*m) ≥ 0 := Int.mul_nonneg hr hkm
    omega

/-- If all squared mass is bounded by the maximum times total mass,
    exceeding half the square forces the maximum to exceed half. -/
theorem max_mass (s m Q : Int) (hm : m ≥ 0) (hQ : Q ≤ s*m)
    (hbig : 2*Q > m*m) : 2*s > m := by
  by_cases h : 2*s > m
  · exact h
  · have h' : m-2*s ≥ 0 := by omega
    have hh : (m-2*s)*m ≥ 0 := Int.mul_nonneg h' hm
    have hid : (m-2*s)*m = m*m-2*(s*m) := by grind
    omega

#print axioms mixed_rank_charge
#print axioms half_dim_final
#print axioms max_mass

/-- Component connectivity replaces the private-column charge. -/
theorem mixed_component_charge (k s e z d h u v : Nat)
    (hk : k = 2*s+e+z)
    (hh : h+d ≤ s+e)
    (hc : s+e ≤ 3*h+u+v+1)
    (huv : 4*(u+v) < e+1) : 12*d < 4*k+5*e+5 := by
  omega

/-- Positive companion imbalance cancels all but one sixth of the leftover
    square: the identity is 2 t^2 - 12 a t + 18 a^2 + 6 b^2. -/
theorem companion_budget (a b n t : Int)
    (ha : a ≥ 0) (hn : a+b+n ≤ t) :
    6*(2*a*n-(a-b)*(a-b)) ≤ 2*t*t := by
  have h1 : a*(t-a-b-n) ≥ 0 := Int.mul_nonneg ha (by omega)
  have h2 : (t-3*a)*(t-3*a) ≥ 0 := by simpa [Int.pow_succ] using Int.sq_nonneg (t-3*a)
  have h3 : b*b ≥ 0 := by simpa [Int.pow_succ] using Int.sq_nonneg b
  have h4 : 2*t*t-6*(2*a*n-(a-b)*(a-b)) =
      2*(t-3*a)*(t-3*a)+6*b*b+12*(a*(t-a-b-n)) := by grind
  have h5 : 2*(t-3*a)*(t-3*a) = 2*((t-3*a)*(t-3*a)) := by grind
  have h6 : 6*b*b = 6*(b*b) := by grind
  omega

#print axioms mixed_component_charge
#print axioms companion_budget
