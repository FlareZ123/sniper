import Std

-- h=a+ib and h'=c+id: exact difference between the squared
-- moduli of the two opposite endpoint coefficients of h+i h'.
theorem endpoint_coefficient_difference (a b c d : Rat) :
    ((a-d)^2+(b+c)^2)-((a+d)^2+(b-c)^2) = -4*(a*d-b*c) := by
  grind

theorem endpoint_order_reversal (a b c d : Rat) (h : 0 < a*d-b*c) :
    (a-d)^2+(b+c)^2 < (a+d)^2+(b-c)^2 := by grind

-- Opposite endpoint coefficients cannot have the reversed modulus
-- ordering if every root of the Laurent polynomial is inside the unit disk.
theorem unit_product_bound (xs : List Rat)
    (h : ∀ a ∈ xs, 0 <= a ∧ a <= 1) : 0 <= xs.prod ∧ xs.prod <= 1 := by
  induction xs with
  | nil => simp; grind
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.prod_cons]
    constructor
    · exact Rat.mul_nonneg ha.1 ht.1
    · have h1 := Rat.mul_nonneg (by grind : 0 <= 1-a) ht.1
      grind

-- The first nontrivial forward-heat perturbation of u^m has
-- positive u^(m-2) coefficient, incompatible with real roots of sum 0.
theorem heat_second_coeff_positive (m : Rat) (hm : 1 < m) :
    0 < m*(m-1) := Rat.mul_pos (by grind) (by grind)

theorem centered_second_coeff (s q : Rat) (hs : s = 0) (hq : 0 <= q) :
    s*s-q <= 0 := by subst s; grind

-- The strict opposite endpoint margin from Gaussian log-slope.
theorem margin_from_squared_gap (p q h C : Rat)
    (hp : 0 <= p) (_hq : 0 <= q) (hh : 0 < h) (hC : 0 < C)
    (hs : p+q <= C) (hg : C*h <= p*p-q*q) : h <= p-q := by
  by_cases hn : h <= p-q
  · exact hn
  · have hd : 0 < h-(p-q) := by grind
    have h1 := Rat.mul_pos hC hd
    have h0 := Rat.mul_pos hC hh
    have hpq : 0 <= p-q := by
      by_cases hpq0 : 0 <= p-q
      · exact hpq0
      · have hk := Rat.mul_nonneg (by grind : 0 <= q-p) (by grind : 0 <= p+q)
        grind
    have h2 := Rat.mul_nonneg (by grind : 0 <= C-p-q) hpq
    grind

#print axioms endpoint_coefficient_difference
#print axioms endpoint_order_reversal
#print axioms unit_product_bound
#print axioms heat_second_coeff_positive
#print axioms centered_second_coeff
#print axioms margin_from_squared_gap
