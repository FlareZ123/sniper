import Std

/-! Independent exact scalar checks for simultaneous tapered gap branches
and the almost contractive marker in the bounded star-shaped spectre theorem.
Integers are common-denominator representations of the scalar inequalities;
no theorem here axiomatizes or claims the full Banach-space argument. -/
namespace StarSpectre54

def Gap (D l r x : Int) : Prop :=
  (-3*D <= x ∧ x <= -r) ∨ (-l <= x ∧ x <= l) ∨ (r <= x ∧ x <= 3*D)

theorem gap_central (D l r x s : Int)
    (hl : 0 <= l) (_hlr : l <= r) (hr : r <= D)
    (hs : 0 <= s) (hsD : s <= D) (hw : s <= l ∨ r <= s)
    (hx : Gap D l r x) : Gap D l r (x+s) ∨ Gap D l r (x-s) := by
  unfold Gap at *
  omega

theorem gap_excludes (D l r s : Int)
    (hl : 0 <= l) (hls : l < s) (hsr : s < r) :
    Gap D l r 0 ∧ ¬ Gap D l r s ∧ ¬ Gap D l r (-s) := by
  unfold Gap
  omega

theorem gap_common_extremes (D l r : Int)
    (hl : 0 <= l) (hlr : l <= r) (hr : r <= D) :
    Gap D l r (-3*D) ∧ Gap D l r 0 ∧ Gap D l r (3*D) := by
  unfold Gap
  omega

/-- The nonnegative magnitude condition, with a collapsed gap interpreted as
an unrestricted interval. The fixed outer bound is checked separately. -/
def Allowed (l r z : Int) : Prop := z <= l ∨ max l r <= z

theorem taper_scale (D k l r z : Int)
    (hk : 0 <= k) (hkD : k <= D) (hl : 0 <= l)
    (hz : Allowed l r z) : Allowed (D*l) (k*r) (k*z) := by
  unfold Allowed at *
  have hkl := Int.mul_le_mul_of_nonneg_right hkD hl
  rcases hz with hmid | hflank
  · exact Or.inl (Int.le_trans (Int.mul_le_mul_of_nonneg_left hmid hk) hkl)
  · have hkr := Int.mul_le_mul_of_nonneg_left (Int.le_trans (Int.le_max_right l r) hflank) hk
    by_cases h : k*z <= D*l
    · exact Or.inl h
    · exact Or.inr (Int.max_le.mpr ⟨by omega, hkr⟩)

theorem scaled_outer_bound (D k z : Int) (hk : 0 <= k) (hkD : k <= D)
    (_hz : 0 <= z) (hz3 : z <= 3) : k*z <= D*3 := by
  exact Int.le_trans (Int.mul_le_mul_of_nonneg_left hz3 hk)
    (Int.mul_le_mul_of_nonneg_right hkD (by omega))

/-- Norming-functional lower estimate on a disjoint two-block almost square.
After taking absolute values, the dominant coordinate is a and the other b;
p bounds the diagonal evaluation and q the possible adverse cross term. -/
theorem near_square_lower (a b p q lo hi : Int)
    (hb : 0 <= b) (hba : b <= a) (hp : lo <= p)
    (hq : q <= hi) (hhi : 0 <= hi) :
    a*(lo-hi) <= a*p-b*q := by
  have ha : 0 <= a := by omega
  have hdiag := Int.mul_le_mul_of_nonneg_left hp ha
  have hcross := Int.le_trans (Int.mul_le_mul_of_nonneg_left hq hb)
    (Int.mul_le_mul_of_nonneg_right hba hhi)
  rw [Int.mul_sub]
  omega

/-- Scaled form of (1-theta)(2+12 theta) > 2+5 theta for
0 < theta <= 1/10. This is the strict support separation margin. -/
theorem marker_margin (D k : Int) (hk : 0 < k) (hsmall : 10*k <= D) :
    D*(2*D+5*k) < (D-k)*(2*D+12*k) := by
  have hpos : 0 < 5*D-12*k := by omega
  have h := Int.mul_pos hk hpos
  have h12 : D*(12*k) = 12*(D*k) := by
    rw [← Int.mul_assoc, Int.mul_comm D 12, Int.mul_assoc]
  have h5 : D*(5*k) = 5*(D*k) := by
    rw [← Int.mul_assoc, Int.mul_comm D 5, Int.mul_assoc]
  have h2' : k*(2*D) = 2*(D*k) := by
    rw [← Int.mul_assoc, Int.mul_comm k 2, Int.mul_assoc, Int.mul_comm k D]
  have h5' : k*(5*D) = 5*(D*k) := by
    rw [← Int.mul_assoc, Int.mul_comm k 5, Int.mul_assoc, Int.mul_comm k D]
  simp only [Int.mul_sub, h5'] at h
  simp only [Int.sub_mul, Int.mul_add, h12, h5, h2']
  omega

/-- A strictly larger marker support excludes the entire core. -/
theorem support_gap (core marker h s q : Int)
    (hc : core <= h+3*s) (hm : q+s <= marker)
    (hq : h+2*s < q) : core < marker := by omega

#print axioms gap_central
#print axioms gap_excludes
#print axioms gap_common_extremes
#print axioms taper_scale
#print axioms scaled_outer_bound
#print axioms near_square_lower
#print axioms marker_margin
#print axioms support_gap
end StarSpectre54
