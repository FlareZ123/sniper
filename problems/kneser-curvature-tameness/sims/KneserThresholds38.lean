import Std

namespace KneserThresholds38

/-- Cross multiplication for increasing m: each binomial ratio factor increases. -/
theorem m_factor_monotone (m m' h den : Int)
    (hm : m < m') (hd : 0 < den) : (m-h)*den < (m'-h)*den := by
  have hh : m-h < m'-h := by omega
  exact Int.mul_lt_mul_of_pos_right hh hd

/-- The reflected odd factor differs from 1 by the displayed affine term. -/
theorem odd_factor (N x e h : Int) :
    (N+x-h)*(h-e+1)-(N-h)*(h+1) = x*(h-e+1)-e*(N-h) := by
  grind

/-- Every odd boundary-band reflected factor is at most 1. -/
theorem odd_boundary (N x e h : Int) (hN : h ≤ N) (hx : x ≤ 0)
    (he : 0 ≤ e) (hh : e ≤ h+1) :
    (N+x-h)*(h-e+1) ≤ (N-h)*(h+1) := by
  have h1 := Int.mul_nonpos_of_nonpos_of_nonneg hx (show 0 ≤ h-e+1 by omega)
  have h2 := Int.mul_nonneg he (show 0 ≤ N-h by omega)
  have h3 := odd_factor N x e h
  omega

/-- The sufficient all-factors-positive threshold decreases with h. -/
theorem threshold_desc (N e h j : Int) (he : 0 ≤ e) (hh : h ≤ j)
    (hN : e ≤ N+1) :
    e*(N-j)*(h-e+1) ≤ e*(N-h)*(j-e+1) := by
  have hdiff : e*(N-h)*(j-e+1)-e*(N-j)*(h-e+1) = e*(j-h)*(N-e+1) := by grind
  have h1 := Int.mul_nonneg he (show 0 ≤ j-h by omega)
  have h2 := Int.mul_nonneg h1 (show 0 ≤ N-e+1 by omega)
  omega

/-- Even reflected factor, after reversing the product index. -/
theorem even_factor (m t e s h : Int) :
    (m-e+h)*(t-e+h)-h*(s+h) = (m+t-2*e-s)*h+(m-e)*(t-e) := by
  grind

/-- In the even reflection regime A,B>0, a nonnegative coefficient gives positive increments. -/
theorem even_positive (A B c z : Int) (hA : 0 < A) (hB : 0 < B)
    (hc : 0 ≤ c) (hz : 0 ≤ z) : 0 < c*z+A*B := by
  have h1 := Int.mul_nonneg hc hz
  have h2 := Int.mul_pos hA hB
  omega

/-- For negative coefficient, the sign numerator increases as z decreases. -/
theorem even_switch (A B c z z' : Int) (hc : c ≤ 0) (hz : z' ≤ z) :
    c*z+A*B ≤ c*z'+A*B := by
  have h := Int.mul_le_mul_of_nonpos_left hc hz
  omega

/-- Three-cut phase diagram: strict minima are determined by R and R0. -/
theorem phase_one (L R R0 : Int) (_hL : 0 ≤ L) (_hR0 : 0 ≤ R0)
    (hsub : R0 ≤ R) (h : R ≤ L) :
    2*(L+R) ≤ 3*L+R ∧ 2*(L+R) ≤ 4*L+R-R0 := by omega

theorem phase_two (L R R0 : Int) (h : L ≤ R) (h0 : R0 ≤ L) :
    3*L+R ≤ 2*(L+R) ∧ 3*L+R ≤ 4*L+R-R0 := by omega

theorem phase_three (L R R0 : Int) (h : L ≤ R0) (hsub : R0 ≤ R) :
    4*L+R-R0 ≤ 2*(L+R) ∧ 4*L+R-R0 ≤ 3*L+R := by omega

/-- Difference of cut deficiencies upon removing the first reflected pair. -/
theorem cut_step (tail pref wi wj : Int) :
    (tail-wi)-(pref-wj) = tail-pref+(wj-wi) := by omega

/-- No tail can exceed the sum of positive parts. -/
theorem tail_positive_bound (x total pos : Int) (h : total ≤ pos) :
    x+total ≤ max 0 x+pos := by omega

/-- Maximum suffix sum, including the empty suffix. -/
def bestTail : List Int -> Int
  | [] => 0
  | x :: xs => max (x + xs.sum) (bestTail xs)

theorem sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

theorem sum_nonpos (xs : List Int) (h : ∀ x ∈ xs, x ≤ 0) : xs.sum ≤ 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

theorem bestTail_positive (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : bestTail xs = xs.sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [bestTail, List.sum_cons, hs]
    omega

theorem bestTail_negative (xs : List Int) (h : ∀ x ∈ xs, x ≤ 0) : bestTail xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 0 := fun y hy => h y (by simp [hy])
    have hs := sum_nonpos xs ht
    simp only [bestTail, ih ht]
    omega

/-- Even sign order: skip the negative prefix; all positive terms form a suffix. -/
theorem even_tail (neg pos : List Int)
    (hn : ∀ x ∈ neg, x ≤ 0) (hp : ∀ x ∈ pos, 0 ≤ x) :
    bestTail (neg ++ pos) = pos.sum := by
  induction neg with
  | nil => simpa using bestTail_positive pos hp
  | cons x xs ih =>
    have hx := hn x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 0 := fun y hy => hn y (by simp [hy])
    have hs := sum_nonpos xs ht
    simp only [List.cons_append, bestTail, List.sum_append, ih ht]
    omega

/-- Odd sign order: either take all terms or the empty suffix. -/
theorem odd_tail (pos neg : List Int)
    (hp : ∀ x ∈ pos, 0 ≤ x) (hn : ∀ x ∈ neg, x ≤ 0) :
    bestTail (pos ++ neg) = max 0 ((pos ++ neg).sum) := by
  induction pos with
  | nil =>
    simp only [List.nil_append, bestTail_negative neg hn]
    have hs := sum_nonpos neg hn
    omega
  | cons x xs ih =>
    have hx := hp x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => hp y (by simp [hy])
    simp only [List.cons_append, bestTail, List.sum_cons, ih ht]
    omega

#print axioms m_factor_monotone
#print axioms odd_factor
#print axioms odd_boundary
#print axioms threshold_desc
#print axioms even_factor
#print axioms even_positive
#print axioms even_switch
#print axioms phase_one
#print axioms phase_two
#print axioms phase_three
#print axioms cut_step
#print axioms tail_positive_bound
#print axioms even_tail
#print axioms odd_tail
end KneserThresholds38
