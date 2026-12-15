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

/-- The private support count gives the projected rank lower bound. -/
theorem projected_rank_charge (s e d t h r q : Nat)
    (hr : h+d ≤ s+t)
    (hi : 2*s ≤ 2*r+5*h+q)
    (hb : 4*r+2*q < e+1) : 10*d < 10*t+6*s+(e+1) := by
  omega

/-- Integer-scaled exact numerical margins for c=777/2000, x=3263/10000. -/
theorem slope_radical_margin :
    48*(12230 : Int)^2 < 21*20000^2 ∧
    4*(12230 : Int)^2 < 3*20000^2/2 ∧
    21*20000^2-48*(12230 : Int)^2 > (7*6737-12230)^2 := by decide

/-- The endpoint quadratic is positive, with denominator 80000000000. -/
theorem slope_endpoint_margin :
    8*(8850 : Int)*(38850-8850)-11150^2 > 0 ∧
    8*(15376 : Int)*(38850-15376)-27465^2-2*32630^2 > 0 := by decide

#print axioms projected_rank_charge
#print axioms slope_radical_margin
#print axioms slope_endpoint_margin
