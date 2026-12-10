import Std

namespace CenteredGap5

def quad (a b c x : Int) : Int := a*x*x+b*x+c

theorem quad_interp (a b c x y z : Int) :
    (z-x)*quad a b c y = (z-y)*quad a b c x+(y-x)*quad a b c z-a*(z-x)*(y-x)*(z-y) := by
  grind [quad]

theorem quad_neg_between (a b c x y z : Int) (ha : 0 ≤ a)
    (hxy : x ≤ y) (hyz : y ≤ z) (hx : quad a b c x < 0)
    (hz : quad a b c z < 0) : quad a b c y < 0 := by
  by_cases h : x = z
  · have : y = x := by omega
    rwa [this]
  have hp : 0 < z-x := by omega
  have h1 : (z-y)*quad a b c x ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
  have h2 : (y-x)*quad a b c z ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
  have h3 : 0 ≤ a*(z-x)*(y-x)*(z-y) := by
    apply Int.mul_nonneg
    · apply Int.mul_nonneg
      · exact Int.mul_nonneg ha (by omega)
      · omega
    · omega
  have hsum : (z-y)*quad a b c x+(y-x)*quad a b c z < 0 := by
    by_cases h' : y < z
    · have h4 : (z-y)*quad a b c x < 0 := Int.mul_neg_of_pos_of_neg (by omega) hx
      omega
    · have h4 : (y-x)*quad a b c z < 0 := Int.mul_neg_of_pos_of_neg (by omega) hz
      omega
  by_cases hn : quad a b c y < 0
  · exact hn
  · have h4 : 0 ≤ (z-x)*quad a b c y := Int.mul_nonneg (by omega) (by omega)
    have hid := quad_interp a b c x y z
    omega

theorem gap_above (a b c q v g : Int) (ha : 0 ≤ a) (hg : 0 < g)
    (hv : q+g ≤ v) (hd : 0 ≤ 2*a*q+b)
    (hm : 0 < quad a b c q+g*(2*a*q+b)) : 0 < quad a b c v := by
  have h1 : g*(2*a*q+b) ≤ (v-q)*(2*a*q+b) :=
    Int.mul_le_mul_of_nonneg_right (by omega) hd
  have h2 : 0 ≤ a*(v-q)*(v-q) :=
    Int.mul_nonneg (Int.mul_nonneg ha (by omega)) (by omega)
  have hid : quad a b c v = quad a b c q+(v-q)*(2*a*q+b)+a*(v-q)*(v-q) := by
    grind [quad]
  omega

theorem gap_below (a b c q v g : Int) (ha : 0 ≤ a) (hg : 0 < g)
    (hv : v+g ≤ q) (hd : 0 ≤ -(2*a*q+b))
    (hm : 0 < quad a b c q+g*(-(2*a*q+b))) : 0 < quad a b c v := by
  have h1 : g*(-(2*a*q+b)) ≤ (q-v)*(-(2*a*q+b)) :=
    Int.mul_le_mul_of_nonneg_right (by omega) hd
  have h2 : 0 ≤ a*(q-v)*(q-v) :=
    Int.mul_nonneg (Int.mul_nonneg ha (by omega)) (by omega)
  have hid : quad a b c v = quad a b c q+(q-v)*(-(2*a*q+b))+a*(q-v)*(q-v) := by
    grind [quad]
  omega

def coefA (d p : Int) := (2*d*d-2*d+1)*p-4*d+3
def coefB (d p j : Int) := -2*d*d*p-2*d*j*p*p+2*d*j*p-d*p*p+3*d*p+4*d+2*j*p*p+2*j*p-4*j-2*p-2
def coefC (d p j : Int) := -(p-1)*(j*p-1)*((d-j)*p+1)
def F (d p j u : Int) := quad (coefA d p) (coefB d p j) (coefC d p j) u

def scalar (d p u l : Int) : Prop :=
  u*(u-1)*(d*p-1)*(d*p-2) = (p-1)*l*((p+2*u)*d*p-4*u-2*p*l)

theorem substitution_id (d p u l j : Int) :
    p*F d p j u - 2*(u*(u-1)*(d*p-1)*(d*p-2)-(p-1)*l*((p+2*u)*d*p-4*u-2*p*l)) =
    (p-1)*(2*l-u+1-j*p)*(d*p*p+2*d*p*u-j*p*p-2*l*p-p*u+p-4*u) := by
  simp only [F, quad, coefA, coefB, coefC]
  grind

theorem substitution (d p u l j : Int) (he : 2*l=u-1+j*p) (hs : scalar d p u l)
    (hp : 0 < p) : F d p j u = 0 := by
  have hid := substitution_id d p u l j
  have hzero : 2*l-u+1-j*p=0 := by omega
  simp [scalar] at hs
  rw [hs, hzero] at hid
  have h0 : p*F d p j u = 0 := by simpa using hid
  exact (Int.mul_eq_zero.mp h0).resolve_left (by omega)

def scaled (d p j t x : Int) := quad (coefA d p) (coefB d p j*t) (coefC d p j*t*t) x

theorem scaled_eq (d p j t u : Int) : scaled d p j t (t*u) = t*t*F d p j u := by
  grind [scaled, F, quad]

theorem digits7 (p j : Int) (hp : p%7=5) (hj : (j*p)%7=1)
    (hj0 : 0≤j) (hj1 : j<14) : j=3 ∨ j=10 := by
  rw [Int.mul_emod, hp] at hj
  omega

theorem digits89 (p j : Int) (hp : p%89=87) (hj : (j*p)%89=1)
    (hj0 : 0≤j) (hj1 : j<178) : j=44 ∨ j=133 := by
  rw [Int.mul_emod, hp] at hj
  omega

-- All identities below are over the integers, with denominators cleared.
theorem id7a (p : Int) : scaled 7 p 3 3179 (2244*p+881) = 9699720-19824720*p := by
  grind [scaled, quad, coefA, coefB, coefC]
theorem id7b (p : Int) : scaled 7 p 10 3179 (935*p-881) = 9699720-19824720*p := by
  grind [scaled, quad, coefA, coefB, coefC]
theorem der7a (p : Int) : 2*coefA 7 p*(2244*p+881)+coefB 7 p 3*3179 = 244783*p*p-60979*p+456 := by
  grind [coefA, coefB]
theorem der7b (p : Int) : -(2*coefA 7 p*(935*p-881)+coefB 7 p 10*3179) = 244783*p*p-60979*p+456 := by
  grind [coefA, coefB]
theorem id89a (p : Int) : scaled 89 p 44 8886393 (6084045*p+2236321) = 1692995815207312-73805653066872496*p := by
  grind [scaled, quad, coefA, coefB, coefC]
theorem id89b (p : Int) : scaled 89 p 133 8886393 (2802348*p-2236321) = 1692995815207312-73805653066872496*p := by
  grind [scaled, quad, coefA, coefB, coefC]
theorem der89a (p : Int) : 2*coefA 89 p*(6084045*p+2236321)+coefB 89 p 44*8886393 = 121006013481*p*p-2274510041*p+2935328 := by
  grind [coefA, coefB]
theorem der89b (p : Int) : -(2*coefA 89 p*(2802348*p-2236321)+coefB 89 p 133*8886393) = 121006013481*p*p-2274510041*p+2935328 := by
  grind [coefA, coefB]

theorem endpoint7 (p : Int) : F 7 p 10 p = -(p-1)*(3*p-1)*(4*p+1) := by
  grind [F, quad, coefA, coefB, coefC]
theorem endpoint89 (p : Int) : F 89 p 133 p = -(p-1)*(44*p-1)*(45*p+1) := by
  grind [F, quad, coefA, coefB, coefC]

-- Monotonicity certificates: each is a nonnegative product plus a positive linear term.
theorem margin7a (p : Int) (hp : 51≤p) :
    0 < 9699720-19824720*p+2*(244783*p*p-60979*p+456) := by
  have h : 0 ≤ p*(p-51) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem margin7b (p : Int) (hp : 100≤p) :
    0 < 9699720-19824720*p+(244783*p*p-60979*p+456) := by
  have h : 0 ≤ p*(p-100) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem margin89a (p : Int) (hp : 7923≤p) :
    0 < 1692995815207312-73805653066872496*p+81*(121006013481*p*p-2274510041*p+2935328) := by
  have h : 0 ≤ p*(p-7923) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem margin89b (p : Int) (hp : 20000≤p) :
    0 < 1692995815207312-73805653066872496*p+61*(121006013481*p*p-2274510041*p+2935328) := by
  have h : 0 ≤ p*(p-20000) := Int.mul_nonneg (by omega) (by omega)
  grind


theorem no_upper_grid_root (a b c q v g : Int) (ha : 0 ≤ a) (hg : 0 < g)
    (hv0 : 0 ≤ v) (hc : quad a b c 0 < 0) (hq : quad a b c q < 0)
    (hgrid : q < v → q+g ≤ v) (hd : 0 ≤ 2*a*q+b)
    (hm : 0 < quad a b c q+g*(2*a*q+b)) : quad a b c v ≠ 0 := by
  by_cases hvq : v ≤ q
  · have hn := quad_neg_between a b c 0 v q ha hv0 hvq hc hq
    omega
  · have hpos := gap_above a b c q v g ha hg (hgrid (by omega)) hd hm
    omega

theorem root_below (a b c q v z : Int) (ha : 0 ≤ a) (hvz : v ≤ z)
    (hq : quad a b c q < 0) (hz : quad a b c z < 0)
    (hzero : quad a b c v = 0) : v < q := by
  by_cases h : q ≤ v
  · have hn := quad_neg_between a b c q v z ha h hvz hq hz
    omega
  · omega

theorem exclude7a (p u : Int) (hp : p%7=5) (hu : u%49=0)
    (hu0 : 2≤u) (hu1 : u≤p-2) : F 7 p 3 u ≠ 0 := by
  intro hzero
  have hP : 51≤p := by omega
  have hA : 0≤coefA 7 p := by simp [coefA]; omega
  have hZ : scaled 7 p 3 3179 (3179*u)=0 := by rw [scaled_eq,hzero]; simp
  have hC : scaled 7 p 3 3179 0 < 0 := by
    have h1 : 0<3*p-1 := by omega
    have h2 : 0<4*p+1 := by omega
    have h3 : 0<p-1 := by omega
    have h4 : 0<(p-1)*(3*p-1)*(4*p+1) := Int.mul_pos (Int.mul_pos h3 h1) h2
    simp [scaled,quad,coefC]
    grind
  have hQ : scaled 7 p 3 3179 (2244*p+881)<0 := by rw [id7a]; omega
  have hM := margin7a p hP
  have hD : 0≤2*coefA 7 p*(2244*p+881)+coefB 7 p 3*3179 := by rw [der7a]; omega
  have hgap : 2244*p+881<3179*u → 2244*p+881+2≤3179*u := by omega
  have hN := no_upper_grid_root (coefA 7 p) (coefB 7 p 3*3179) (coefC 7 p 3*3179*3179)
    (2244*p+881) (3179*u) 2 hA (by decide) (by omega) hC hQ hgap hD (by
      change 0<scaled 7 p 3 3179 (2244*p+881)+2*(2*coefA 7 p*(2244*p+881)+coefB 7 p 3*3179)
      rw [id7a,der7a]
      exact hM)
  exact hN hZ

theorem exclude7b (p u : Int) (hu : u%49=0)
    (hu0 : 2≤u) (hu1 : u≤p-2) : F 7 p 10 u ≠ 0 := by
  intro hzero
  have hP : 51≤p := by omega
  have hA : 0≤coefA 7 p := by simp [coefA]; omega
  have hZ : scaled 7 p 10 3179 (3179*u)=0 := by rw [scaled_eq,hzero]; simp
  have hQ : scaled 7 p 10 3179 (935*p-881)<0 := by rw [id7b]; omega
  have hEnd : scaled 7 p 10 3179 (3179*p)<0 := by
    rw [scaled_eq,endpoint7]
    have h1 : 0<3*p-1 := by omega
    have h2 : 0<4*p+1 := by omega
    have h3 : 0<p-1 := by omega
    have h4 : 0<(p-1)*(3*p-1)*(4*p+1) := Int.mul_pos (Int.mul_pos h3 h1) h2
    grind
  have hV := root_below (coefA 7 p) (coefB 7 p 10*3179) (coefC 7 p 10*3179*3179)
    (935*p-881) (3179*u) (3179*p) hA (by omega) hQ hEnd hZ
  have hP' : 100≤p := by omega
  have hM := margin7b p hP'
  have hD : 0≤ -(2*coefA 7 p*(935*p-881)+coefB 7 p 10*3179) := by rw [der7b]; omega
  have hN := gap_below (coefA 7 p) (coefB 7 p 10*3179) (coefC 7 p 10*3179*3179)
    (935*p-881) (3179*u) 1 hA (by decide) (by omega) hD (by
      change 0<scaled 7 p 10 3179 (935*p-881)+1*(-(2*coefA 7 p*(935*p-881)+coefB 7 p 10*3179))
      rw [id7b,der7b]
      omega)
  change 0<scaled 7 p 10 3179 (3179*u) at hN
  omega

theorem exclude89a (p u : Int) (hp : p%89=87) (hu : u%7921=0)
    (hu0 : 2≤u) (hu1 : u≤p-2) : F 89 p 44 u ≠ 0 := by
  intro hzero
  have hP : 7923≤p := by omega
  have hA : 0≤coefA 89 p := by simp [coefA]; omega
  have hZ : scaled 89 p 44 8886393 (8886393*u)=0 := by rw [scaled_eq,hzero]; simp
  have hC : scaled 89 p 44 8886393 0 < 0 := by
    have h1 : 0<44*p-1 := by omega
    have h2 : 0<45*p+1 := by omega
    have h3 : 0<p-1 := by omega
    have h4 : 0<(p-1)*(44*p-1)*(45*p+1) := Int.mul_pos (Int.mul_pos h3 h1) h2
    simp [scaled,quad,coefC]
    grind
  have hQ : scaled 89 p 44 8886393 (6084045*p+2236321)<0 := by rw [id89a]; omega
  have hM := margin89a p hP
  have hD : 0≤2*coefA 89 p*(6084045*p+2236321)+coefB 89 p 44*8886393 := by rw [der89a]; omega
  have hgap : 6084045*p+2236321<8886393*u → 6084045*p+2236321+81≤8886393*u := by omega
  have hN := no_upper_grid_root (coefA 89 p) (coefB 89 p 44*8886393) (coefC 89 p 44*8886393*8886393)
    (6084045*p+2236321) (8886393*u) 81 hA (by decide) (by omega) hC hQ hgap hD (by
      change 0<scaled 89 p 44 8886393 (6084045*p+2236321)+81*(2*coefA 89 p*(6084045*p+2236321)+coefB 89 p 44*8886393)
      rw [id89a,der89a]
      exact hM)
  exact hN hZ

theorem exclude89b (p u : Int) (hp : p%89=87) (hu : u%7921=0)
    (hu0 : 2≤u) (hu1 : u≤p-2) : F 89 p 133 u ≠ 0 := by
  intro hzero
  have hP : 7923≤p := by omega
  have hA : 0≤coefA 89 p := by simp [coefA]; omega
  have hZ : scaled 89 p 133 8886393 (8886393*u)=0 := by rw [scaled_eq,hzero]; simp
  have hQ : scaled 89 p 133 8886393 (2802348*p-2236321)<0 := by rw [id89b]; omega
  have hEnd : scaled 89 p 133 8886393 (8886393*p)<0 := by
    rw [scaled_eq,endpoint89]
    have h1 : 0<44*p-1 := by omega
    have h2 : 0<45*p+1 := by omega
    have h3 : 0<p-1 := by omega
    have h4 : 0<(p-1)*(44*p-1)*(45*p+1) := Int.mul_pos (Int.mul_pos h3 h1) h2
    grind
  have hV := root_below (coefA 89 p) (coefB 89 p 133*8886393) (coefC 89 p 133*8886393*8886393)
    (2802348*p-2236321) (8886393*u) (8886393*p) hA (by omega) hQ hEnd hZ
  have hP' : 20000≤p := by omega
  have hM := margin89b p hP'
  have hD : 0≤ -(2*coefA 89 p*(2802348*p-2236321)+coefB 89 p 133*8886393) := by rw [der89b]; omega
  have hgap : 8886393*u+61≤2802348*p-2236321 := by omega
  have hN := gap_below (coefA 89 p) (coefB 89 p 133*8886393) (coefC 89 p 133*8886393*8886393)
    (2802348*p-2236321) (8886393*u) 61 hA (by decide) hgap hD (by
      change 0<scaled 89 p 133 8886393 (2802348*p-2236321)+61*(-(2*coefA 89 p*(2802348*p-2236321)+coefB 89 p 133*8886393))
      rw [id89b,der89b]
      exact hM)
  change 0<scaled 89 p 133 8886393 (8886393*u) at hN
  omega


theorem digit_bounds (d p u l j : Int) (hp : 0<p) (hu0 : 2≤u) (hu1 : u≤p-2)
    (hl0 : 1≤l) (hl1 : l<d*p) (he : 2*l=u-1+j*p) : 0≤j ∧ j<2*d := by
  constructor
  · by_cases hj : 0≤j
    · exact hj
    · have h : j*p≤(-1)*p := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      omega
  · by_cases hj : j<2*d
    · exact hj
    · have h : (2*d)*p≤j*p := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      have h' : (2*d)*p=2*(d*p) := by grind
      omega

-- These are the full residual scalar statements, not just numerical tests.
theorem rank_two_7 (p u l : Int) (hp : p%7=5) (hu : u%49=0) (hl : l%7=0)
    (hu0 : 2≤u) (hu1 : u≤p-2) (hl0 : 1≤l) (hl1 : l<7*p)
    (hdiv : p ∣ 2*l-u+1) : ¬ scalar 7 p u l := by
  intro hs
  obtain ⟨j,hj⟩ := hdiv
  have he : 2*l=u-1+j*p := by rw [Int.mul_comm p j] at hj; omega
  have hP : 0<p := by omega
  have hb := digit_bounds 7 p u l j hP hu0 hu1 hl0 hl1 he
  have hJ : (j*p)%7=1 := by
    have hjp : j*p=2*l-u+1 := by omega
    rw [hjp]
    omega
  have hF := substitution 7 p u l j he hs hP
  rcases digits7 p j hp hJ hb.1 hb.2 with h|h
  · rw [h] at hF
    exact exclude7a p u hp hu hu0 hu1 hF
  · rw [h] at hF
    exact exclude7b p u hu hu0 hu1 hF

theorem rank_two_89 (p u l : Int) (hp : p%89=87) (hu : u%7921=0) (hl : l%89=0)
    (hu0 : 2≤u) (hu1 : u≤p-2) (hl0 : 1≤l) (hl1 : l<89*p)
    (hdiv : p ∣ 2*l-u+1) : ¬ scalar 89 p u l := by
  intro hs
  obtain ⟨j,hj⟩ := hdiv
  have he : 2*l=u-1+j*p := by rw [Int.mul_comm p j] at hj; omega
  have hP : 0<p := by omega
  have hb := digit_bounds 89 p u l j hP hu0 hu1 hl0 hl1 he
  have hJ : (j*p)%89=1 := by
    have hjp : j*p=2*l-u+1 := by omega
    rw [hjp]
    omega
  have hF := substitution 89 p u l j he hs hP
  rcases digits89 p j hp hJ hb.1 hb.2 with h|h
  · rw [h] at hF
    exact exclude89a p u hp hu hu0 hu1 hF
  · rw [h] at hF
    exact exclude89b p u hp hu hu0 hu1 hF

#print axioms rank_two_7
#print axioms rank_two_89
#print axioms quad_neg_between
#print axioms gap_above
#print axioms gap_below

end CenteredGap5
