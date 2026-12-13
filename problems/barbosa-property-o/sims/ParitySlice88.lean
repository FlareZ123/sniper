import Std

namespace ParitySlice88

/-- Finite sums, allowing a repeated enumeration. -/
def wsum (xs : List α) (f : α → Int) : Int := (xs.map f).sum

theorem sum_add (xs : List α) (f g : α → Int) :
    wsum xs (fun x => f x + g x) = wsum xs f + wsum xs g := by
  induction xs with
  | nil => simp [wsum]
  | cons a xs ih => simp only [wsum, List.map_cons, List.sum_cons] at *; omega

theorem sum_sub (xs : List α) (f g : α → Int) :
    wsum xs (fun x => f x - g x) = wsum xs f - wsum xs g := by
  induction xs with
  | nil => simp [wsum]
  | cons a xs ih => simp only [wsum, List.map_cons, List.sum_cons] at *; omega

theorem sum_const (xs : List α) (c : Int) :
    wsum xs (fun _ => c) = (xs.length : Int) * c := by
  induction xs with
  | nil => simp [wsum]
  | cons a xs ih =>
    simp only [wsum, List.map_cons, List.sum_cons] at *
    simp only [List.length_cons, Int.natCast_add, Int.add_mul, Int.one_mul]
    omega

theorem sum_nonneg (xs : List α) (f : α → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ wsum xs f := by
  induction xs with
  | nil => simp [wsum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [wsum, List.map_cons, List.sum_cons] at *
    omega

theorem zero_sum_nonneg (xs : List α) (f : α → Int)
    (hn : ∀ x ∈ xs, 0 ≤ f x) (hz : wsum xs f = 0) :
    ∀ x ∈ xs, f x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := hn a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ f x := fun x hx => hn x (by simp [hx])
    have hs := sum_nonneg xs f ht
    simp only [wsum, List.map_cons, List.sum_cons] at hz hs
    have hza : f a = 0 := by omega
    have hzt : wsum xs f = 0 := by simp only [wsum]; omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hza
    · exact ih ht hzt x hx

theorem even_slice_uniform (xs : List α) (m : α → Int)
    (hpos : ∀ x ∈ xs, 1 ≤ m x)
    (heven : ∀ x ∈ xs, m x % 2 = 0)
    (hmean : wsum xs m = 2 * (xs.length : Int)) :
    ∀ x ∈ xs, m x = 2 := by
  have hn : ∀ x ∈ xs, 0 ≤ m x - 2 := by
    intro x hx
    have h1 := hpos x hx
    have h2 := heven x hx
    omega
  have hz : wsum xs (fun x => m x - 2) = 0 := by
    rw [sum_sub, sum_const, hmean]
    omega
  intro x hx
  have h := zero_sum_nonneg xs (fun x => m x - 2) hn hz x hx
  omega

theorem signed_bound (xs : List α) (w c : α → Int)
    (hw : ∀ x ∈ xs, 0 ≤ w x)
    (hc : ∀ x ∈ xs, c x = 1 ∨ c x = -1) :
    -wsum xs w ≤ wsum xs (fun x => w x * c x) ∧
      wsum xs (fun x => w x * c x) ≤ wsum xs w := by
  have hn1 : ∀ x ∈ xs, 0 ≤ w x - w x * c x := by
    intro x hx
    have h := hw x hx
    rcases hc x hx with hc1 | hc1 <;> rw [hc1] <;> simp <;> omega
  have hn2 : ∀ x ∈ xs, 0 ≤ w x + w x * c x := by
    intro x hx
    have h := hw x hx
    rcases hc x hx with hc1 | hc1 <;> rw [hc1] <;> simp <;> omega
  have h1 := sum_nonneg xs _ hn1
  have h2 := sum_nonneg xs _ hn2
  rw [sum_sub] at h1
  rw [sum_add] at h2
  omega

theorem saturated_sign (xs : List α) (w c : α → Int)
    (hw : ∀ x ∈ xs, 0 ≤ w x)
    (hc : ∀ x ∈ xs, c x = 1 ∨ c x = -1)
    (hs : wsum xs (fun x => w x * c x) = wsum xs w) :
    ∀ x ∈ xs, 0 < w x → c x = 1 := by
  have hn : ∀ x ∈ xs, 0 ≤ w x - w x * c x := by
    intro x hx
    have h := hw x hx
    rcases hc x hx with hh | hh <;> rw [hh] <;> simp <;> omega
  have hz : wsum xs (fun x => w x - w x * c x) = 0 := by rw [sum_sub, hs]; omega
  intro x hx hp
  have h := zero_sum_nonneg xs _ hn hz x hx
  rcases hc x hx with hh | hh
  · exact hh
  · rw [hh] at h
    simp at h
    omega

theorem sum_congr (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = g x) : wsum xs f = wsum xs g := by
  induction xs with
  | nil => simp [wsum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [wsum, List.map_cons, List.sum_cons] at *
    omega

theorem sum_neg (xs : List α) (f : α → Int) :
    wsum xs (fun x => -f x) = -wsum xs f := by
  induction xs with
  | nil => simp [wsum]
  | cons a xs ih => simp only [wsum, List.map_cons, List.sum_cons] at *; omega

/-- An integral normalized coefficient with absolute value bounded by one is
    zero or a saturated coefficient. -/
theorem integer_coeff (N C : Int) (hN : 0 < N)
    (hbound : -N ≤ N*C ∧ N*C ≤ N) : C = -1 ∨ C = 0 ∨ C = 1 := by
  have h1 : -1 ≤ C := by
    by_cases h : -1 ≤ C
    · exact h
    · have ht : C < -1 := by omega
      have hh := Int.mul_lt_mul_of_pos_left ht hN
      simp at hh
      omega
  have h2 : C ≤ 1 := by
    by_cases h : C ≤ 1
    · exact h
    · have ht : 1 < C := by omega
      have hh := Int.mul_lt_mul_of_pos_left ht hN
      simp at hh
      omega
  omega

/-- Saturation is closed under multiplication of characters, including their
    two possible signs. This is the algebraic core of the binary-code lemma. -/
theorem saturated_product (xs : List α) (w c d : α → Int)
    (hw : ∀ x ∈ xs, 0 ≤ w x)
    (hc : ∀ x ∈ xs, c x = 1 ∨ c x = -1)
    (hd : ∀ x ∈ xs, d x = 1 ∨ d x = -1)
    (sc sd : Int) (hsc : sc = 1 ∨ sc = -1) (hsd : sd = 1 ∨ sd = -1)
    (hcs : wsum xs (fun x => w x * c x) = sc * wsum xs w)
    (hds : wsum xs (fun x => w x * d x) = sd * wsum xs w) :
    wsum xs (fun x => w x * (c x * d x)) = (sc * sd) * wsum xs w := by
  have hchar (a : α → Int) (s : Int) (ha : ∀ x ∈ xs, a x = 1 ∨ a x = -1)
      (hs : s = 1 ∨ s = -1) (h : wsum xs (fun x => w x * a x) = s * wsum xs w) :
      ∀ x ∈ xs, 0 < w x → a x = s := by
    rcases hs with rfl | rfl
    · simp only [Int.one_mul] at h
      exact saturated_sign xs w a hw ha h
    · have hneg : ∀ x ∈ xs, -a x = 1 ∨ -a x = -1 := by
        intro x hx
        rcases ha x hx with hh | hh <;> simp [hh]
      have hn : wsum xs (fun x => w x * (-a x)) = wsum xs w := by
        have he := sum_congr xs (fun x => w x * (-a x)) (fun x => -(w x*a x))
          (by intro x _; exact Int.mul_neg _ _)
        rw [he, sum_neg, h]
        simp
      intro x hx hp
      have hh := saturated_sign xs w (fun x => -a x) hw hneg hn x hx hp
      omega
  have h1 := hchar c sc hc hsc hcs
  have h2 := hchar d sd hd hsd hds
  have he := sum_congr xs (fun x => w x * (c x*d x)) (fun x => w x * (sc*sd)) (by
    intro x hx
    have hn := hw x hx
    by_cases hz : w x = 0
    · simp [hz]
    · have hp : 0 < w x := by omega
      rw [h1 x hx hp, h2 x hx hp])
  rw [he]
  rcases hsc with rfl | rfl <;> rcases hsd with rfl | rfl <;> simp [Int.mul_neg, sum_neg]

#print axioms even_slice_uniform
#print axioms signed_bound
#print axioms integer_coeff
#print axioms saturated_product

end ParitySlice88
