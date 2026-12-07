import Std
abbrev Q := Rat

-- Half-sum pair identity, with the diagonal value 32a^6.
theorem pair_expansion (a b : Q) :
    (a+b)^6 + (a-b)^6 = 2*(a^6+b^6+15*(a^4*b^2+a^2*b^4)) := by grind

theorem diagonal_expansion (a : Q) : ((a+a)^6+(a-a)^6)/2 = 32*a^6 := by grind

-- If sigma_j=b-(n*b-1)*t_j, the nonnegativity tests reduce to linear bounds.
theorem offdiag_product (b k p q : Q) :
    (b-k*p)*(b-k*q)-k*k*p*q = b*(b-k*(p+q)) := by grind

theorem degree_capacity (m b k t : Q) :
    (m-1)*(b-k*t)-k*t = (m-1)*b-m*k*t := by grind

theorem cost_to_capacity (m n c t : Q) (hc : c ≠ 0) :
    c * ((m-1)*(m/c) - m*(n*m/c-1)*t) = m*((m-1)-(n*m-c)*t) := by grind

theorem cost_to_opposite (m n c p q b k : Q)
    (hb : c*b = m) (hk : c*k = n*m-c) :
    c * (b-k*(p+q)) = m-(n*m-c)*(p+q) := by grind

theorem sigma_positive (b k t m : Q) (hm : 1 < m) (hb : 0 < b)
    (h : m*k*t ≤ (m-1)*b) : 0 < b-k*t := by
  have h2 : m*(b-k*t) ≥ b := by grind
  have h3 : 0 < m*(b-k*t) := by grind
  by_cases hh : 0 < b-k*t
  · exact hh
  · have hh2 : b-k*t ≤ 0 := by grind
    have hh3 := Rat.mul_le_mul_of_nonneg_left hh2 (show 0 ≤ m by grind)
    grind

theorem min_weight_gain_cleared (u w g : Q) (huw : u ≤ w)
    (hu : 0 ≤ u) (hg1 : g ≤ 1) : w*w+g*u^2-(1+g)*u*w ≥ 0 := by
  have h1 : g*u ≤ u := by
    have h := Rat.mul_le_mul_of_nonneg_right hg1 hu
    grind
  have h2 := Rat.mul_nonneg (show 0 ≤ w-u by grind) (show 0 ≤ w-g*u by grind)
  grind

theorem bipyramid_uniform_cost :
    (20:Q)-3/(3/10) = 10 ∧ (20:Q)-4/(13/30) = 140/13 ∧ (140:Q)/13 < 11 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide_cbv

theorem bipyramid_box : (1:Q)+(4/6) = 5/3 ∧ (5/3:Q)*(3/80) = 1/16 := by
  constructor <;> decide_cbv

theorem bipyramid_all_ratios_cleared (t u : Q) (ht2 : t ≤ 1/2) (hu2 : u ≤ 1/2) :
    (20-14)*t ≤ 3 ∧ (20-12)*u ≤ 4 := by constructor <;> grind

#print axioms pair_expansion
#print axioms diagonal_expansion
#print axioms offdiag_product
#print axioms degree_capacity
#print axioms cost_to_capacity
#print axioms cost_to_opposite
#print axioms sigma_positive
#print axioms min_weight_gain_cleared
#print axioms bipyramid_uniform_cost
#print axioms bipyramid_box
#print axioms bipyramid_all_ratios_cleared
