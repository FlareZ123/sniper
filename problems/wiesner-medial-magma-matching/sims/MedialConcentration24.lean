import Lean

/-! Finite concentration inequalities used in the terminal-group entropy
argument. The sample list may repeat each index according to its weight.
Logarithms, conditional entropy, and integration are analytic interfaces. -/
namespace MedialConcentration24

variable {X : Type}

theorem sum_map_le_of_pointwise (xs : List X) (f g : X → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem sum_map_add (xs : List X) (f g : X → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

/-- Finite triangle inequality for signed sums. -/
theorem sum_abs (xs : List Int) : xs.sum.natAbs ≤ (xs.map Int.natAbs).sum := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons]
    exact Nat.le_trans (Int.natAbs_add_le _ _) (Nat.add_le_add_left ih _)

theorem sum_center (xs : List Int) (a : Int) :
    (xs.map (fun x => a-x)).sum = (xs.length : Int)*a-xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    push_cast
    rw [Int.add_mul]
    omega

/-- Jensen/triangle in unnormalized finite form, avoiding division by n. -/
theorem mean_abs_le_pair (xs : List Int) (a : Int) :
    ((xs.length : Int)*a-xs.sum).natAbs ≤ (xs.map (fun x => (a-x).natAbs)).sum := by
  have h := sum_abs (xs.map (fun x => a-x))
  rwa [sum_center, List.map_map] at h

theorem gini_budget (xs : List Int) :
    (xs.map (fun a => ((xs.length : Int)*a-xs.sum).natAbs)).sum ≤
      (xs.map (fun a => (xs.map (fun b => (a-b).natAbs)).sum)).sum := by
  exact sum_map_le_of_pointwise xs _ _ (fun a _ => mean_abs_le_pair xs a)

/-- Positive and negative parts partition the absolute value. -/
theorem abs_parts (a : Int) : a.natAbs = a.toNat + (-a).toNat := by
  by_cases h : 0 ≤ a
  · have hn : (-a).toNat = 0 := Int.toNat_of_nonpos (by omega)
    have h1 := Int.natAbs_of_nonneg h
    have h2 := Int.toNat_of_nonneg h
    omega
  · have hp : a.toNat = 0 := Int.toNat_of_nonpos (by omega)
    have h1 := Int.natAbs_of_nonneg (a := -a) (by omega)
    have h2 := Int.toNat_of_nonneg (a := -a) (by omega)
    rw [Int.natAbs_neg] at h1
    omega

theorem signed_parts (a : Int) : (a.toNat : Int) - ((-a).toNat : Int) = a := by
  by_cases h : 0 ≤ a
  · rw [Int.toNat_of_nonpos (z := -a) (by omega)]
    have hh := Int.toNat_of_nonneg h
    omega
  · rw [Int.toNat_of_nonpos (z := a) (by omega)]
    have hh := Int.toNat_of_nonneg (a := -a) (by omega)
    omega

theorem sum_signed_parts (xs : List Int) :
    Int.ofNat ((xs.map Int.toNat).sum) - Int.ofNat ((xs.map (fun x => (-x).toNat)).sum) = xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := signed_parts x
    simp only [Int.ofNat_eq_natCast, Int.natCast_add] at ih ⊢
    omega

/-- For a zero-mean list, either one-sided deviation is exactly half
of the absolute deviation. -/
theorem one_sided_half (xs : List Int) (h : xs.sum=0) :
    2*(xs.map Int.toNat).sum = (xs.map Int.natAbs).sum := by
  have hs := sum_signed_parts xs
  have hh : (xs.map Int.natAbs).sum =
      (xs.map (fun x => x.toNat+(-x).toNat)).sum := by
    congr 1
    apply List.map_congr_left
    intro a ha
    exact abs_parts a
  rw [sum_map_add] at hh
  have he : Int.ofNat ((xs.map Int.toNat).sum) = Int.ofNat ((xs.map (fun x => (-x).toNat)).sum) := by
    rw [h] at hs
    exact Int.sub_eq_zero.mp hs
  have hn := Int.ofNat_inj.mp he
  omega

theorem sum_scaled (xs : List Int) (n s : Int) :
    (xs.map (fun a => s-n*a)).sum = (xs.length : Int)*s-n*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    push_cast
    rw [Int.add_mul, Int.mul_add]
    omega

/-- Scaled deviations about the exact arithmetic mean sum to zero. -/
theorem centered_zero (xs : List Int) :
    (xs.map (fun a => xs.sum-(xs.length : Int)*a)).sum = 0 := by
  rw [sum_scaled]
  omega

/-- The lower-tail probability bound uses only Markov: if each selected
sample contributes at least K, its count times K is at most total mass. -/
theorem markov_count (xs : List X) (p : X → Bool) (f : X → Nat) (K : Nat)
    (h : ∀ x ∈ xs, p x = true → K ≤ f x) :
    (xs.filter p).length*K ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht := ih (fun y hy hp => h y (by simp [hy]) hp)
    cases hp : p x
    · simp [hp]; omega
    · have hx := h x (by simp) hp
      simp [hp, Nat.add_mul]; omega

/-- The low half-mean tail is bounded directly by the pairwise Gini
budget. This combines the exact centering, one-sided identity and
Markov argument used in the analytic proof. -/
theorem half_mean_tail (xs : List Int) :
    (xs.filter (fun a => decide (2*(xs.length : Int)*a < xs.sum))).length * xs.sum.toNat ≤
      (xs.map (fun a => (xs.map (fun b => (a-b).natAbs)).sum)).sum := by
  let d : Int → Int := fun a => xs.sum-(xs.length : Int)*a
  have h0 : (xs.map d).sum = 0 := centered_zero xs
  have hhalf := one_sided_half (xs.map d) h0
  simp only [List.map_map, Function.comp_def] at hhalf
  have hmark := markov_count xs (fun a => decide (2*(xs.length : Int)*a < xs.sum))
    (fun a => 2*(d a).toNat) xs.sum.toNat (by
      intro a ha hp
      have hl := of_decide_eq_true hp
      dsimp [d]
      rw [Int.mul_assoc] at hl
      omega)
  have he : (xs.map (fun a => 2*(d a).toNat)).sum = 2*(xs.map (fun a => (d a).toNat)).sum := by
    simp only [Nat.two_mul, sum_map_add]
  rw [he, hhalf] at hmark
  have habs : (xs.map (fun a => (d a).natAbs)).sum =
      (xs.map (fun a => ((xs.length : Int)*a-xs.sum).natAbs)).sum := by
    congr 1
    apply List.map_congr_left
    intro a ha
    dsimp [d]
    rw [← Int.natAbs_neg]
    congr 1
    omega
  rw [habs] at hmark
  exact Nat.le_trans hmark (gini_budget xs)

/-- Rational threshold algebra: s=a/b<=1/20 implies (1-5s)/(2s)>=3
and all factors in the concentration proof are nonnegative. -/
theorem threshold_scalars (a b : Nat) (h : 20*a ≤ b) :
    6*a ≤ b-5*a ∧ 4*a ≤ b ∧ 3*a ≤ b := by omega

/-- Finite decreasing-potential accounting: each interval is paid by
its own charge. The analytic application uses a monotone integral as
the potential; this is its abstract discrete telescoping core. -/
def endMass (x : Nat) : List (Nat × Nat) → Nat
  | [] => x
  | (y,_)::ys => endMass y ys

def paidChain (pot : Nat → Nat) (x : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | (y,c)::ys => pot x ≤ pot y+c ∧ paidChain pot y ys

theorem telescoping_charges (pot : Nat → Nat) (start : Nat) (steps : List (Nat × Nat))
    (h : paidChain pot start steps) :
    pot start ≤ pot (endMass start steps)+(steps.map Prod.snd).sum := by
  induction steps generalizing start with
  | nil => simp [endMass]
  | cons s ss ih =>
    obtain ⟨y,c⟩ := s
    have h1 := h.1
    have h2 := ih y h.2
    simp only [endMass, List.map_cons, List.sum_cons]
    omega

#print axioms sum_map_le_of_pointwise
#print axioms sum_map_add
#print axioms sum_abs
#print axioms sum_center
#print axioms mean_abs_le_pair
#print axioms gini_budget
#print axioms abs_parts
#print axioms signed_parts
#print axioms sum_signed_parts
#print axioms one_sided_half
#print axioms sum_scaled
#print axioms centered_zero
#print axioms markov_count
#print axioms half_mean_tail
#print axioms threshold_scalars
#print axioms telescoping_charges
end MedialConcentration24
