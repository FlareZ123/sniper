import Std

namespace PaleyReview60

def twicePairs (xs : List Int) : Int := (xs.map (fun x => x*(x-1))).sum
def surplus (xs : List Int) : Int := (xs.map (fun x => (x-1)*(x-2))).sum

theorem pair_surplus_identity (xs : List Int) :
    twicePairs xs = 2*(xs.sum-(xs.length : Int)) + surplus xs := by
  induction xs with
  | nil => simp [twicePairs,surplus]
  | cons a xs ih => simp [twicePairs,surplus] at *; grind

theorem surplus_term_nonneg (a : Int) (ha : 1 ≤ a) : 0 ≤ (a-1)*(a-2) := by
  by_cases h : a = 1
  · simp [h]
  · exact Int.mul_nonneg (by omega) (by omega)

theorem surplus_nonneg (xs : List Int) (hp : ∀ a ∈ xs, 1 ≤ a) : 0 ≤ surplus xs := by
  induction xs with
  | nil => simp [surplus]
  | cons a xs ih =>
    have ha := hp a (by simp)
    have hh := surplus_term_nonneg a ha
    have ht := ih (fun b hb => hp b (by simp [hb]))
    simp [surplus] at *
    omega

theorem surplus_term_ge_two (a : Int) (ha : 3 ≤ a) : 2 ≤ (a-1)*(a-2) := by
  have h := Int.mul_nonneg (show 0 ≤ a-3 by omega) (show 0 ≤ a by omega)
  grind

theorem surplus_ge_two_of_large (xs : List Int) (hp : ∀ a ∈ xs, 1 ≤ a)
    (hl : ∃ a ∈ xs, 3 ≤ a) : 2 ≤ surplus xs := by
  induction xs with
  | nil => simp at hl
  | cons a xs ih =>
    have ha := hp a (by simp)
    have ht : ∀ b ∈ xs, 1 ≤ b := fun b hb => hp b (by simp [hb])
    have hn := surplus_nonneg xs ht
    have hna := surplus_term_nonneg a ha
    obtain ⟨b,hb,hb3⟩ := hl
    rcases List.mem_cons.mp hb with he | hm
    · subst b
      have hh := surplus_term_ge_two a hb3
      simp [surplus] at *
      omega
    · have hh := ih ht ⟨b,hm,hb3⟩
      simp [surplus] at *
      omega

theorem sum_le_two_len (xs : List Int) (hp : ∀ a ∈ xs, a ≤ 2) :
    xs.sum ≤ 2*(xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := hp a (by simp)
    have ht := ih (fun b hb => hp b (by simp [hb]))
    simp at *
    omega

theorem large_fiber_exists (xs : List Int) (h : 2*(xs.length : Int) < xs.sum) :
    ∃ a ∈ xs, 3 ≤ a := by
  by_cases he : ∃ a ∈ xs, 3 ≤ a
  · exact he
  · have hb : ∀ a ∈ xs, a ≤ 2 := by
      intro a ha
      by_cases hh : a ≤ 2
      · exact hh
      · exact False.elim (he ⟨a,ha,by omega⟩)
    have hc := sum_le_two_len xs hb
    omega

-- All positive occupancies: C(k,2)>=k-1, and a missing zero
-- fiber with odd excess over double occupancy costs one extra pair.
theorem occupancy_basic (xs : List Int) (hp : ∀ a ∈ xs, 1 ≤ a) :
    2*(xs.sum-(xs.length : Int)) ≤ twicePairs xs := by
  have h1 := pair_surplus_identity xs
  have h2 := surplus_nonneg xs hp
  omega

theorem occupancy_missing (xs : List Int) (hp : ∀ a ∈ xs, 1 ≤ a)
    (hc : 2*(xs.length : Int)+1 ≤ xs.sum) :
    xs.sum+3 ≤ twicePairs xs := by
  have h1 := pair_surplus_identity xs
  have he := large_fiber_exists xs (by omega)
  have h2 := surplus_ge_two_of_large xs hp he
  omega

theorem occupancy_double_or_single (xs : List Int) (hp : ∀ a ∈ xs, 1 ≤ a)
    (heq : twicePairs xs = 2*(xs.sum-(xs.length : Int))) :
    ∀ a ∈ xs, a = 1 ∨ a = 2 := by
  intro a ha
  have h1 := pair_surplus_identity xs
  have h2 := hp a ha
  by_cases h3 : 3 ≤ a
  · have hs := surplus_ge_two_of_large xs hp ⟨a,ha,h3⟩
    omega
  · omega

-- Exact scalar saturation of the odd-part energy argument.
theorem energy_saturation (r d u b g W N delta : Int)
    (hr : r = 2*d-1) (hg : u = b+g) (hw : W ≤ d)
    (hn : 2*N ≥ d*(u-1)+4*(d-W))
    (he : delta = (r-1)*u-4*N+2*b)
    (hl : 2*(d-g) ≤ delta) :
    W = d ∧ delta = 2*(d-g) ∧ 2*N = d*(u-1) := by
  have h1 : (r-1)*u = 2*(d*(u-1)) + 2*d - 2*u := by rw [hr]; grind
  rw [h1] at he
  omega

-- There must be an unoccupied allowed direction once W=d.
theorem square_direction_bound (d s u h b g : Int)
    (hu : u = 2*d-1-s) (hb : b = d-h) (hg : g = u-b)
    (hh : h ≤ s) : g ≤ d-1 := by omega

-- The forbidden even-fiber directions exceed half of |U union {0}|.
theorem even_fiber_contradiction (u b g k : Int)
    (hu : 5 ≤ u) (hb : b = u-g) (hg : g ≤ 1) (hk : 2*k = u+1) :
    k < b := by omega

def sqEnergy (xs : List Int) : Int := (xs.map (fun a => a*a)).sum

theorem sqEnergy_nonneg (xs : List Int) : 0 ≤ sqEnergy xs := by
  induction xs with
  | nil => simp [sqEnergy]
  | cons a xs ih =>
    have ha : 0 ≤ a*a := by
      by_cases h : 0 ≤ a
      · exact Int.mul_nonneg h h
      · have hn := Int.mul_nonneg (show 0 ≤ -a by omega) (show 0 ≤ -a by omega)
        grind
    simp [sqEnergy] at *
    omega

theorem square_ge_one (a : Int) (ha : a ≠ 0) : 1 ≤ a*a := by
  by_cases h : 1 ≤ a
  · have hh := Int.mul_nonneg (show 0 ≤ a-1 by omega) (show 0 ≤ a+1 by omega)
    grind
  · have hh := Int.mul_nonneg (show 0 ≤ -a-1 by omega) (show 0 ≤ -a+1 by omega)
    grind

theorem sqEnergy_zero_iff (xs : List Int) : sqEnergy xs = 0 ↔ ∀ a ∈ xs, a = 0 := by
  induction xs with
  | nil => simp [sqEnergy]
  | cons a xs ih =>
    have ht := sqEnergy_nonneg xs
    constructor
    · intro he b hb
      have ha : a = 0 := by
        by_cases h : a = 0
        · exact h
        · have hh := square_ge_one a h
          simp [sqEnergy] at *
          omega
      have he0 : sqEnergy xs = 0 := by
        simp [sqEnergy,ha] at he ⊢
        exact he
      rcases List.mem_cons.mp hb with h | h
      · omega
      · exact ih.mp he0 b h
    · intro h
      have ha := h a (by simp)
      have he := ih.mpr (fun b hb => h b (by simp [hb]))
      simp [sqEnergy,ha] at *
      omega

theorem sum_eq_zero_of_all_zero (xs : List Int) (hall : ∀ a ∈ xs, a=0) : xs.sum=0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := hall a (by simp)
    have ht := ih (fun b hb => hall b (by simp [hb]))
    simp [ha,ht]

-- An odd total imbalance cannot have zero energy.
theorem odd_sum_energy (xs : List Int) (h : xs.sum % 2 = 1) : 1 ≤ sqEnergy xs := by
  have hn := sqEnergy_nonneg xs
  by_cases hz : sqEnergy xs = 0
  · have hall := (sqEnergy_zero_iff xs).mp hz
    have he := sum_eq_zero_of_all_zero xs hall
    omega
  · omega

def ones (xs : List Int) : Nat := match xs with
  | [] => 0
  | a::ys => (if a=1 then 1 else 0)+ones ys

theorem single_double_identity (xs : List Int) (h : ∀ a ∈ xs, a=1 ∨ a=2) :
    xs.sum + (ones xs : Int) = 2*(xs.length : Int) := by
  induction xs with
  | nil => simp [ones]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    rcases ha with ha | ha <;> simp [ones,ha] at * <;> omega

theorem unique_singleton (xs : List Int) (h : ∀ a ∈ xs, a=1 ∨ a=2)
    (hu : 2*(xs.length : Int) = xs.sum+1) : ones xs = 1 := by
  have hh := single_double_identity xs h
  omega

def nonzeroCount (xs : List Int) : Nat := match xs with
  | [] => 0
  | a::ys => (if a=0 then 0 else 1)+nonzeroCount ys

theorem nonzeroCount_le_energy (xs : List Int) : (nonzeroCount xs : Int) ≤ sqEnergy xs := by
  induction xs with
  | nil => simp [nonzeroCount,sqEnergy]
  | cons a xs ih =>
    by_cases h : a=0
    · simp [nonzeroCount,sqEnergy,h] at *; omega
    · have ha := square_ge_one a h
      simp [nonzeroCount,sqEnergy,h] at *; omega

theorem nonzeroCount_zero (xs : List Int) (hz : nonzeroCount xs=0) : ∀ a ∈ xs, a=0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a=0 := by
      by_cases h : a=0
      · exact h
      · simp [nonzeroCount,h] at hz
    have ht : nonzeroCount xs=0 := by simpa [nonzeroCount,ha] using hz
    intro b hb
    rcases List.mem_cons.mp hb with hh | hh
    · omega
    · exact ih ht b hh

theorem energy_one_count (xs : List Int) (he : sqEnergy xs=1) : nonzeroCount xs=1 := by
  have h := nonzeroCount_le_energy xs
  have hn : nonzeroCount xs ≠ 0 := by
    intro hz
    have hz' := (sqEnergy_zero_iff xs).mpr (nonzeroCount_zero xs hz)
    omega
  omega

#print axioms unique_singleton
#print axioms nonzeroCount_le_energy
#print axioms energy_one_count
#print axioms pair_surplus_identity
#print axioms occupancy_basic
#print axioms occupancy_missing
#print axioms occupancy_double_or_single
#print axioms energy_saturation
#print axioms square_direction_bound
#print axioms even_fiber_contradiction
#print axioms sqEnergy_zero_iff
#print axioms odd_sum_energy

end PaleyReview60
