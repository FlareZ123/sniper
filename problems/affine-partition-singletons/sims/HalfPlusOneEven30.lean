import Std

/-! Supplement to HalfPlusOne30: integer core for even m=(q+1)/2.
The projective incidence and finite field interpolation arguments are analytic.
All lemmas here use general integers (not bounded computation). -/
namespace HalfPlusOneEven30

theorem small_six_cap (I d F J : Int) (hJ:3*J≤12)
    (hI:5*I≤11*J) (hF:F≤23) (hclean:(13-I)*(2*d)≤F) : d≤2 := by
  have hI8 : I≤8 := by omega
  apply Decidable.byContradiction
  intro h
  have hm := Int.mul_le_mul_of_nonneg_left (show 6≤2*d by omega)
    (show 0≤13-I by omega)
  grind

theorem small_eight_cap (I d F J : Int) (hJ:3*J≤16) (heven:J%2=0)
    (hI:7*I≤15*J) (hF:F≤31) (hclean:(17-I)*(2*d)≤F) : d≤1 := by
  have hI8 : I≤8 := by omega
  apply Decidable.byContradiction
  intro h
  have hm := Int.mul_le_mul_of_nonneg_left (show 4≤2*d by omega)
    (show 0≤17-I by omega)
  grind

theorem small_six_mass (S K J : Int) (hK:1≤K) (hS:S=6*K)
    (hJ:3*J≤12) (hD:4*S≤11*J) : S=6 := by omega

theorem small_eight_mass (S K J : Int) (hK:1≤K) (hS:S=8*K)
    (hJ:3*J≤16) (heven:J%2=0) (hD:7*S≤15*J) : S=8 := by omega

theorem maximal_defect_not_divisible (m : Int) (hm:5≤m) :
    ¬ (2*m-1) ∣ m*(m-1) := by
  intro hd
  have hd4 := Int.dvd_mul_of_dvd_right (b:=4) hd
  have hs : (2*m-1) ∣ (2*m-1)*(2*m-1) := ⟨2*m-1,rfl⟩
  have heq : (2*m-1)*(2*m-1)-4*(m*(m-1))=1 := by grind
  have hone := Int.dvd_sub hs hd4
  rw [heq] at hone
  have hmod := Int.emod_eq_zero_of_dvd hone
  have hmod1 := Int.emod_eq_of_lt (show 0≤(1:Int) by decide) (show 1<2*m-1 by omega)
  omega

-- Only the quadratic character exponent survives for even m.
theorem even_split_exponent (m k : Int) (hm:6≤m) (hme:m%2=0)
    (hk:0<k ∧ k<2*m-2) : ((2*m-2) ∣ m*k) ↔ k=m-1 := by
  constructor
  · intro hd
    have hd2 : (2*m-2) ∣ 2*m*k := by
      have z := Int.dvd_mul_of_dvd_right (b:=2) hd
      have he : 2*(m*k)=2*m*k := by grind
      rwa [he] at z
    have hd3 : (2*m-2) ∣ (2*m-2)*k := ⟨k,rfl⟩
    have hd4 := Int.dvd_sub hd2 hd3
    have he : 2*m*k-(2*m-2)*k=2*k := by grind
    rw [he] at hd4
    obtain ⟨l,hl⟩ := hd4
    have hkl : k=(m-1)*l := by grind
    have hlpos : 0<l := by
      apply Decidable.byContradiction
      intro h
      have hmul := Int.mul_le_mul_of_nonneg_left (show l≤0 by omega) (show 0≤m-1 by omega)
      grind
    have hlsmall : l<2 := by
      apply Decidable.byContradiction
      intro h
      have hmul := Int.mul_le_mul_of_nonneg_left (show 2≤l by omega) (show 0≤m-1 by omega)
      grind
    have hlone : l=1 := by omega
    rw [hlone] at hkl
    simpa using hkl
  · intro h
    subst k
    refine ⟨m/2, ?_⟩
    have h2 : m=2*(m/2) := by omega
    grind

-- Plane through the center of the split configuration: its exact integer
-- mass is 1+(m-1)b, with b radial projective directions on the plane.
theorem radial_plane_profile (m b r k : Int) (hm:6≤m)
    (hb:0≤b ∧ b≤m) (hr:0≤r ∧ r≤m) (hk:0≤k)
    (hEq:r+(2*m-1)*k=1+(m-1)*b) :
    (b%2=0 → b≤2) ∧ k=b/2 := by
  let t := b/2
  have ht : 0≤t ∧ 2*t≤m := by dsimp [t]; omega
  have hq : 0<2*m-1 := by omega
  have hrem : (1+(m-1)*b)%(2*m-1)=r := by
    rw [← hEq, Int.add_mul_emod_self_left]
    exact Int.emod_eq_of_lt hr.1 (by omega)
  by_cases hbe : b%2=0
  · have hb2 : b=2*t := by dsimp [t]; omega
    have hsmall : t≤1 := by
      apply Decidable.byContradiction
      intro hbad
      have ht2 : 2≤t := by omega
      have he : 1+(m-1)*b=(2*m-1)*(t-1)+(2*m-t) := by rw [hb2]; grind
      rw [he, Int.mul_add_emod_self_left, Int.emod_eq_of_lt (show 0≤2*m-t by omega) (show 2*m-t<2*m-1 by omega)] at hrem
      omega
    constructor
    · intro _; omega
    · have hcases : t=0∨t=1 := by omega
      rcases hcases with h0|h1
      · have hb0 : b=0 := by omega
        rw [hb0] at hEq
        have hk0 : k=0 := by
          apply Decidable.byContradiction
          intro hbad
          have hh := Int.mul_le_mul_of_nonneg_left (show 1≤k by omega) (Int.le_of_lt hq)
          grind
        omega
      · have hb2' : b=2 := by omega
        rw [hb2'] at hEq
        have hk1 : k=1 := by
          apply Decidable.byContradiction
          intro hbad
          by_cases hzero : k=0
          · subst k; simp at hEq; omega
          · have hh := Int.mul_le_mul_of_nonneg_left (show 2≤k by omega) (Int.le_of_lt hq)
            grind
        omega
  · have hbodd : b=2*t+1 := by dsimp [t]; omega
    have he : 1+(m-1)*b=(2*m-1)*t+(m-t) := by rw [hbodd]; grind
    rw [he, Int.mul_add_emod_self_left, Int.emod_eq_of_lt (show 0≤m-t by omega) (show m-t<2*m-1 by omega)] at hrem
    constructor
    · intro h; contradiction
    · have hcancel : (2*m-1)*k=(2*m-1)*t := by grind
      exact Int.le_antisymm (Int.le_of_mul_le_mul_left (Int.le_of_eq hcancel) hq)
        (Int.le_of_mul_le_mul_left (Int.le_of_eq hcancel.symm) hq)

-- If t is maximum secant size and K is the total richness through the
-- center, the pair-count forces a >=5 secant for m>=8.
theorem radial_max_secant_large (m t K : Int) (hm:8≤m) (ht:0≤t)
    (hK:0≤K ∧ K≤4*m-2) (hpair:m*(2*m+1)≤t*K) : 5≤t := by
  apply Decidable.byContradiction
  intro hbad
  have hmul := Int.mul_le_mul_of_nonneg_right (show t≤4 by omega) hK.1
  have hn := Int.mul_nonneg (show 0≤m-8 by omega) (show 0≤2*m+1 by omega)
  grind

theorem radial_cross_budget_large (m t K : Int) (hm:8≤m)
    (ht:5≤t ∧ t≤m-1) (hK:K≤4*m-2)
    (hcross:2*K≥2*(t/2)+t*(2*m+1-t)) : False := by
  have hn := Int.mul_nonneg (show 0≤t-5 by omega) (show 0≤2*m+1-t-5 by omega)
  have hf : 2≤t/2 := by omega
  grind

-- Literal q=11: pair counting and cross counting force t=5, K=22.
theorem radial_eleven_profile (t K : Int) (ht:0≤t ∧ t≤6)
    (heven:t%2=0→t≤2) (hK:0≤K ∧ K≤22)
    (hpair:78≤t*K) (hcross:2*K≥2*(t/2)+t*(13-t)) : t=5 ∧ K=22 := by
  have ht5 : t≤5 := by
    apply Decidable.byContradiction
    intro hbad
    have h6 : t=6 := by omega
    subst t
    have hh := heven (by decide)
    omega
  have ht4 : 4≤t := by
    apply Decidable.byContradiction
    intro hbad
    have hmul := Int.mul_le_mul_of_nonneg_right (show t≤3 by omega) hK.1
    omega
  have ht5' : t=5 := by
    by_cases h4:t=4
    · subst t
      have hh := heven (by decide)
      omega
    · omega
  subst t
  constructor <;> omega

theorem radial_eleven_defect (e D : Int) (hK:6+e+11=22)
    (hD:D=11*(6*5-5*e)) (hw:D≥6*5+2*(6-2)+11*2) : False := by omega

-- Equal half-weight dual case: a | e, and e is either 0 or a.
theorem half_excess_dichotomy (a e : Int) (ha:3≤a)
    (he:0≤e ∧ e<2*a) (hd:a ∣ (4*a-1)*e) : e=0∨e=a := by
  obtain ⟨k,hk⟩ := hd
  have heq : e=a*(4*e-k) := by grind
  let j := 4*e-k
  have hj0 : 0≤j := by
    apply Decidable.byContradiction
    intro hbad
    have hmul := Int.mul_le_mul_of_nonneg_left (show j≤ -1 by omega) (show 0≤a by omega)
    change e=a*j at heq
    grind
  have hj2 : j<2 := by
    apply Decidable.byContradiction
    intro hbad
    have hmul := Int.mul_le_mul_of_nonneg_left (show 2≤j by omega) (show 0≤a by omega)
    change e=a*j at heq
    grind
  have hj : j=0∨j=1 := by omega
  change e=a*j at heq
  rcases hj with hj|hj <;> rw [hj] at heq <;> simp at heq <;> omega

theorem half_positive_excess_defect (a J : Int) (ha:3≤a) (hJ:J≤2*a-2) :
    a*(2*a-1)+J < a*(2*a+1) := by grind

-- Nonnegative additive matrix with a zero in every row and column.
theorem additive_grid_zero {X Y : Type} (f:X→Y→Int)
    (hn:∀ x y,0≤f x y)
    (hr:∀ x,∃ y,f x y=0) (hc:∀ y,∃ x,f x y=0)
    (hrect:∀ x x' y y', f x y+f x' y'=f x y'+f x' y) :
    ∀ x y,f x y=0 := by
  intro x y
  obtain ⟨y',hy'⟩ := hr x
  obtain ⟨x',hx'⟩ := hc y
  have hh := hrect x x' y y'
  have h1 := hn x y
  have h2 := hn x' y'
  omega

#print axioms small_six_cap
#print axioms small_eight_cap
#print axioms small_six_mass
#print axioms small_eight_mass
#print axioms maximal_defect_not_divisible
#print axioms even_split_exponent
#print axioms radial_plane_profile
#print axioms radial_max_secant_large
#print axioms radial_cross_budget_large
#print axioms radial_eleven_profile
#print axioms radial_eleven_defect
#print axioms half_excess_dichotomy
#print axioms half_positive_excess_defect
#print axioms additive_grid_zero
end HalfPlusOneEven30
