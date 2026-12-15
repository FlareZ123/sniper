import Std
namespace QuadPerim65

def third (a b c : Rat) : Rat := (a+b+c)/3

theorem endpoint_x_identity (a b c : Rat) :
    let t := third a b c
    (2*t-a)*(a^2+b^2-c^2)-2*a*b*(a-t) =
      (b+c-a)*t*(a+2*b-2*c) := by
  dsimp [third]
  grind

theorem endpoint_y_identity (a b c : Rat) :
    let t := third a b c
    let u := 2*t-a
    2*a*b*(a*(a-t)+u^2)-u*(2*a-t)*(a^2+b^2-c^2) =
      (a-b-c)*(a+b+c)*(5*a^2+3*a*b-11*a*c-2*b^2+2*c^2)/9 := by
  dsimp [third]
  grind

theorem endpoint_interval (a b c : Rat) (hc : 0 < c) (hcb : c ≤ b) (hba : b ≤ a)
    (ht : a < b+c) :
    let t := third a b c
    c ≤ t ∧ t ≤ a ∧ a-t < t ∧ t-c < t ∧ 0 < 2*t-a ∧ 2*t-a ≤ b := by
  dsimp [third]
  grind

theorem square_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have h := Rat.pow_nonneg (n := 2) (show 0 ≤ -x by grind)
    grind

theorem square_pos (x : Rat) (hx : 0 < x) : 0 < x^2 := Rat.pow_pos hx

theorem first_endpoint_positive (a b c : Rat) (hc : 0 < c) (hcb : c ≤ b)
    (hba : b ≤ a) (ht : a < b+c) :
    let t := third a b c
    0 < (2*t-a)*(a^2+b^2-c^2)-2*a*b*(a-t) := by
  dsimp only
  rw [endpoint_x_identity]
  exact Rat.mul_pos (Rat.mul_pos (by grind) (by unfold third; grind)) (by grind)

theorem other_endpoint_positive (a b c : Rat) (hc : 0 < c) (hcb : c ≤ b)
    (hba : b ≤ a) (_ht : a < b+c) :
    let t := third b a c
    0 < (2*t-b)*(b^2+a^2-c^2)-2*b*a*(b-t) := by
  dsimp only
  rw [endpoint_x_identity]
  exact Rat.mul_pos (Rat.mul_pos (by grind) (by unfold third; grind)) (by grind)

/-- The small-aspect-ratio endpoint is acute, via the exact quadratic bound. -/
theorem small_ratio_polynomial_neg (a b c : Rat) (hc : 0 < c) (hca : c ≤ a)
    (hr : a ≤ 31*c/20) : 5*a^2+3*a*b-11*a*c-2*b^2+2*c^2 < 0 := by
  have hsq := square_nonneg (b-3*a/4)
  have hprod := Rat.mul_nonneg (show 0 ≤ a-c by grind) (show 0 ≤ 31*c/20-a by grind)
  have hprod2 := Rat.mul_nonneg (Rat.le_of_lt hc) (show 0 ≤ 31*c/20-a by grind)
  have hc2 := square_pos c hc
  grind

theorem small_ratio_endpoint_y_pos (a b c : Rat) (hc : 0 < c) (hcb : c ≤ b)
    (hba : b ≤ a) (ht : a < b+c) (hr : a ≤ 31*c/20) :
    let t := third a b c
    let u := 2*t-a
    0 < 2*a*b*(a*(a-t)+u^2)-u*(2*a-t)*(a^2+b^2-c^2) := by
  dsimp only
  rw [endpoint_y_identity]
  have hF := small_ratio_polynomial_neg a b c hc (by grind) hr
  have h1 := Rat.mul_pos (show 0 < b+c-a by grind) (show 0 < -(5*a^2+3*a*b-11*a*c-2*b^2+2*c^2) by grind)
  have h2 := Rat.mul_pos h1 (show 0 < a+b+c by grind)
  grind

/-- Cross multiplication of the half-angle lower bound. -/
theorem half_angle_bound (a b c : Rat) (hc : 0 < c) (hcb : c ≤ b) (hba : b ≤ a) :
    a^2*c ≤ b*(a^2-(b-c)^2) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ a-b by grind) (show 0 ≤ a+b by grind)
  have h2 := Rat.mul_pos (show 0 < b by grind) hc
  have h3 := Rat.mul_nonneg (show 0 ≤ b-c by grind) (show 0 ≤ a^2-b*(b-c) by grind)
  grind

/-- Large-aspect-ratio half-angle bound forces the common perimeter > twice the short side. -/
theorem large_ratio_perim (a b c : Rat) (hc : 0 < c) (hcb : c ≤ b) (hba : b ≤ a)
    (hr : 31*c/20 ≤ a) :
    12*b*c < (a+b+c)*(2*b+a) := by
  have hc2 := square_pos c hc
  have h1 := Rat.mul_nonneg (show 0 ≤ a-31*c/20 by grind) (show 0 ≤ a+51*c/20 by grind)
  have h2 := square_nonneg (b-11*c/8)
  have h3 := Rat.mul_nonneg (show 0 ≤ a-31*c/20 by grind) (show 0 ≤ b by grind)
  have h4 := Rat.mul_pos (show 0 < b by grind) hc
  grind

/-- Positive increments of the normalized strip levels are preserved. -/
theorem strip_increment (P D q x y : Rat) (hP : 0 < P) (hD : 0 < D)
    (hxy : x < y) : (q+D*x)/P < (q+D*y)/P := by
  have h := Rat.mul_pos hD (show 0 < y-x by grind)
  have hP0 : P ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a := q+D*y) hP0
  exact (Rat.div_lt_iff hP).2 (by grind)

def levels (P D q : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => (q+D*levels P D q n)/P

theorem levels_strict (P D q : Rat) (hP : 0 < P) (hD : 0 < D) (hq : P-D < q) :
    ∀ n : Nat, levels P D q n < levels P D q (n+1) := by
  intro n
  induction n with
  | zero =>
    simp [levels]
    exact (Rat.lt_div_iff hP).2 (by grind)
  | succ n ih =>
    change (q+D*levels P D q n)/P < (q+D*levels P D q (n+1))/P
    exact strip_increment P D q _ _ hP hD ih

theorem strip_equal (P D q x s : Rat) (hP : P ≠ 0) :
    P*(s*((q+D*x)/P))-D*(s*x) = s*q := by
  have h := Rat.div_mul_cancel (a := q+D*x) hP
  grind

#print axioms endpoint_x_identity
#print axioms endpoint_y_identity
#print axioms endpoint_interval
#print axioms first_endpoint_positive
#print axioms other_endpoint_positive
#print axioms small_ratio_polynomial_neg
#print axioms small_ratio_endpoint_y_pos
#print axioms half_angle_bound
#print axioms large_ratio_perim
#print axioms levels_strict
#print axioms strip_equal
end QuadPerim65
