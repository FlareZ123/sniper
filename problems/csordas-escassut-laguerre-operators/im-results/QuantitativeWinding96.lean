import Std

-- A conjugate pair u +/- i v contributes nondecreasing
-- modulus on the high line y=Y compared to its value at x.
-- Write d=x-u. The identity compares the squared moduli.
theorem pair_high_line_identity (d Y v : Rat) :
    (d*d+(Y-v)*(Y-v))*(d*d+(Y+v)*(Y+v))-(d*d+v*v)*(d*d+v*v)
    = Y*Y*(2*d*d+Y*Y-2*v*v) := by grind

theorem square_nonnegative (a : Rat) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -a := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

theorem pair_high_line_monotone (d Y v : Rat)
    (hY : 2*v*v <= Y*Y) :
    (d*d+v*v)*(d*d+v*v) <=
      (d*d+(Y-v)*(Y-v))*(d*d+(Y+v)*(Y+v)) := by
  have hd : 0 <= d*d := square_nonnegative d
  have hy : 0 <= Y*Y := square_nonnegative Y
  have h : 0 <= Y*Y*(2*d*d+Y*Y-2*v*v) := Rat.mul_nonneg hy (by grind)
  have he := pair_high_line_identity d Y v
  grind

-- Nonnegativity of a finite rational product.
theorem nonnegative_product (l : List Rat) (h : ∀ a ∈ l, 0 <= a) :
    0 <= l.prod := by
  induction l with
  | nil => simp; grind
  | cons a as ih =>
    simp only [List.prod_cons]
    exact Rat.mul_nonneg (h a (by simp)) (ih (fun a' ha' => h a' (by simp [ha'])))

-- The high-line bound passes through arbitrary finite positive products.
theorem positive_product_compare (l : List (Rat × Rat))
    (h : ∀ q ∈ l, 0 <= q.1 ∧ q.1 <= q.2) :
    (l.map Prod.fst).prod <= (l.map Prod.snd).prod := by
  induction l with
  | nil => simp
  | cons q qs ih =>
    have hq := h q (by simp)
    have htail : ∀ q' ∈ qs, 0 <= q'.1 ∧ q'.1 <= q'.2 :=
      fun q' hq' => h q' (by simp [hq'])
    have ht := ih htail
    have hnonneg : 0 <= (qs.map Prod.fst).prod := by
      apply nonnegative_product
      intro a ha
      obtain ⟨q', hq', heq⟩ := List.mem_map.mp ha
      rw [← heq]
      exact (htail q' hq').1
    simp only [List.map_cons, List.prod_cons]
    have h1 := Rat.mul_nonneg (by grind : 0 <= q.2-q.1) hnonneg
    have h2 := Rat.mul_nonneg (by grind : 0 <= q.2) (by grind : 0 <= (qs.map Prod.snd).prod - (qs.map Prod.fst).prod)
    grind

-- A dyadic exterior root has distance at least half its radius
-- from the chosen center |x| <= 2R, |r| > 4R.
theorem far_distance_bound (x r R d : Rat)
    (hx : x <= 2*R) (hr : 4*R < r) (hd : r-x <= d) :
    r < 2*d := by grind

#print axioms square_nonnegative
#print axioms nonnegative_product
#print axioms pair_high_line_identity
#print axioms pair_high_line_monotone
#print axioms positive_product_compare
#print axioms far_distance_bound
