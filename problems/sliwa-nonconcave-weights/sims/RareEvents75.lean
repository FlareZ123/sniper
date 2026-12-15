import Lean

namespace SniperRare75

/- Finite rational probability model; the countable-product probability and
   Banach-space extension are separate analytic arguments. -/
abbrev Dist (α : Type) := List (α × Rat)

def expect (d : Dist α) (f : α → Rat) : Rat :=
  match d with
  | [] => 0
  | (a,w)::ds => w * f a + expect ds f

def prodExpect (d : Dist α) : Nat → (List α → Rat) → Rat
  | 0, f => f []
  | n+1, f => expect d (fun a => prodExpect d n (fun xs => f (a::xs)))

def valid (d : Dist α) : Prop :=
  (∀ a w, (a,w) ∈ d → 0 ≤ w) ∧ expect d (fun _ => 1) = 1

theorem expect_add (d : Dist α) (f g : α → Rat) :
    expect d (fun a => f a + g a) = expect d f + expect d g := by
  induction d with
  | nil => simp [expect, Rat.add_zero]
  | cons p ds ih =>
    rcases p with ⟨a,w⟩
    simp only [expect, ih, Rat.mul_add]
    grind

theorem expect_scale (d : Dist α) (c : Rat) (f : α → Rat) :
    expect d (fun a => c * f a) = c * expect d f := by
  induction d with
  | nil => simp [expect]
  | cons p ds ih =>
    rcases p with ⟨a,w⟩
    simp only [expect, ih, Rat.mul_add]
    grind

theorem expect_scale_right (d : Dist α) (c : Rat) (f : α → Rat) :
    expect d (fun a => f a * c) = expect d f * c := by
  simp only [Rat.mul_comm _ c]
  exact expect_scale d c f

theorem expect_const (d : Dist α) (c : Rat) (hv : valid d) :
    expect d (fun _ => c) = c := by
  have h := expect_scale d c (fun _ => 1)
  simpa [hv.2] using h

theorem expect_mono (d : Dist α) (f g : α → Rat)
    (hw : ∀ a w, (a,w) ∈ d → 0 ≤ w) (h : ∀ a, f a ≤ g a) :
    expect d f ≤ expect d g := by
  induction d with
  | nil => simp [expect]
  | cons p ds ih =>
    rcases p with ⟨a,w⟩
    have hp : 0 ≤ w := hw a w (by simp)
    have ht := ih (fun a w hm => hw a w (by simp [hm]))
    have hmul := Rat.mul_le_mul_of_nonneg_left (h a) hp
    simp only [expect]
    grind

theorem expect_nonneg (d : Dist α) (f : α → Rat)
    (hw : ∀ a w, (a,w) ∈ d → 0 ≤ w) (h : ∀ a, 0 ≤ f a) :
    0 ≤ expect d f := by
  have hh := expect_mono d (fun _ => 0) f hw h
  have hz : expect d (fun _ => 0) = 0 := by
    simpa [Rat.zero_mul] using expect_scale d 0 (fun _ => 1)
  rwa [hz] at hh

theorem prod_add (d : Dist α) (n : Nat) (f g : List α → Rat) :
    prodExpect d n (fun xs => f xs + g xs) = prodExpect d n f + prodExpect d n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    simp only [prodExpect, ih, expect_add]

theorem prod_scale (d : Dist α) (n : Nat) (c : Rat) (f : List α → Rat) :
    prodExpect d n (fun xs => c * f xs) = c * prodExpect d n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [prodExpect, ih, expect_scale]

theorem prod_mono (d : Dist α) (n : Nat) (f g : List α → Rat)
    (hw : ∀ a w, (a,w) ∈ d → 0 ≤ w) (h : ∀ xs, f xs ≤ g xs) :
    prodExpect d n f ≤ prodExpect d n g := by
  induction n generalizing f g with
  | zero => exact h []
  | succ n ih =>
    simp only [prodExpect]
    apply expect_mono d _ _ hw
    intro a
    apply ih
    intro xs
    exact h (a::xs)

theorem prod_const (d : Dist α) (n : Nat) (c : Rat) (hv : valid d) :
    prodExpect d n (fun _ => c) = c := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [prodExpect, ih, expect_const d c hv]

def low (high : α → Bool) (a : α) : Rat := if high a then 0 else 1

def highMoment (high : α → Bool) (v : α → Rat) (a : α) : Rat :=
  if high a then (v a).abs else 0

def noHigh (high : α → Bool) : List α → Rat
  | [] => 1
  | a::xs => low high a * noHigh high xs

def oneHigh (high : α → Bool) (v : α → Rat) : List α → Rat
  | [] => 0
  | a::xs => highMoment high v a * noHigh high xs + low high a * oneHigh high v xs

def sumHigh (high : α → Bool) (v : α → Rat) : List α → Rat
  | [] => 0
  | a::xs => (if high a then v a else 0) + sumHigh high v xs

def sumLow (high : α → Bool) (v : α → Rat) : List α → Rat
  | [] => 0
  | a::xs => (if high a then 0 else v a) + sumLow high v xs

def sumVal (v : α → Rat) : List α → Rat
  | [] => 0
  | a::xs => v a + sumVal v xs

-- Exact independent-product probability of no high atom.
theorem noHigh_expect (d : Dist α) (high : α → Bool) (n : Nat) :
    prodExpect d n (noHigh high) = (expect d (low high))^n := by
  induction n with
  | zero => simp [prodExpect,noHigh]
  | succ n ih =>
    simp only [prodExpect, noHigh, prod_scale, ih]
    rw [expect_scale_right]
    rw [Rat.pow_succ, Rat.mul_comm]

-- Expected absolute contribution on the disjoint exactly-one-high alternatives.
theorem oneHigh_expect_succ (d : Dist α) (high : α → Bool) (v : α → Rat) (n : Nat) :
    prodExpect d (n+1) (oneHigh high v) =
      ((n+1 : Nat) : Rat) * expect d (highMoment high v) * (expect d (low high))^n := by
  induction n with
  | zero => simp [prodExpect, oneHigh, noHigh, Rat.add_zero, Rat.one_mul]
  | succ n ih =>
    change expect d (fun a => prodExpect d (n+1) (fun xs => oneHigh high v (a::xs))) = _
    simp only [oneHigh, prod_add, prod_scale, noHigh_expect, ih, expect_add]
    rw [expect_scale_right, expect_scale_right]
    simp only [Rat.pow_succ, Rat.natCast_add]
    simp
    grind

-- No-high indicator really is 0 or 1, and it forces the high sum to vanish.
theorem noHigh_cases (high : α → Bool) (xs : List α) :
    noHigh high xs = 0 ∨ noHigh high xs = 1 := by
  induction xs with
  | nil => exact Or.inr rfl
  | cons a xs ih =>
    cases h : high a <;> simp [noHigh, low, h, ih]

theorem noHigh_zero_sum (high : α → Bool) (v : α → Rat) (xs : List α)
    (h : noHigh high xs = 1) : sumHigh high v xs = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases ha : high a
    · simp [noHigh, low, ha] at h
      simp [sumHigh, ha, ih h, Rat.zero_add]
    · simp [noHigh, low, ha] at h

-- The exactly-one-high contribution is bounded pointwise by absolute high sum.
theorem oneHigh_le_abs (high : α → Bool) (v : α → Rat) (xs : List α) :
    oneHigh high v xs ≤ (sumHigh high v xs).abs := by
  induction xs with
  | nil => simp [oneHigh,sumHigh,Rat.abs_zero]
  | cons a xs ih =>
    cases ha : high a
    · simpa [oneHigh, highMoment, low, sumHigh, ha, Rat.zero_add] using ih
    · rcases noHigh_cases high xs with h0 | h1
      · simp [oneHigh, highMoment, low, sumHigh, ha, h0, Rat.zero_add, Rat.abs_nonneg]
      · have hz := noHigh_zero_sum high v xs h1
        simp [oneHigh, highMoment, low, sumHigh, ha, h1, hz, Rat.add_zero]

-- For 0≤p≤1, the elementary Bernoulli lower bound.
theorem bernoulli (p : Rat) (n : Nat) (hp : 0 ≤ p) (hp1 : p ≤ 1) :
    1 - (n : Rat)*p ≤ (1-p)^n := by
  induction n with
  | zero => grind
  | succ n ih =>
    have hnon : 0 ≤ 1-p := by grind
    have h := Rat.mul_le_mul_of_nonneg_right ih hnon
    have hn : 0 ≤ (n : Rat) := by grind
    have hpp := Rat.mul_nonneg hp hp
    have hnn := Rat.mul_nonneg hn hpp
    simp only [Rat.pow_succ, Rat.natCast_add]
    grind

-- Normalization identity for a finite distribution: low mass equals one minus high mass.
theorem low_complement (d : Dist α) (high : α → Bool) (hv : valid d) :
    expect d (low high) = 1-expect d (fun a => if high a then 1 else 0) := by
  have h := expect_add d (low high) (fun a => if high a then 1 else 0)
  have he : (fun a => low high a + (if high a then 1 else 0)) = (fun _ => (1:Rat)) := by
    funext a
    cases ha : high a <;> simp [low,ha,Rat.add_zero,Rat.zero_add]
  rw [he,hv.2] at h
  grind

-- The finite-product exactly-one lower bound, including the true distribution model.
theorem rare_high_lower (d : Dist α) (high : α → Bool) (v : α → Rat)
    (n : Nat) (δ : Rat) (hv : valid d)
    (hδ : ((n+1 : Nat) : Rat) * expect d (fun a => if high a then 1 else 0) ≤ δ) :
    (1-δ)*((n+1 : Nat) : Rat)*expect d (highMoment high v) ≤
      prodExpect d (n+1) (fun xs => (sumHigh high v xs).abs) := by
  let p := expect d (fun a => if high a then 1 else 0)
  let T := expect d (highMoment high v)
  have hp0 : 0 ≤ p := by
    apply expect_nonneg d _ hv.1
    intro a
    cases ha : high a <;> simp <;> grind
  have hp1 : p ≤ 1 := by
    have h := expect_mono d (fun a => if high a then 1 else 0) (fun _ => 1) hv.1 (by intro a; cases ha : high a <;> simp <;> grind)
    simpa [p,hv.2] using h
  have hT : 0 ≤ T := by
    apply expect_nonneg d _ hv.1
    intro a
    cases ha : high a <;> simp [highMoment,ha,Rat.abs_nonneg]
  have hb := bernoulli p n hp0 hp1
  have hl := low_complement d high hv
  have hcast : 0 ≤ ((n+1 : Nat) : Rat) := by grind
  have hmul := Rat.mul_nonneg hcast hT
  have h₁ : 1-δ ≤ (1-p)^n := by
    change ((n+1 : Nat) : Rat) * p ≤ δ at hδ
    have : (n : Rat)*p ≤ δ := by
      simp only [Rat.natCast_add] at hδ
      grind
    grind
  have h₂ := Rat.mul_le_mul_of_nonneg_right h₁ hmul
  have h₃ := prod_mono d (n+1) (oneHigh high v) (fun xs => (sumHigh high v xs).abs) hv.1 (oneHigh_le_abs high v)
  rw [oneHigh_expect_succ d high v n, hl] at h₃
  change ((n+1 : Nat) : Rat)*T*(1-p)^n ≤ _ at h₃
  change (1-δ)*((n+1 : Nat) : Rat)*T ≤ _
  grind

theorem prod_scale_right (d : Dist α) (n : Nat) (c : Rat) (f : List α → Rat) :
    prodExpect d n (fun xs => f xs * c) = prodExpect d n f * c := by
  simp only [Rat.mul_comm _ c]
  exact prod_scale d n c f

theorem prod_nonneg (d : Dist α) (n : Nat) (f : List α → Rat)
    (hv : valid d) (h : ∀ xs, 0 ≤ f xs) : 0 ≤ prodExpect d n f := by
  have hh := prod_mono d n (fun _ => 0) f hv.1 h
  rwa [prod_const d n 0 hv] at hh

theorem sum_mean_zero (d : Dist α) (v : α → Rat) (hv : valid d)
    (hmean : expect d v = 0) (n : Nat) : prodExpect d n (sumVal v) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change expect d (fun a => prodExpect d n (fun xs => v a + sumVal v xs)) = 0
    simp only [prod_add, prod_const d n _ hv, ih, Rat.add_zero, hmean]

theorem sum_square_centered (d : Dist α) (v : α → Rat) (hv : valid d)
    (hmean : expect d v = 0) (n : Nat) :
    prodExpect d n (fun xs => sumVal v xs * sumVal v xs) =
      (n : Rat) * expect d (fun a => v a * v a) := by
  induction n with
  | zero => simp [prodExpect, sumVal]
  | succ n ih =>
    change expect d (fun a => prodExpect d n (fun xs => (v a + sumVal v xs)*(v a + sumVal v xs))) = _
    have he : (fun a => prodExpect d n (fun xs => (v a + sumVal v xs)*(v a + sumVal v xs))) =
        (fun a => v a * v a + (n : Rat)*expect d (fun b => v b * v b)) := by
      funext a
      have hx : (fun xs => (v a + sumVal v xs)*(v a + sumVal v xs)) =
          (fun xs => v a*v a + (2*v a)*sumVal v xs + sumVal v xs*sumVal v xs) := by
        funext xs
        grind
      rw [hx]
      simp only [prod_add, prod_const d n _ hv, prod_scale, sum_mean_zero d v hv hmean n,
        Rat.mul_zero, Rat.add_zero, ih]
    rw [he, expect_add, expect_const d _ hv]
    simp [Rat.natCast_add]
    grind

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

theorem abs_square (x : Rat) : x.abs*x.abs = x*x := by
  by_cases hx : 0 ≤ x
  · rw [Rat.abs_of_nonneg hx]
  · have hn : x ≤ 0 := by grind
    rw [Rat.abs_of_nonpos hn]
    grind

theorem prod_abs_cauchy (d : Dist α) (n : Nat) (f : List α → Rat) (hv : valid d) :
    (prodExpect d n (fun xs => (f xs).abs))*(prodExpect d n (fun xs => (f xs).abs)) ≤
      prodExpect d n (fun xs => f xs * f xs) := by
  let A := prodExpect d n (fun xs => (f xs).abs)
  have h := prod_nonneg d n (fun xs => ((f xs).abs-A)*((f xs).abs-A)) hv
    (fun xs => square_nonneg ((f xs).abs-A))
  have hx : (fun xs => ((f xs).abs-A)*((f xs).abs-A)) =
      (fun xs => f xs*f xs + (-2*A)*(f xs).abs + A*A) := by
    funext xs
    have hh := abs_square (f xs)
    grind
  rw [hx] at h
  simp only [prod_add, prod_scale, prod_const d n _ hv] at h
  change A*A ≤ _
  change 0 ≤ prodExpect d n (fun xs => f xs*f xs) + (-2*A)*A + A*A at h
  grind

theorem rat_abs_triangle (a b : Rat) : (a+b).abs ≤ a.abs + b.abs := by
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b <;> by_cases hab : 0 ≤ a+b
  all_goals
    have han : ¬ 0 ≤ a → a ≤ 0 := by intro h; grind
    have hbn : ¬ 0 ≤ b → b ≤ 0 := by intro h; grind
    have habn : ¬ 0 ≤ a+b → a+b ≤ 0 := by intro h; grind
    try rw [Rat.abs_of_nonneg ha]
    try rw [Rat.abs_of_nonneg hb]
    try rw [Rat.abs_of_nonneg hab]
    try rw [Rat.abs_of_nonpos (han ha)]
    try rw [Rat.abs_of_nonpos (hbn hb)]
    try rw [Rat.abs_of_nonpos (habn hab)]
    grind

theorem split_sum (high : α → Bool) (v : α → Rat) (xs : List α) :
    sumVal v xs = sumHigh high v xs + sumLow high v xs := by
  induction xs with
  | nil => simp [sumVal,sumHigh,sumLow,Rat.add_zero]
  | cons a xs ih =>
    cases ha : high a <;> simp only [sumVal,sumHigh,sumLow,ha,ite_true,ite_false] <;> grind

theorem low_is_sum (high : α → Bool) (v : α → Rat) (xs : List α) :
    sumLow high v xs = sumVal (fun a => if high a then 0 else v a) xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [sumLow,sumVal,ih]

-- Centered low-tail absolute first moment, via its exact second moment.
theorem rare_low_upper (d : Dist α) (high : α → Bool) (v : α → Rat)
    (n : Nat) (δ : Rat) (hv : valid d) (hδ0 : 0 ≤ δ)
    (hmean : expect d (fun a => if high a then 0 else v a) = 0)
    (hvar : ((n+1 : Nat) : Rat)*expect d (fun a => (if high a then 0 else v a)*(if high a then 0 else v a)) ≤
      (δ*((n+1 : Nat) : Rat)*expect d (highMoment high v))*(δ*((n+1 : Nat) : Rat)*expect d (highMoment high v))) :
    prodExpect d (n+1) (fun xs => (sumLow high v xs).abs) ≤
      δ*((n+1 : Nat) : Rat)*expect d (highMoment high v) := by
  let T := expect d (highMoment high v)
  let C := δ*((n+1 : Nat) : Rat)*T
  let L := prodExpect d (n+1) (fun xs => (sumLow high v xs).abs)
  have hT : 0 ≤ T := by
    apply expect_nonneg d _ hv.1
    intro a
    cases ha : high a <;> simp [highMoment,ha,Rat.abs_nonneg]
  have hcast : 0 ≤ ((n+1 : Nat) : Rat) := by grind
  have hC : 0 ≤ C := Rat.mul_nonneg (Rat.mul_nonneg hδ0 hcast) hT
  have hL : 0 ≤ L := prod_nonneg d (n+1) _ hv (fun xs => Rat.abs_nonneg)
  have hcs := prod_abs_cauchy d (n+1) (sumLow high v) hv
  have hsq : prodExpect d (n+1) (fun xs => sumLow high v xs * sumLow high v xs) =
      ((n+1 : Nat) : Rat)*expect d (fun a => (if high a then 0 else v a)*(if high a then 0 else v a)) := by
    simp only [low_is_sum]
    exact sum_square_centered d _ hv hmean (n+1)
  rw [hsq] at hcs
  change L*L ≤ _ at hcs
  change _ ≤ C*C at hvar
  have hLC : L ≤ C := by
    by_cases hh : L ≤ C
    · exact hh
    · have hlt : C < L := by grind
      have hpos : 0 < L := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_right (show C ≤ L by grind) hC
      have h2 := Rat.mul_lt_mul_of_pos_left hlt hpos
      grind
  exact hLC

-- Complete finite analogue of the lower estimate of the manuscript's §2.
-- No floating-point square roots are used: the variance hypothesis is squared.
theorem rare_total_lower (d : Dist α) (high : α → Bool) (v : α → Rat)
    (n : Nat) (δ : Rat) (hv : valid d) (hδ0 : 0 ≤ δ)
    (hrare : ((n+1 : Nat) : Rat)*expect d (fun a => if high a then 1 else 0) ≤ δ)
    (hmean : expect d (fun a => if high a then 0 else v a) = 0)
    (hvar : ((n+1 : Nat) : Rat)*expect d (fun a => (if high a then 0 else v a)*(if high a then 0 else v a)) ≤
      (δ*((n+1 : Nat) : Rat)*expect d (highMoment high v))*(δ*((n+1 : Nat) : Rat)*expect d (highMoment high v))) :
    (1-2*δ)*((n+1 : Nat) : Rat)*expect d (highMoment high v) ≤
      prodExpect d (n+1) (fun xs => (sumVal v xs).abs) := by
  let T := expect d (highMoment high v)
  let L := prodExpect d (n+1) (fun xs => (sumLow high v xs).abs)
  have hLC := rare_low_upper d high v n δ hv hδ0 hmean hvar
  change L ≤ δ*((n+1 : Nat) : Rat)*T at hLC
  have hhigh := rare_high_lower d high v n δ hv hrare
  have hsplit : ∀ xs, (sumHigh high v xs).abs ≤ (sumVal v xs).abs+(sumLow high v xs).abs := by
    intro xs
    have hs := split_sum high v xs
    have he : sumHigh high v xs = sumVal v xs - sumLow high v xs := by grind
    rw [he]
    have ht := rat_abs_triangle (sumVal v xs) (-(sumLow high v xs))
    simpa [Rat.sub_eq_add_neg, Rat.abs_neg] using ht
  have htotal := prod_mono d (n+1) _ _ hv.1 hsplit
  rw [prod_add] at htotal
  change _ ≤ prodExpect d (n+1) (fun xs => (sumVal v xs).abs)+L at htotal
  change (1-δ)*((n+1 : Nat) : Rat)*T ≤ _ at hhigh
  change (1-2*δ)*((n+1 : Nat) : Rat)*T ≤ _
  grind

-- Outside the rare event, the total sum is precisely the low sum.
theorem rare_outside_upper (d : Dist α) (high : α → Bool) (v : α → Rat)
    (n : Nat) (δ : Rat) (hv : valid d) (hδ0 : 0 ≤ δ)
    (hmean : expect d (fun a => if high a then 0 else v a) = 0)
    (hvar : ((n+1 : Nat) : Rat)*expect d (fun a => (if high a then 0 else v a)*(if high a then 0 else v a)) ≤
      (δ*((n+1 : Nat) : Rat)*expect d (highMoment high v))*(δ*((n+1 : Nat) : Rat)*expect d (highMoment high v))) :
    prodExpect d (n+1) (fun xs => noHigh high xs * (sumVal v xs).abs) ≤
      δ*((n+1 : Nat) : Rat)*expect d (highMoment high v) := by
  have h := prod_mono d (n+1) (fun xs => noHigh high xs * (sumVal v xs).abs) (fun xs => (sumLow high v xs).abs) hv.1 (by
    intro xs
    rcases noHigh_cases high xs with hz | ho
    · simp [hz, Rat.abs_nonneg]
    · have hsum := split_sum high v xs
      rw [noHigh_zero_sum high v xs ho, Rat.zero_add] at hsum
      simp [ho, hsum])
  exact Rat.le_trans h (rare_low_upper d high v n δ hv hδ0 hmean hvar)

#print axioms noHigh_expect
#print axioms oneHigh_expect_succ
#print axioms oneHigh_le_abs
#print axioms bernoulli
#print axioms rare_high_lower
#print axioms sum_square_centered
#print axioms prod_abs_cauchy
#print axioms rare_low_upper
#print axioms rare_total_lower
#print axioms rare_outside_upper

end SniperRare75
