import Std

/-! Arithmetic core of the maximum-independent-set density face.
The graph double counting and Eisenstein arguments are given in the manuscript.
The ratio terms are products of positive or nonnegative rational factors. -/
namespace DensityFace64

abbrev Pair := Rat × Rat

def Good (p : Pair) : Prop := 0 ≤ p.1 ∧ p.1 ≤ p.2

def FullProd (l : List Pair) : Rat := (l.map Prod.fst).foldr (· * ·) 1

def SubProd (l : List Pair) : Rat := (l.map Prod.snd).foldr (· * ·) 1

def FullSum (l : List (List Pair)) : Rat := (l.map FullProd).foldr (· + ·) 0

def SubSum (l : List (List Pair)) : Rat := (l.map SubProd).foldr (· + ·) 0

theorem full_prod_nonneg (l : List Pair) (h : ∀ p ∈ l, Good p) :
    0 ≤ FullProd l := by
  induction l with
  | nil => decide
  | cons p l ih =>
    exact Rat.mul_nonneg (h p (by simp)).1 (ih (fun q hq => h q (by simp [hq])))

theorem sub_prod_nonneg (l : List Pair) (h : ∀ p ∈ l, Good p) :
    0 ≤ SubProd l := by
  induction l with
  | nil => decide
  | cons p l ih =>
    have hp := h p (by simp)
    exact Rat.mul_nonneg (Rat.le_trans hp.1 hp.2) (ih (fun q hq => h q (by simp [hq])))

theorem full_prod_pos (l : List Pair) (h : ∀ p ∈ l, 0 < p.1) :
    0 < FullProd l := by
  induction l with
  | nil => decide
  | cons p l ih =>
    exact Rat.mul_pos (h p (by simp)) (ih (fun q hq => h q (by simp [hq])))

theorem product_monotone (l : List Pair) (h : ∀ p ∈ l, Good p) :
    FullProd l ≤ SubProd l := by
  induction l with
  | nil => exact Rat.le_refl
  | cons p l ih =>
    have hp := h p (by simp)
    have hl : ∀ q ∈ l, Good q := fun q hq => h q (by simp [hq])
    change p.1 * FullProd l ≤ p.2 * SubProd l
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hp.2 (full_prod_nonneg l hl))
      (Rat.mul_le_mul_of_nonneg_left (ih hl) (Rat.le_trans hp.1 hp.2))

theorem product_strict (l : List Pair) (h : ∀ p ∈ l, Good p)
    (hpos : ∀ p ∈ l, 0 < p.1) (hs : ∃ p ∈ l, p.1 < p.2) :
    FullProd l < SubProd l := by
  induction l with
  | nil => simp at hs
  | cons p l ih =>
    have hp := h p (by simp)
    have hpp := hpos p (by simp)
    have hl : ∀ q ∈ l, Good q := fun q hq => h q (by simp [hq])
    have hpl : ∀ q ∈ l, 0 < q.1 := fun q hq => hpos q (by simp [hq])
    change p.1 * FullProd l < p.2 * SubProd l
    obtain ⟨q,hq,hlt⟩ := hs
    simp only [List.mem_cons] at hq
    rcases hq with he | hm
    · subst q
      have h1 := Rat.mul_lt_mul_of_pos_right hlt (full_prod_pos l hpl)
      have h2 := Rat.mul_le_mul_of_nonneg_left (product_monotone l hl) (Rat.le_trans hp.1 hp.2)
      exact (Rat.lt_iff_le_and_not_ge).2 ⟨Rat.le_trans (Rat.le_of_lt h1) h2,
        fun hh => (Rat.lt_iff_le_and_not_ge.mp h1).2 (Rat.le_trans h2 hh)⟩
    · have h1 := Rat.mul_le_mul_of_nonneg_right hp.2 (full_prod_nonneg l hl)
      have h2 := Rat.mul_lt_mul_of_pos_left (ih hl hpl ⟨q,hm,hlt⟩)
        ((Rat.lt_iff_le_and_not_ge).2 ⟨Rat.le_trans (Rat.le_of_lt hpp) hp.2,
           fun hh => (Rat.lt_iff_le_and_not_ge.mp hpp).2 (Rat.le_trans hp.2 hh)⟩)
      exact (Rat.lt_iff_le_and_not_ge).2 ⟨Rat.le_trans h1 (Rat.le_of_lt h2),
        fun hh => (Rat.lt_iff_le_and_not_ge.mp h2).2 (Rat.le_trans hh h1)⟩

theorem sum_monotone (l : List (List Pair)) (h : ∀ t ∈ l, ∀ p ∈ t, Good p) :
    FullSum l ≤ SubSum l := by
  induction l with
  | nil => exact Rat.le_refl
  | cons t l ih =>
    have ht := product_monotone t (h t (by simp))
    have hl := ih (fun s hs => h s (by simp [hs]))
    change FullProd t + FullSum l ≤ SubProd t + SubSum l
    exact Rat.le_trans (Rat.add_le_add_right.mpr ht) (Rat.add_le_add_left.mpr hl)

theorem density_strict (l : List (List Pair)) (h : ∀ t ∈ l, ∀ p ∈ t, Good p)
    (hs : ∃ t ∈ l, (∀ p ∈ t, 0 < p.1) ∧ (∃ p ∈ t, p.1 < p.2)) :
    FullSum l < SubSum l := by
  induction l with
  | nil => simp at hs
  | cons t l ih =>
    change FullProd t + FullSum l < SubProd t + SubSum l
    obtain ⟨s,hmem,hpos,hstrict⟩ := hs
    simp only [List.mem_cons] at hmem
    rcases hmem with he | hm
    · subst s
      have h1 : FullProd t + FullSum l < SubProd t + FullSum l :=
        Rat.add_lt_add_right.mpr (product_strict t (h t (by simp)) hpos hstrict)
      have h2 : SubProd t + FullSum l ≤ SubProd t + SubSum l :=
        Rat.add_le_add_left.mpr (sum_monotone l (fun s hs => h s (by simp [hs])))
      exact (Rat.lt_iff_le_and_not_ge).2 ⟨Rat.le_trans (Rat.le_of_lt h1) h2,
        fun hh => (Rat.lt_iff_le_and_not_ge.mp h1).2 (Rat.le_trans h2 hh)⟩
    · have h1 : FullProd t + FullSum l ≤ SubProd t + FullSum l :=
        Rat.add_le_add_right.mpr (product_monotone t (h t (by simp)))
      have h2 : SubProd t + FullSum l < SubProd t + SubSum l :=
        Rat.add_lt_add_left.mpr (ih (fun s hs => h s (by simp [hs])) ⟨s,hm,hpos,hstrict⟩)
      exact (Rat.lt_iff_le_and_not_ge).2 ⟨Rat.le_trans h1 (Rat.le_of_lt h2),
        fun hh => (Rat.lt_iff_le_and_not_ge.mp h2).2 (Rat.le_trans hh h1)⟩

/-- The factor 1/t strictly increases when a positive top count decreases. -/
theorem reciprocal_strict (a b : Rat) (ha : 0 < a) (hab : a < b) : b⁻¹ < a⁻¹ := by
  have hb : 0 < b := (Rat.lt_iff_le_and_not_ge).2
    ⟨Rat.le_trans (Rat.le_of_lt ha) (Rat.le_of_lt hab), fun hh =>
      (Rat.lt_iff_le_and_not_ge.mp ha).2 (Rat.le_trans (Rat.le_of_lt hab) hh)⟩
  apply (Rat.mul_lt_mul_left ha).1
  rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt ha)]
  apply (Rat.mul_lt_mul_right hb).1
  rw [Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hb), Rat.mul_one, Rat.one_mul]
  exact hab

/-- A positive, uniform incidence double-count gives the normalized ratio bound. -/
theorem incidence_ratio (b r t T n N : Nat) (_ht : 0 < t) (_hT : 0 < T)
    (hr : 0 < r) (hfull : b*T = r*N) (hpart : b*t ≤ r*n) :
    N*t ≤ n*T := by
  have h1 : b*t*T ≤ r*n*T := Nat.mul_le_mul_right T hpart
  have h2 : b*t*T = r*(N*t) := by
    rw [Nat.mul_right_comm b t T, hfull, Nat.mul_assoc]
  have h3 : r*(N*t) ≤ r*(n*T) := by
    rw [← h2, ← Nat.mul_assoc]; exact h1
  exact Nat.le_of_mul_le_mul_left h3 hr

#print axioms product_monotone
#print axioms product_strict
#print axioms density_strict
#print axioms reciprocal_strict
#print axioms incidence_ratio
end DensityFace64
