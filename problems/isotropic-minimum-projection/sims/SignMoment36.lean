import Std

/-! Core-only exact-rational support for the four-wise sign-polytope construction.
The geometric, finite-field and measure-theoretic bridges are in the manuscript;
this module proves the pointwise and finite moment-to-L1 inequalities.
-/
namespace SignMoment36

def absSum (xs : List Rat) : Rat := (xs.map Rat.abs).sum
def squareSum (xs : List Rat) : Rat := (xs.map (fun x => x*x)).sum
def fourthSum (xs : List Rat) : Rat := (xs.map (fun x => x*x*x*x)).sum

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a := 0) (b := x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

theorem scalar_support (x : Rat) (h : 0 ≤ x) :
    12*x*x ≤ 16*x + x*x*x*x := by
  have hsq := square_nonneg (x-2)
  have hp : 0 ≤ x*(x - 2)*(x - 2)*(x+4) := by
    have h1 := Rat.mul_nonneg h hsq
    have hh : 0 ≤ x+4 := by grind
    have h2 := Rat.mul_nonneg h1 hh
    grind
  grind

theorem scalar_abs_support (x : Rat) :
    12*x*x ≤ 16*x.abs + x*x*x*x := by
  have h := scalar_support x.abs Rat.abs_nonneg
  rcases (Rat.le_total (a := 0) (b := x)) with hp | hn
  · rw [Rat.abs_of_nonneg hp] at h ⊢
    exact h
  · rw [Rat.abs_of_nonpos hn] at h ⊢
    grind

theorem finite_support (xs : List Rat) :
    12 * squareSum xs ≤ 16 * absSum xs + fourthSum xs := by
  induction xs with
  | nil => simp [squareSum, absSum, fourthSum]; grind
  | cons x xs ih =>
    have hx := scalar_abs_support x
    simp only [squareSum, absSum, fourthSum, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem finite_l1_bound (xs : List Rat) (n : Rat)
    (h2 : squareSum xs = n) (h4 : fourthSum xs ≤ 3*n) :
    9*n ≤ 16*absSum xs := by
  have h := finite_support xs
  grind

-- Homogeneous version: if the sample values have second moment n*a^2
-- and fourth moment at most 3*n*a^4, then 9*n*a <= 16*sum |x|.
theorem scalar_scaled_support (x a : Rat) (ha : 0 ≤ a) :
    12*a*a*x*x ≤ 16*a*a*a*x.abs + x*x*x*x := by
  have hx : 0 ≤ x.abs := Rat.abs_nonneg
  have hs := square_nonneg (x.abs-2*a)
  have h1 := Rat.mul_nonneg hx hs
  have h2 : 0 ≤ x.abs+4*a := by grind
  have h3 := Rat.mul_nonneg h1 h2
  rcases (Rat.le_total (a := 0) (b := x)) with hp | hn
  · rw [Rat.abs_of_nonneg hp] at h3 ⊢
    grind
  · rw [Rat.abs_of_nonpos hn] at h3 ⊢
    grind

theorem finite_scaled_support (xs : List Rat) (a : Rat) (ha : 0 ≤ a) :
    12*a*a*squareSum xs ≤ 16*a*a*a*absSum xs + fourthSum xs := by
  induction xs with
  | nil => simp [squareSum, absSum, fourthSum]; grind
  | cons x xs ih =>
    have hx := scalar_scaled_support x a ha
    simp only [squareSum, absSum, fourthSum, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem finite_scaled_l1_bound (xs : List Rat) (n a : Rat) (ha : 0 < a)
    (h2 : squareSum xs = n*a*a) (h4 : fourthSum xs ≤ 3*n*a*a*a*a) :
    9*n*a ≤ 16*absSum xs := by
  have h := finite_scaled_support xs a (Rat.le_of_lt ha)
  rw [h2] at h
  have hp : 0 < a*a*a := Rat.mul_pos (Rat.mul_pos ha ha) ha
  have hscaled : (a*a*a)*(9*n*a) ≤ (a*a*a)*(16*absSum xs) := by grind
  rcases (Rat.le_total (a := 9*n*a) (b := 16*absSum xs)) with hgood | hbad
  · exact hgood
  · by_cases he : 9*n*a = 16*absSum xs
    · grind
    · have hlt : 16*absSum xs < 9*n*a := by grind
      have := Rat.mul_lt_mul_of_pos_left hlt hp
      grind

#print axioms scalar_abs_support
#print axioms finite_l1_bound
#print axioms finite_scaled_l1_bound
end SignMoment36
