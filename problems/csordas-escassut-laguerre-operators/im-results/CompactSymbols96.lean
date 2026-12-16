import Std

set_option maxRecDepth 1000

/-- Each root in a bounded interval has a reciprocal-square mass lower bound. -/
theorem mass_term_bound (x R w : Rat) (hw : 0 ≤ w)
    (hx : x^2 ≤ R^2) (hm : (1+x^2)*w = 1) :
    1 ≤ (1+R^2)*w := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ R^2-x^2) hw
  grind

/-- Finite indexed roots can be counted by the sum of their masses. -/
theorem mass_count_le (ws : List Rat) (B : Rat)
    (h : ∀ w ∈ ws, 1 ≤ B*w) :
    (ws.length : Rat) ≤ B*ws.sum := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have h1 := h w (by simp)
    have h2 := ih (fun u hu => h u (by simp [hu]))
    simp only [List.length_cons, List.sum_cons]
    grind

/-- A uniformly bounded inverse-square mass bounds individual multiplicities. -/
theorem multiplicity_fraction_bound (ell b mass n eps : Rat)
    (h : ell ≤ (1+b^2)*mass) (hb : (1+b^2)*(mass+1) ≤ eps*n) :
    ell ≤ eps*n := by
  by_cases hb0 : 0 ≤ b
  · have hs : 0 ≤ b*b := Rat.mul_nonneg hb0 hb0
    grind
  · have hbn : 0 ≤ -b := by grind
    have hs : 0 ≤ (-b)*(-b) := Rat.mul_nonneg hbn hbn
    grind

/-- The anchor-subtracted reciprocal has the usual exact numerator. -/
theorem reciprocal_difference_numerator (t i r : Rat) :
    (i-r) - (t-r) = i-t := by grind

#print axioms mass_term_bound
#print axioms mass_count_le
#print axioms multiplicity_fraction_bound
#print axioms reciprocal_difference_numerator
