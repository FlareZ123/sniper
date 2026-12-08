import Std
namespace GenusLog81

/-- q=1+r is the product over children other than the chosen child.
    Thus (1+u)q-1=r+u(1+r), without subtraction of positive terms. -/
def num (x u r : Rat) : Rat := 2*x*u*(1+r)
def den (x u r : Rat) : Rat := 1+2*x*r+num x u r

theorem child_le_den (x u r : Rat) (hx : 0 ≤ x) (hr : 0 ≤ r) :
    num x u r ≤ den x u r := by
  have h : 0 ≤ 2*x*r := Rat.mul_nonneg (Rat.mul_nonneg (by decide) hx) hr
  unfold den
  grind

theorem leaf_barrier (x u r : Rat) (hx : 0 ≤ x) (hu1 : u ≤ 1) (hr : 1 ≤ r) :
    3 * num x u r ≤ 2 * den x u r := by
  have hr0 : 0 ≤ r := Rat.le_trans (by decide) hr
  have h1 : u*(1+r) ≤ 1*(1+r) := Rat.mul_le_mul_of_nonneg_right hu1 (by grind)
  have h2 : 1*(1+r) ≤ 2*r := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h1 h2) (c := 2*x) (Rat.mul_nonneg (by decide) hx)
  unfold den num
  grind

/-- Same exact derivative inequality for a normalized H message at y=0,
    whose denominator has no extra constant 1. -/
theorem reverse_child_le_den (u r : Rat) (hr : 0 ≤ r) :
    u*(1+r) ≤ r+u*(1+r) := by grind

theorem reverse_leaf_barrier (u r : Rat) (hu1 : u ≤ 1) (hr : 1 ≤ r) :
    3*(u*(1+r)) ≤ 2*(r+u*(1+r)) := by
  have h1 : u*(1+r) ≤ 1*(1+r) := Rat.mul_le_mul_of_nonneg_right hu1 (by grind)
  have h2 : 1*(1+r) ≤ 2*r := by grind
  have h3 := Rat.le_trans h1 h2
  grind

/-- Nonnegative monomial coefficients, including the empty product. -/
def childProduct : List Rat → Rat
  | [] => 1
  | u::us => (1+u)*childProduct us

theorem product_lower (us : List Rat) (h : ∀ u ∈ us, 0 ≤ u) :
    1 ≤ childProduct us := by
  induction us with
  | nil => simp [childProduct]
  | cons u us ih =>
    have hu := h u (by simp)
    have hs := ih (fun v hv => h v (by simp [hv]))
    have h1 : 0 ≤ 1+u := by grind
    have h2 := Rat.mul_le_mul_of_nonneg_left hs h1
    simp only [childProduct] at *
    grind

theorem product_upper (us : List Rat) (h : ∀ u ∈ us, 0 ≤ u ∧ u ≤ 1) :
    childProduct us ≤ (2:Rat)^us.length := by
  induction us with
  | nil => simp [childProduct]
  | cons u us ih =>
    have hu := h u (by simp)
    have htail : ∀ v ∈ us, 0 ≤ v ∧ v ≤ 1 := fun v hv => h v (by simp [hv])
    have hs := ih htail
    have hp := product_lower us (fun v hv => (htail v hv).1)
    have h1 : 1+u ≤ 2 := by grind
    have h2 : 0 ≤ childProduct us := by grind
    have h3 := Rat.mul_le_mul_of_nonneg_right h1 h2
    have h4 := Rat.mul_le_mul_of_nonneg_left hs (c := (2:Rat)) (by decide)
    simp only [childProduct, List.length_cons, Rat.pow_succ]
    grind

/-- At a positive tilt, a_v=(F_v-1)/F_v. Clearing the positive
    denominator gives the rare-event numerator bound. -/
theorem source_numerator (x : Rat) (us : List Rat) (hx : 0 ≤ x)
    (h : ∀ u ∈ us, 0 ≤ u ∧ u ≤ 1) :
    2*x*(childProduct us-1) ≤ 2*x*(2:Rat)^us.length := by
  have hp := product_upper us h
  have hd : childProduct us-1 ≤ (2:Rat)^us.length := by grind
  exact Rat.mul_le_mul_of_nonneg_left hd (Rat.mul_nonneg (by decide) hx)

/-- At L in the reversed recursion, the leading child derivative is a
    nonnegative summand of 1+2S. -/
theorem reverse_L_bound (s rest : Rat) (hr : 0 ≤ rest) :
    2*s ≤ 1+2*(s+rest) := by grind

/-- The factor 9/8 inflating a derivative of at most 2/3 still gives 3/4. -/
theorem inflated_barrier (b R : Rat) (hb : 0 ≤ b) (hb2 : 3*b ≤ 2)
    (_hR : 0 ≤ R) (hR2 : 8*R ≤ 9) : 4*(R*b) ≤ 3 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hR2 hb
  have h2 := Rat.mul_le_mul_of_nonneg_left hb2 (c := (9:Rat)) (by decide)
  grind

#print axioms child_le_den
#print axioms leaf_barrier
#print axioms reverse_child_le_den
#print axioms reverse_leaf_barrier
#print axioms product_lower
#print axioms product_upper
#print axioms source_numerator
#print axioms reverse_L_bound
#print axioms inflated_barrier
end GenusLog81
