import Std

namespace KneserCrossing52

/-- The factor-pair identity for reflected successive weight ratios. -/
theorem pair_factor (a x y : Int) : (a-x)*(a-y) = x*y + a*(a-x-y) := by
  grind

/-- The affine numerator of a reflected-ratio increment. -/
theorem affine_numerator (A B C z : Int) :
    (z+A)*(z+B)-z*(z+C) = (A+B-C)*z+A*B := by
  grind

/-- For nonnegative offset product the increment cannot go from positive
    to negative when the reflected product z decreases. -/
theorem even_increment (A B C z z' : Int) (hab : 0 ≤ A*B)
    (hz' : 0 < z') (hzz : z' ≤ z)
    (h : 0 < (A+B-C)*z+A*B) :
    0 < (A+B-C)*z'+A*B := by
  by_cases hc : 0 ≤ A+B-C
  · by_cases hc0 : A+B-C = 0
    · rw [hc0, Int.zero_mul] at h ⊢
      omega
    · have hpos : 0 < (A+B-C)*z' :=
        Int.mul_pos (by omega) hz'
      omega
  · have hc' : A+B-C ≤ 0 := by omega
    have hh := Int.mul_le_mul_of_nonpos_left hc' hzz
    omega

/-- The opposite one-switch rule for the odd-offset case. -/
theorem odd_increment (A B C z z' : Int) (hab : A*B ≤ 0)
    (hz' : 0 ≤ z') (hzz : z' ≤ z)
    (h : (A+B-C)*z+A*B ≤ 0) :
    (A+B-C)*z'+A*B ≤ 0 := by
  by_cases hc : 0 ≤ A+B-C
  · have hh := Int.mul_le_mul_of_nonneg_left hzz hc
    omega
  · have hh := Int.mul_nonpos_of_nonpos_of_nonneg (by omega : A+B-C ≤ 0) hz'
    omega

/-- Cross-multiplication underlying monotonicity of (u+a)/(u+b). -/
theorem increasing_fraction (u v a b : Int) (huv : u ≤ v) (hab : a ≤ b) :
    (u+a)*(v+b) ≤ (v+a)*(u+b) := by
  have h := Int.mul_nonneg (by omega : 0 ≤ v-u) (by omega : 0 ≤ b-a)
  have he : (v+a)*(u+b)-(u+a)*(v+b) = (v-u)*(b-a) := by grind
  omega

/-- For fixed s,t and larger m, every adjacent high/low odds ratio grows. -/
theorem m_odds (m m' i t : Int) (hm : m < m') (hi : i < t) :
    (m-i)*(t-i) < (m'-i)*(t-i) := by
  exact Int.mul_lt_mul_of_pos_right (by omega) (by omega)

/-- Discrete monotonicity of a function on a closed interval from one-step increments. -/
theorem interval_mono (f : Nat → Int) (l r : Nat)
    (h : ∀ i, l ≤ i → i < r → f i ≤ f (i+1)) :
    ∀ a b, l ≤ a → a ≤ b → b ≤ r → f a ≤ f b := by
  intro a b ha hab hbr
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact Int.le_refl _
  | succ b ih =>
    by_cases he : a = b+1
    · rw [he]
      exact Int.le_refl _
    · have hab' : a ≤ b := by omega
      have hb : b ≤ r := by omega
      have h1 := ih hab' hb
      have h2 := h b (by omega) (by omega)
      omega

/-- One turning cut maximizes all deficiencies if the increments are
    nonnegative before it and nonpositive from it onward. -/
theorem one_cut (f : Nat → Int) (l c r : Nat)
    (_hlc : l ≤ c) (_hcr : c ≤ r)
    (hup : ∀ i, l ≤ i → i < c → f i ≤ f (i+1))
    (hdown : ∀ i, c ≤ i → i < r → f (i+1) ≤ f i) :
    ∀ i, l ≤ i → i ≤ r → f i ≤ f c := by
  intro i hi hir
  by_cases hic : i ≤ c
  · exact interval_mono f l c hup i c hi hic (by omega)
  · have hd : ∀ j, c ≤ j → j < r → -f j ≤ -f (j+1) := by
      intro j hj hjr
      have hh := hdown j hj hjr
      omega
    have hh := interval_mono (fun j => -f j) c r hd c i (by omega) (by omega) hir
    simp at hh
    omega

/-- At the even-regime cap B=e+1, the matched-factor lower bound. -/
theorem full_interval_factor (u t e j : Int) (hu : 0 ≤ u) (hte : e+1 ≤ t) :
    (e+1-j)*(u+t-j) ≤ (u+e+1-j)*(t-j) := by
  have hh := Int.mul_nonneg hu (by omega : 0 ≤ t-e-1)
  have he : (u+e+1-j)*(t-j)-(e+1-j)*(u+t-j) = u*(t-e-1) := by grind
  omega

#print axioms pair_factor
#print axioms affine_numerator
#print axioms even_increment
#print axioms odd_increment
#print axioms increasing_fraction
#print axioms m_odds
#print axioms interval_mono
#print axioms one_cut
#print axioms full_interval_factor
end KneserCrossing52
