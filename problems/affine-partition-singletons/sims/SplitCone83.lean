import Std

/-! Integer core for the radial half-cone witness and the alternative
split-wing / equal-half-weight obstructions. Geometry is analytic. -/
namespace SplitCone83

theorem central_class_dichotomy (h a b z : Int) (hh : 2 ≤ h)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hz : 0 ≤ z)
    (hm : h*(a+b)+z=h+1) :
    (a=0 ∧ b=0 ∧ z=h+1) ∨ (a+b=1 ∧ z=1) := by
  have hab : a+b≤1 := by
    apply Decidable.byContradiction
    intro hn
    have hl := Int.mul_le_mul_of_nonneg_left (show 2≤a+b by omega) (show 0≤h by omega)
    grind
  have hc : a+b=0 ∨ a+b=1 := by omega
  rcases hc with h0|h1
  · rw [h0] at hm
    left; omega
  · rw [h1] at hm
    right; omega

theorem even_radial_count_excluded (q k r1 r2 u : Int)
    (hq : 3≤q) (hk : 2≤k) (hr1 : 0≤r1) (hr2 : 0≤r2)
    (hs : r1+r2=q+2-2*k) (hc : r1=q*u+1-k) : False := by
  have hu : 1≤u := by
    apply Decidable.byContradiction
    intro hn
    have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤q by omega) (show u≤0 by omega)
    grind
  have hl := Int.mul_le_mul_of_nonneg_left hu (show 0≤q by omega)
  grind

theorem two_radial_zeros_monochrome (q r1 r2 u : Int)
    (hq : 1≤q) (hr1 : 0≤r1) (hr2 : 0≤r2)
    (hs : r1+r2=q) (hc : r1=q*u) : r1=0 ∨ r2=0 := by
  have h0 : 0≤u := by
    apply Decidable.byContradiction
    intro hn
    have hh := Int.mul_le_mul_of_nonneg_left (show u≤ -1 by omega) (show 0≤q by omega)
    grind
  have h1 : u≤1 := by
    apply Decidable.byContradiction
    intro hn
    have hh := Int.mul_le_mul_of_nonneg_left (show 2≤u by omega) (show 0≤q by omega)
    grind
  have hc' : u=0 ∨ u=1 := by omega
  rcases hc' with h|h <;> rw [h] at hc <;> simp at hc <;> omega

theorem equal_half_intermediate_divisibility (a I : Int)
    (hd : (4*a-1) ∣ I*a*a) : (4*a-1) ∣ I := by
  obtain ⟨k,hk⟩ := hd
  refine ⟨16*k-I*(4*a+1), ?_⟩
  grind

theorem positive_divisible_at_least (q I : Int) (hq : 1≤q) (hI : 1≤I)
    (hd : q ∣ I) : q≤I := by
  obtain ⟨k,hk⟩ := hd
  have hkp : 1≤k := by
    apply Decidable.byContradiction
    intro hn
    have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤q by omega) (show k≤0 by omega)
    grind
  have hh := Int.mul_le_mul_of_nonneg_left hkp (show 0≤q by omega)
  grind

theorem equal_half_defect_strict (a J : Int) (ha : 3≤a) (hJ : J≤2*a-2) :
    2*a*(2*a-1)+J < (4*a-1)*a+a*a := by
  have hh := Int.mul_nonneg (show 0≤a by omega) (show 0≤a-1 by omega)
  grind

theorem cone_mass (m : Int) : (2*m)*(m-1)+m=m*(2*m-1) := by grind

theorem cone_tangent_mass (m : Int) : m+(m-1)=2*m-1 := by omega

theorem cone_secant_mass (m : Int) : m+2*(m-1)=(2*m-1)+(m-1) := by omega

theorem sharp_split_collision (m : Int) (hm : 3≤m) : 2*m < 3*(m*(m-1)) := by
  have hh := Int.mul_nonneg (show 0≤m by omega) (show 0≤m-3 by omega)
  grind

#print axioms central_class_dichotomy
#print axioms even_radial_count_excluded
#print axioms two_radial_zeros_monochrome
#print axioms equal_half_intermediate_divisibility
#print axioms positive_divisible_at_least
#print axioms equal_half_defect_strict
#print axioms cone_mass
#print axioms cone_tangent_mass
#print axioms cone_secant_mass
#print axioms sharp_split_collision
end SplitCone83
