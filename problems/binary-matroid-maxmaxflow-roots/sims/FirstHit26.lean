import Std

namespace FirstHit26

def prodOne : List Rat → Rat
  | [] => 1
  | x :: xs => (1 + x) * prodOne xs

def hit : List Rat → Rat
  | [] => 0
  | x :: xs => x * prodOne xs + hit xs

-- The ordered first-hit cost is exactly the product minus one.
theorem hit_identity (xs : List Rat) : 1 + hit xs = prodOne xs := by
  induction xs with
  | nil => simp [hit, prodOne, Rat.add_zero]
  | cons x xs ih => simp only [hit, prodOne]; grind

theorem mass_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    rw [List.sum_cons]
    exact Rat.add_nonneg (h x (by simp)) (ih (by intro y hy; exact h y (by simp [hy])))

theorem product_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ prodOne xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have hp := ih (by intro y hy; exact h y (by simp [hy]))
    simp only [prodOne]
    exact Rat.mul_nonneg (by grind) hp

theorem product_ge_one (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 1 ≤ prodOne xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have hp := ih (by intro y hy; exact h y (by simp [hy]))
    have ha : 1 ≤ 1 + x := by grind
    have hb : 0 ≤ 1+x := by grind
    have hc := Rat.mul_le_mul_of_nonneg_left hp hb
    simp only [prodOne]
    grind

-- A rational envelope for exp(sum x): the cross-multiplied form avoids
-- invoking real analysis in the kernel. This is valid for sum < 2.
theorem product_cross_bound (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hs : xs.sum < 2) : prodOne xs * (2 - xs.sum) ≤ 2 + xs.sum := by
  induction xs with
  | nil => simp [prodOne, List.sum_nil]; grind
  | cons x xs ih =>
    simp only [List.sum_cons] at hs ⊢
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by intro y hy; exact h y (by simp [hy])
    have hsn := mass_nonneg xs ht
    have hst : xs.sum < 2 := by grind
    have hprev := ih ht hst
    have ha : 0 ≤ (1+x)*(2-(x+xs.sum)) := Rat.mul_nonneg (by grind) (by grind)
    have hb := Rat.mul_le_mul_of_nonneg_left hprev ha
    have hn : 0 ≤ x * (xs.sum * xs.sum + xs.sum*x + 2*x) :=
      Rat.mul_nonneg hx (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg hsn hsn) (Rat.mul_nonneg hsn hx)) (Rat.mul_nonneg (by decide) hx))
    have hc : ((1+x)*(2-(x+xs.sum))) * (2+xs.sum) ≤ (2+(x+xs.sum))*(2-xs.sum) := by grind
    have hd : (2-xs.sum) * ((1+x)*prodOne xs*(2-(x+xs.sum))) ≤ (2-xs.sum)*(2+(x+xs.sum)) := by grind
    have he : 0 < 2-xs.sum := by grind
    simpa only [prodOne] using Rat.le_of_mul_le_mul_left hd he

theorem product_le_two (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hs : xs.sum ≤ 2/3) : prodOne xs ≤ 2 := by
  have hlt : xs.sum < 2 := by grind
  have hp := product_cross_bound xs h hlt
  have hn := product_nonneg xs h
  have hm : 4/3 ≤ 2-xs.sum := by grind
  have hk := Rat.mul_le_mul_of_nonneg_left hm hn
  have hg : prodOne xs * (4/3) ≤ 2 * (4/3) := by grind
  exact Rat.le_of_mul_le_mul_right hg (by grind)

-- Row deletion lower bound d >= 1-(P-1)/C; this is exactly
-- the row inequality needed by the simultaneous rank induction.
theorem row_ratio_cross (C P d : Rat) (hc : 1 < C)
    (_hp : 1 ≤ P) (hbudget : 2*P ≤ C+1)
    (hd : C*d ≥ C+1-P) : 0 < d ∧ P ≤ C*d := by
  have hcp : 0 < C := by grind
  have hprod : 0 < C*d := by grind
  have hdpos : 0 < d := (Rat.mul_pos_iff_of_pos_left hcp).mp hprod
  exact ⟨hdpos, by grind⟩

theorem rational_row (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hs : xs.sum ≤ 2/3) (d : Rat) (hd : 3*d ≥ 4-prodOne xs) :
    0 < d ∧ prodOne xs ≤ 3*d := by
  have hp := product_le_two xs h hs
  have h1 := product_ge_one xs h
  exact row_ratio_cross 3 (prodOne xs) d (by decide) h1 (by grind) (by grind)

-- General complex-weight envelope: b=max(1,|1+v|), x=alpha*|v|.
def envelope : List (Rat × Rat) → Rat
  | [] => 1
  | (b,x) :: xs => (b+x) * envelope xs

def firstCost : List (Rat × Rat) → Rat
  | [] => 0
  | (_,x) :: xs => x * envelope xs + firstCost xs

theorem envelope_ge_one (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 1 ≤ p.1 ∧ 0 ≤ p.2) : 1 ≤ envelope xs := by
  induction xs with
  | nil => simp [envelope]
  | cons p xs ih =>
    obtain ⟨b,x⟩ := p
    have hb := (h (b,x) (by simp)).1
    have hx := (h (b,x) (by simp)).2
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    have hp : 0 ≤ b+x := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left ht hp
    simp only [envelope]
    grind

theorem firstCost_le (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 1 ≤ p.1 ∧ 0 ≤ p.2) :
    1 + firstCost xs ≤ envelope xs := by
  induction xs with
  | nil => simp [envelope, firstCost, Rat.add_zero]
  | cons p xs ih =>
    obtain ⟨b,x⟩ := p
    have hb := (h (b,x) (by simp)).1
    have ht : ∀ p ∈ xs, 1 ≤ p.1 ∧ 0 ≤ p.2 := by
      intro y hy; exact h y (by simp [hy])
    have hprev := ih ht
    have hE := envelope_ge_one xs ht
    have hn : 0 ≤ envelope xs := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hb hn
    simp only [envelope, firstCost]
    grind

-- A finite arbitrary-rank product closure, expressed without division.
def rowProducts : List (Rat × Rat) → Rat × Rat
  | [] => (1,1)
  | (p,d) :: xs => (p*(rowProducts xs).1, d*(rowProducts xs).2)

def powRat (C : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => C * powRat C n

theorem rowProducts_bound (C : Rat) (hC : 0 ≤ C)
    (xs : List (Rat × Rat))
    (h : ∀ r ∈ xs, 0 ≤ r.1 ∧ 0 ≤ r.2 ∧ r.1 ≤ C*r.2) :
    0 ≤ (rowProducts xs).1 ∧ 0 ≤ (rowProducts xs).2 ∧
      (rowProducts xs).1 ≤ powRat C xs.length * (rowProducts xs).2 := by
  induction xs with
  | nil => simp [rowProducts,powRat]; grind
  | cons r xs ih =>
    obtain ⟨p,d⟩ := r
    obtain ⟨hp,hd,hpd⟩ := h (p,d) (by simp)
    obtain ⟨hp0,hd0,hpd0⟩ := ih (by intro y hy; exact h y (by simp [hy]))
    have h1 := Rat.mul_le_mul_of_nonneg_right hpd hp0
    have h2 := Rat.mul_le_mul_of_nonneg_left hpd0 (Rat.mul_nonneg hC hd)
    simp only [rowProducts, List.length_cons, powRat]
    exact ⟨Rat.mul_nonneg hp hp0, Rat.mul_nonneg hd hd0, by grind⟩

-- Distinguishes the unrestricted-weight first-hit envelope from the AF identity.
theorem general_row_closure (C d : Rat) (xs : List (Rat × Rat))
    (hC : 1 < C) (h : ∀ p ∈ xs, 1 ≤ p.1 ∧ 0 ≤ p.2)
    (hP : 2*envelope xs ≤ C+1) (hd : C*d ≥ C-firstCost xs) :
    0 < d ∧ envelope xs ≤ C*d := by
  have h1 := envelope_ge_one xs h
  have h2 := firstCost_le xs h
  exact row_ratio_cross C (envelope xs) d hC h1 hP (by grind)

-- More precise certificate: the actual first-hit charge need not be
-- replaced by envelope-1. It is enough that P+H <= C.
theorem exact_row_closure (C d : Rat) (xs : List (Rat × Rat))
    (hC : 1 < C) (h : ∀ p ∈ xs, 1 ≤ p.1 ∧ 0 ≤ p.2)
    (hP : envelope xs + firstCost xs ≤ C)
    (hd : C*d ≥ C-firstCost xs) :
    0 < d ∧ envelope xs ≤ C*d := by
  have h1 := envelope_ge_one xs h
  have hprod : 0 < C*d := by grind
  have hcp : 0 < C := by grind
  exact ⟨(Rat.mul_pos_iff_of_pos_left hcp).mp hprod, by grind⟩

-- Swapping two adjacent entries changes H by exactly this signed term
-- times the suffix envelope; P is invariant.
theorem adjacent_firstCost_swap (b x c y : Rat) (xs : List (Rat × Rat)) :
    firstCost ((b,x)::(c,y)::xs) - firstCost ((c,y)::(b,x)::xs) =
      (x*(c-1) - y*(b-1))*envelope xs := by
  simp only [firstCost, envelope]
  grind

theorem envelope_swap (b x c y : Rat) (xs : List (Rat × Rat)) :
    envelope ((b,x)::(c,y)::xs) = envelope ((c,y)::(b,x)::xs) := by
  simp only [envelope]
  grind

#print axioms hit_identity
#print axioms mass_nonneg
#print axioms product_nonneg
#print axioms product_ge_one
#print axioms product_cross_bound
#print axioms product_le_two
#print axioms row_ratio_cross
#print axioms rational_row
#print axioms envelope_ge_one
#print axioms firstCost_le
#print axioms rowProducts_bound
#print axioms general_row_closure
#print axioms exact_row_closure
#print axioms adjacent_firstCost_swap
#print axioms envelope_swap

end FirstHit26
