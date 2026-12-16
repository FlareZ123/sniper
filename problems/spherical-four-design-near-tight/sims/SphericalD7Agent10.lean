import Std

namespace SphericalD7Agent10

/-- Integer half-deviations of the row sums from 8. -/
def sqsum : List Int → Int
  | [] => 0
  | x :: xs => x*x + sqsum xs

theorem square_parity (x : Int) : x*x % 2 = x % 2 := by
  rw [Int.mul_emod]
  have h₀ : 0 ≤ x % 2 := Int.emod_nonneg x (by decide)
  have h₁ : x % 2 < 2 := Int.emod_lt_of_pos x (by decide)
  have h : x % 2 = 0 ∨ x % 2 = 1 := by omega
  rcases h with h | h <;> simp [h]

theorem sum_square_parity (xs : List Int) : sqsum xs % 2 = xs.sum % 2 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rw [sqsum, List.sum_cons, Int.add_emod (x*x), Int.add_emod x,
      square_parity, ih]

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hp : 0 ≤ x
  · exact Int.mul_nonneg hp hp
  · have hn : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hn hn
    rwa [Int.neg_mul_neg] at h

theorem sqsum_nonneg (xs : List Int) : 0 ≤ sqsum xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx : 0 ≤ x*x := square_nonneg x
    simp only [sqsum]
    omega

theorem square_ge_one (x : Int) (h : x ≠ 0) : 1 ≤ x*x := by
  by_cases hp : 0 ≤ x
  · have h1 : 1 ≤ x := by omega
    have h2 := Int.mul_le_mul_of_nonneg_right h1 hp
    omega
  · have hn : 1 ≤ -x := by omega
    have hp' : 0 ≤ -x := by omega
    have h2 := Int.mul_le_mul_of_nonneg_right hn hp'
    rw [Int.neg_mul_neg] at h2
    omega

theorem zero_sqsum_all_zero (xs : List Int) (h : sqsum xs = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hxs := sqsum_nonneg xs
    have ha := square_nonneg a
    simp only [sqsum] at h
    have htail : sqsum xs = 0 := by omega
    have ha0 : a = 0 := by
      by_cases hn : a = 0
      · exact hn
      · have hg := square_ge_one a hn
        omega
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · exact hx.trans ha0
    · exact ih htail x hx

/-- The conservative row-polynomial lower bound in the paper implies
    2644 Σ m_i² ≤ 128 N, after clearing denominators. The handshake gives
    Σ m_i even. This theorem checks the complete discrete conclusion,
    without any pointwise sign assertion about the PSD remainder. -/
theorem regularity_from_scaled_psd (xs : List Int)
    (hlen : xs.length = 37) (hp : xs.sum % 2 = 0)
    (hbound : 2644 * sqsum xs ≤ 128 * (xs.length : Int)) :
    ∀ x ∈ xs, x = 0 := by
  have hlen' : (xs.length : Int) = 37 := by exact_mod_cast hlen
  have hn := sqsum_nonneg xs
  have hmod := sum_square_parity xs
  have hz : sqsum xs = 0 := by omega
  exact zero_sqsum_all_zero xs hz

/-- Each exclusion is a valid set update if its universal separation
    condition has already been proved: no actual pair occupies its interval.
    Membership is abstract, so closed interval endpoints may belong to
    several bins without invalidating the proof. -/
def Covered {α : Type} (actual : α → Prop) (cells : List (α → Prop)) : Prop :=
  ∀ x, actual x → ∃ p ∈ cells, p x

theorem drop_cell {α : Type} {actual : α → Prop} {p : α → Prop}
    {cells : List (α → Prop)} (h : Covered actual (p :: cells))
    (excluded : ∀ x, actual x → ¬ p x) : Covered actual cells := by
  intro x hx
  obtain ⟨q,hq,hqx⟩ := h x hx
  rcases List.mem_cons.mp hq with he | ht
  · subst q
    exact False.elim (excluded x hx hqx)
  · exact ⟨q,ht,hqx⟩

/-- A list of linear certificate evaluations cannot have a negative total
    if each actual summand is nonnegative. Real-valued version is the
    elementary ordered-additive analogue; this exact rational specialization
    is kernel checked here. -/
theorem sum_nonneg_rat (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    simp only [List.sum_cons]
    exact Rat.add_nonneg (h a (by simp)) (ih (by intro x hx; exact h x (by simp [hx])))

theorem negative_sum_impossible (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hn : xs.sum < 0) : False := by
  have hpos := sum_nonneg_rat xs h
  exact (Rat.not_le.mpr hn) hpos

/-- An empty covered list contradicts even one actual pair. -/
theorem empty_cover_impossible {α : Type} {actual : α → Prop}
    (h : Covered actual []) (hex : ∃ x, actual x) : False := by
  obtain ⟨x,hx⟩ := hex
  obtain ⟨p,hp,_⟩ := h x hx
  exact List.not_mem_nil hp

end SphericalD7Agent10

#print axioms SphericalD7Agent10.square_parity
#print axioms SphericalD7Agent10.sum_square_parity
#print axioms SphericalD7Agent10.regularity_from_scaled_psd
#print axioms SphericalD7Agent10.drop_cell
#print axioms SphericalD7Agent10.negative_sum_impossible
#print axioms SphericalD7Agent10.empty_cover_impossible
