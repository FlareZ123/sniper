import Std

namespace BellKK

-- B(j,g) = binomial(j+g,j).  This Pascal recursion avoids assuming Mathlib.
def B : Nat → Nat → Int
  | 0, _ => 1
  | _+1, 0 => 1
  | j+1, g+1 => B j (g+1) + B (j+1) g

theorem B_pos (j g : Nat) : 0 < B j g := by
  match j, g with
  | 0, _ => simp [B]
  | _+1, 0 => simp [B]
  | j+1, g+1 =>
    rw [B]
    have h1 := B_pos j (g+1)
    have h2 := B_pos (j+1) g
    omega
termination_by j + g

theorem B_one (g : Nat) : B 1 g = (g : Int) + 1 := by
  induction g with
  | zero => simp [B]
  | succ g ih => simp only [B, ih, Int.natCast_succ]; omega

theorem B_right_one (j : Nat) : B j 1 = (j : Int) + 1 := by
  induction j with
  | zero => simp [B]
  | succ j ih => simp only [B, ih, Int.natCast_succ]

-- Literal adjacent binomial cross multiplication (j+1) B(j+1,g)
-- = (g+1) B(j,g+1), all j,g, including the boundary.
theorem slope_cross (j g : Nat) :
    ((j : Int)+1) * B (j+1) g = ((g : Int)+1) * B j (g+1) := by
  match j, g with
  | 0, g => simp [B_one, B]
  | j+1, 0 => simp [B_right_one, B]
  | j+1, g+1 =>
    have h1 := slope_cross (j+1) g
    have h2 := slope_cross j (g+1)
    simp only [Int.natCast_succ] at h1 h2 ⊢
    rw [B.eq_3 (j+1) g, B.eq_3 j (g+1)]
    grind
termination_by j + g

end BellKK

namespace BellKK

-- A,K for the positive rank j+1 and gap g, including zero gap.
def A (j g : Nat) : Int := B (j+1) g
def K (j : Nat) : Nat → Int
  | 0 => 0
  | g+1 => B (j+2) g

theorem A_step (j g : Nat) : A j (g+1) = A j g + B j (g+1) := by
  unfold A
  rw [B.eq_3 j g]
  omega

theorem K_step (j g : Nat) : K j (g+1) = K j g + B (j+1) g := by
  cases g with
  | zero => simp [K, B]
  | succ g => simp only [K]; rw [B.eq_3 (j+1) g]; exact Int.add_comm ..

def cost (p q : Nat) (j g : Nat) : Int := (q : Int) * K j g - (p : Int) * A j g

theorem cost_step (p q j g : Nat) :
    ((j : Int)+1) * (cost p q j (g+1) - cost p q j g) =
      ((q : Int) * ((g : Int)+1) - (p : Int) * ((j : Int)+1)) * B j (g+1) := by
  unfold cost
  rw [A_step, K_step]
  have hs := slope_cross j g
  grind

theorem step_decreases (p q j g : Nat) (h : q * (g+1) ≤ p * (j+1)) :
    cost p q j (g+1) ≤ cost p q j g := by
  have h' : (q : Int) * ((g : Int)+1) - (p : Int) * ((j : Int)+1) ≤ 0 := by
    have hc : ((q * (g+1) : Nat) : Int) ≤ ((p * (j+1) : Nat) : Int) := Int.ofNat_le.mpr h
    simp only [Int.natCast_mul, Int.natCast_succ] at hc
    omega
  have hmul := Int.mul_nonpos_of_nonpos_of_nonneg h' (Int.le_of_lt (B_pos j (g+1)))
  rw [← cost_step] at hmul
  by_cases hd : cost p q j (g+1) ≤ cost p q j g
  · exact hd
  · exfalso
    have hpos : 0 < ((j : Int)+1) * (cost p q j (g+1) - cost p q j g) :=
      Int.mul_pos (by omega) (by omega)
    omega

theorem step_increases (p q j g : Nat) (h : p * (j+1) ≤ q * (g+1)) :
    cost p q j g ≤ cost p q j (g+1) := by
  have h' : 0 ≤ (q : Int) * ((g : Int)+1) - (p : Int) * ((j : Int)+1) := by
    have hc : ((p * (j+1) : Nat) : Int) ≤ ((q * (g+1) : Nat) : Int) := Int.ofNat_le.mpr h
    simp only [Int.natCast_mul, Int.natCast_succ] at hc
    omega
  have hmul := Int.mul_nonneg h' (Int.le_of_lt (B_pos j (g+1)))
  rw [← cost_step] at hmul
  by_cases hd : cost p q j g ≤ cost p q j (g+1)
  · exact hd
  · exfalso
    have hneg : ((j : Int)+1) * (cost p q j (g+1) - cost p q j g) < 0 :=
      Int.mul_neg_of_pos_of_neg (by omega) (by omega)
    omega

-- Rightmost slope minimizer for any nonnegative rational p/q.
def gap (p q h j : Nat) : Nat := min h (p * (j+1) / q)

theorem gap_le_h (p q h j : Nat) : gap p q h j ≤ h := Nat.min_le_left ..

theorem gap_monotone (p q h j l : Nat) (hj : j ≤ l) :
    gap p q h j ≤ gap p q h l := by
  unfold gap
  have hdiv : p * (j+1) / q ≤ p * (l+1) / q := Nat.div_le_div_right (Nat.mul_le_mul_left p (by omega))
  omega

-- If x <= y <= slope minimizer, adding digits can only lower cost.
theorem cost_antitone_below (p q h j x y : Nat) (hq : 0 < q)
    (hxy : x ≤ y) (hy : y ≤ gap p q h j) : cost p q j y ≤ cost p q j x := by
  induction y with
  | zero =>
    have hx : x = 0 := by omega
    subst x
    exact Int.le_refl _
  | succ y ih =>
    by_cases he : x = y+1
    · subst x; exact Int.le_refl _
    · have hxy' : x ≤ y := by omega
      have hy' : y ≤ gap p q h j := by omega
      have hg : y+1 ≤ p * (j+1) / q := Nat.le_trans hy (Nat.min_le_right ..)
      have hm := (Nat.le_div_iff_mul_le hq).mp hg
      have hs := step_decreases p q j y (by simpa [Nat.mul_comm] using hm)
      exact Int.le_trans hs (ih hxy' hy')

-- Above the minimizer the slope increments have nonnegative cost.
theorem cost_monotone_above (p q h j x y : Nat) (hq : 0 < q)
    (hg : gap p q h j ≤ x) (hxy : x ≤ y) (hy : y ≤ h) :
    cost p q j x ≤ cost p q j y := by
  induction y with
  | zero =>
    have hx : x = 0 := by omega
    subst x
    exact Int.le_refl _
  | succ y ih =>
    by_cases he : x = y+1
    · subst x; exact Int.le_refl _
    · have hxy' : x ≤ y := by omega
      have hy' : y ≤ h := by omega
      have hd : p * (j+1) / q < y+1 := by
        unfold gap at hg
        omega
      have hm := (Nat.div_lt_iff_lt_mul hq).mp hd
      have hs := step_increases p q j y (by rw [Nat.mul_comm q]; omega)
      exact Int.le_trans (ih hxy' hy') hs

theorem local_minimum (p q h j g : Nat) (hq : 0 < q) (hg : g ≤ h) :
    cost p q j (gap p q h j) ≤ cost p q j g := by
  by_cases hle : g ≤ gap p q h j
  · exact cost_antitone_below p q h j g _ hq hle (Nat.le_refl _)
  · exact cost_monotone_above p q h j _ g hq (by omega) (by omega) hg

-- Missing digits contribute zero and cannot improve the chosen minimum.
theorem local_missing (p q h j : Nat) (hq : 0 < q) :
    cost p q j (gap p q h j) ≤ 0 := by
  have hc := local_minimum p q h j 0 hq (Nat.zero_le _)
  have h0 : cost p q j 0 = -(p : Int) := by simp [cost, K, A, B]
  rw [h0] at hc
  omega

end BellKK

namespace BellKK

-- A binomial digit at rank j+1 is absent or has gap g = top - (j+1).
-- Admissibility is precisely the strict top order plus initial missing digits,
-- written as weak gap order.  The leading rank n+1 has fixed gap h.
def Digits := Nat → Option Nat

def admissible (n h : Nat) (f : Digits) : Prop :=
  (∀ j, j < n → ∀ g, f j = some g → g ≤ h) ∧
  (∀ j l, j < l → l < n → ∀ g, f j = some g →
    ∃ z, f l = some z ∧ g ≤ z)

def chosen (p q h : Nat) : Digits := fun j => some (gap p q h j)

theorem chosen_admissible (n h p q : Nat) : admissible n h (chosen p q h) := by
  constructor
  · intro j hj g he
    have he' : gap p q h j = g := Option.some.inj he
    rw [← he']
    exact gap_le_h p q h j
  · intro j l hj hl g he
    have he' : gap p q h j = g := Option.some.inj he
    refine ⟨gap p q h l, rfl, ?_⟩
    rw [← he']
    exact gap_monotone p q h j l (by omega)

theorem strict_tops (n h : Nat) (f : Digits) (hf : admissible n h f)
    (j l g z : Nat) (hj : j < l) (hl : l < n)
    (hg : f j = some g) (hz : f l = some z) : j+1+g < l+1+z := by
  obtain ⟨w, hw, hgw⟩ := hf.2 j l hj hl g hg
  have hwz : w = z := Option.some.inj (hw.symm.trans hz)
  omega

def optA (j : Nat) (g : Option Nat) : Int := match g with
  | none => 0
  | some g => A j g

def optK (j : Nat) (g : Option Nat) : Int := match g with
  | none => 0
  | some g => K j g

def sumN : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_le (n : Nat) (f g : Nat → Int) (h : ∀ j, j < n → f j ≤ g j) :
    sumN n f ≤ sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN]
    exact Int.add_le_add (ih (fun j hj => h j (by omega))) (h n (by omega))

theorem sumN_linear (n p q : Nat) (f g : Nat → Int) :
    sumN n (fun j => (q : Int) * g j - (p : Int) * f j) =
      (q : Int) * sumN n g - (p : Int) * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; grind

def totalA (n h : Nat) (f : Digits) : Int := A n h + sumN n (fun j => optA j (f j))
def totalK (n h : Nat) (f : Digits) : Int := K n h + sumN n (fun j => optK j (f j))

theorem A_monotone (j x y : Nat) (h : x ≤ y) : A j x ≤ A j y := by
  induction y with
  | zero =>
    have hx : x = 0 := by omega
    rw [hx]
    exact Int.le_refl _
  | succ y ih =>
    by_cases he : x = y+1
    · rw [he]
      exact Int.le_refl _
    · have hxy : x ≤ y := by omega
      have hp := B_pos j (y+1)
      have hs := A_step j y
      have hi := ih hxy
      omega

theorem A_nonneg (j : Nat) (g : Option Nat) : 0 ≤ optA j g := by
  cases g with
  | none => simp [optA]
  | some g => exact Int.le_of_lt (B_pos (j+1) g)

theorem sum_max_digits (n h : Nat) : sumN n (fun j => A j h) = B n (h+1) - 1 := by
  induction n with
  | zero => simp [sumN, B]
  | succ n ih =>
    simp only [sumN, ih]
    unfold A
    rw [B.eq_3 n h]
    omega

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, ih]

theorem leading_interval (n h : Nat) (f : Digits) (hf : admissible n h f) :
    A n h ≤ totalA n h f ∧ totalA n h f < A n (h+1) := by
  have h0 := sumN_zero n
  have hlo := sumN_le n (fun _ => 0) (fun j => optA j (f j)) (fun j _ => A_nonneg j (f j))
  rw [h0] at hlo
  have hhi := sumN_le n (fun j => optA j (f j)) (fun j => A j h) (by
    intro j hj
    cases he : f j with
    | none => exact Int.le_of_lt (B_pos (j+1) h)
    | some g => exact A_monotone j g h (hf.1 j hj g he))
  rw [sum_max_digits] at hhi
  unfold totalA
  have hs := A_step n h
  omega

-- Exact support theorem for all admissible binomial digits.  No relaxation
-- gap: the point which attains the lower supporting line is admissible.
theorem affine_support (n h p q : Nat) (hq : 0 < q) (f : Digits)
    (hf : admissible n h f) :
    (q : Int) * totalK n h (chosen p q h) - (p : Int) * totalA n h (chosen p q h) ≤
      (q : Int) * totalK n h f - (p : Int) * totalA n h f := by
  have hl := sumN_le n
      (fun j => (q : Int) * optK j (chosen p q h j) - (p : Int) * optA j (chosen p q h j))
      (fun j => (q : Int) * optK j (f j) - (p : Int) * optA j (f j)) (by
    intro j hj
    cases he : f j with
    | none =>
      simp only [chosen, optK, optA, Int.mul_zero, Int.sub_zero]
      exact local_missing p q h j hq
    | some g =>
      simp only [chosen, optK, optA]
      exact local_minimum p q h j g hq (hf.1 j hj g he))
  rw [sumN_linear, sumN_linear] at hl
  unfold totalK totalA
  grind

-- Combine exact attainment with interval and valid expansion constraints.
theorem exact_support (n h p q : Nat) (hq : 0 < q) :
    admissible n h (chosen p q h) ∧
    (A n h ≤ totalA n h (chosen p q h) ∧ totalA n h (chosen p q h) < A n (h+1)) ∧
    ∀ f, admissible n h f →
      (q : Int) * totalK n h (chosen p q h) - (p : Int) * totalA n h (chosen p q h) ≤
      (q : Int) * totalK n h f - (p : Int) * totalA n h f := by
  have ha := chosen_admissible n h p q
  exact ⟨ha, leading_interval n h _ ha, fun f hf => affine_support n h p q hq f hf⟩

end BellKK

#print axioms BellKK.slope_cross
#print axioms BellKK.cost_step
#print axioms BellKK.strict_tops
#print axioms BellKK.leading_interval
#print axioms BellKK.affine_support
#print axioms BellKK.exact_support
