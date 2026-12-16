import Std

namespace KneserAllCurvature82

/-- Integer ceiling for positive denominator. -/
def ceilD (x t : Int) : Int := (x+t-1)/t

def distance (t s m : Int) : Int := min (2*ceilD m t) (2*ceilD s t+1)
def radial (t s m i : Int) : Int := distance t (m-i) (s+i) - distance t s m

def lo (t s i j : Int) : Int := max (-s) (i+j-t)
def hi (i j : Int) : Int := min i j

def blockMin (t s m i j : Int) : Int :=
  min (2*ceilD (m-hi i j) t) (2*ceilD (s+lo t s i j) t+1)

def savings (t s m i j : Int) : Int :=
  max 0 (distance t s m+radial t s m i+radial t s m j-blockMin t s m i j)

/-- An exact, unbounded integer-division certificate, not a finite test. -/
theorem ceil_eq_of_bounds (t x q : Int) (ht : 0<t)
    (hl : q*t-t < x) (hu : x ≤ q*t) : ceilD x t=q := by
  unfold ceilD
  have h1 := (Int.le_ediv_iff_mul_le ht (a:=q) (b:=x+t-1)).2 (by omega)
  have h2 := (Int.ediv_le_iff_le_mul ht (x:=x+t-1) (y:=q)).2 (by omega)
  omega

theorem ceil_repr (t x : Int) (ht : 0<t) :
    0 ≤ ceilD x t*t-x ∧ ceilD x t*t-x < t := by
  unfold ceilD
  have h1 := Int.ediv_mul_add_emod (x+t-1) t
  have h2 := Int.emod_nonneg (x+t-1) (by omega : t≠0)
  have h3 := Int.emod_lt_of_pos (x+t-1) ht
  omega

theorem ceil_mono (t x y : Int) (ht : 0<t) (hxy : x≤y) :
    ceilD x t≤ceilD y t := by
  unfold ceilD
  exact Int.ediv_le_ediv ht (by omega)

theorem ceil_shift (t p z : Int) (ht : 0<t) :
    ceilD (p*t+z) t = p+ceilD z t := by
  unfold ceilD
  rw [show p*t+z+t-1=p*t+(z+t-1) by omega]
  exact Int.mul_add_ediv_right p (z+t-1) (by omega)

theorem ceil_neg_one (t z : Int) (ht : 0<t) (h : -2*t<z ∧ z≤ -t) :
    ceilD z t = -1 := by
  apply ceil_eq_of_bounds t z (-1) ht <;> simp <;> omega

theorem ceil_zero (t z : Int) (ht : 0<t) (h : -t<z ∧ z≤0) :
    ceilD z t=0 := by
  apply ceil_eq_of_bounds t z 0 ht <;> simp <;> omega

theorem ceil_one (t z : Int) (ht : 0<t) (h : 0<z ∧ z≤t) :
    ceilD z t=1 := by
  apply ceil_eq_of_bounds t z 1 ht <;> simp <;> omega

/-- The distance minimum on the feasible intersection interval is attained
    at one of its endpoints; both endpoints have legal intersection sizes. -/
theorem block_min_exact (t s m i j : Int) (ht : 0<t)
    (hs : 0≤s) (hi0 : 0≤i ∧ i≤t ∧ i≤m) (hj0 : 0≤j ∧ j≤t ∧ j≤m) :
    (lo t s i j ≤ hi i j) ∧
    (∀ u : Int, lo t s i j≤u → u≤hi i j →
       blockMin t s m i j ≤ distance t (s+u) (m-u)) ∧
    (∃ u : Int, lo t s i j≤u ∧ u≤hi i j ∧
       blockMin t s m i j=distance t (s+u) (m-u)) := by
  have hI : lo t s i j ≤ hi i j := by unfold lo hi; omega
  have lower : ∀ u : Int, lo t s i j≤u → u≤hi i j →
       blockMin t s m i j ≤ distance t (s+u) (m-u) := by
    intro u hu1 hu2
    have he := ceil_mono t (m-hi i j) (m-u) ht (by omega)
    have ho := ceil_mono t (s+lo t s i j) (s+u) ht (by omega)
    unfold blockMin distance
    omega
  refine ⟨hI,lower,?_⟩
  by_cases hh : 2*ceilD (m-hi i j) t ≤ 2*ceilD (s+lo t s i j) t+1
  · refine ⟨hi i j,hI,by omega,?_⟩
    have h := lower (hi i j) hI (by omega)
    unfold blockMin distance at *
    omega
  · refine ⟨lo t s i j,by omega,hI,?_⟩
    have h := lower (lo t s i j) (by omega) hI
    unfold blockMin distance at *
    omega

/-- Exact normalized radial and block distance formulas, with Euclidean
    remainders e=tP-s, f=tQ-m. -/
def baseNorm (p q : Int) : Int := min (2*q) (2*p+1)
def radialNorm (p q t e f i : Int) : Int :=
  min (2*p+(if i≤e then 0 else 2))
      (2*q+1-(if t-f≤i then 2 else 0)) - baseNorm p q

def blockNorm (p q t e f i j : Int) : Int :=
  min (2*q-(if t-f≤min i j then 2 else 0))
      (if 1≤p ∧ i+j≤e then 2*p-1 else if i+j≤t+e then 2*p+1 else 2*p+3)

theorem normalized_base (t s m p q e f : Int) (ht : 0<t)
    (he : 0≤e ∧ e<t) (hf : 0≤f ∧ f<t)
    (hs : s=p*t-e) (hm : m=q*t-f) : distance t s m=baseNorm p q := by
  have h1 : ceilD s t=p := ceil_eq_of_bounds t s p ht (by omega) (by omega)
  have h2 : ceilD m t=q := ceil_eq_of_bounds t m q ht (by omega) (by omega)
  simp [distance,baseNorm,h1,h2]

theorem normalized_radial (t s m p q e f i : Int) (ht : 0<t)
    (he : 0≤e ∧ e<t) (hf : 0≤f ∧ f<t)
    (hs : s=p*t-e) (hm : m=q*t-f) (hi0 : 0≤i ∧ i≤t) :
    radial t s m i=radialNorm p q t e f i := by
  have base := normalized_base t s m p q e f ht he hf hs hm
  have h1 : ceilD (s+i) t=p+(if i≤e then 0 else 1) := by
    rw [show s+i=p*t+(i-e) by omega,ceil_shift t p (i-e) ht]
    by_cases h : i≤e
    · simp [h,ceil_zero t (i-e) ht (by omega)]
    · simp [h,ceil_one t (i-e) ht (by omega)]
  have h2 : ceilD (m-i) t=q-(if t-f≤i then 1 else 0) := by
    rw [show m-i=q*t+(-f-i) by omega,ceil_shift t q (-f-i) ht]
    by_cases h : t-f≤i
    · simp [h,ceil_neg_one t (-f-i) ht (by omega)]; omega
    · simp [h,ceil_zero t (-f-i) ht (by omega)]
  unfold radial radialNorm
  rw [base]
  unfold distance
  rw [h1,h2]
  split <;> split <;> omega

theorem normalized_block (t s m p q e f i j : Int) (ht : 0<t)
    (he : 0≤e ∧ e<t) (hf : 0≤f ∧ f<t)
    (hp : 0≤p) (hs0 : 0≤s) (hs : s=p*t-e) (hm : m=q*t-f)
    (hi0 : 0≤i ∧ i≤t) (hj0 : 0≤j ∧ j≤t) :
    blockMin t s m i j=blockNorm p q t e f i j := by
  have h1 : ceilD (m-hi i j) t=q-(if t-f≤min i j then 1 else 0) := by
    unfold hi
    rw [show m-min i j=q*t+(-f-min i j) by omega,ceil_shift t q (-f-min i j) ht]
    by_cases h : t-f≤min i j
    · simp [h,ceil_neg_one t (-f-min i j) ht (by omega)]; omega
    · simp [h,ceil_zero t (-f-min i j) ht (by omega)]
  have h2 : ceilD (s+lo t s i j) t =
      if 1≤p ∧ i+j≤e then p-1 else if i+j≤t+e then p else p+1 := by
    rw [show s+lo t s i j=p*t+(lo t s i j-e) by omega,ceil_shift t p (lo t s i j-e) ht]
    have hb : -t≤lo t s i j ∧ lo t s i j≤t := by unfold lo; omega
    have hcut : lo t s i j-e ≤ -t ↔ 1≤p ∧ i+j≤e := by
      have hp0 : p=0 → s=0 ∧ e=0 := by intro hh; subst p; simp at hs; omega
      have hp1 : 1≤p → t≤p*t := by
        intro hh
        have hh' := Int.mul_le_mul_of_nonneg_right hh (by omega : 0≤t)
        simpa using hh'
      unfold lo
      constructor
      · intro hh
        constructor
        · by_cases hn : 1≤p
          · exact hn
          · have pp := hp0 (by omega)
            omega
        · omega
      · intro hh
        have hx := hp1 hh.1
        omega
    by_cases hc : 1≤p ∧ i+j≤e
    · have hcc := hcut.mpr hc
      rw [if_pos hc,ceil_neg_one t (lo t s i j-e) ht (by omega)]
      omega
    · rw [if_neg hc]
      have hn : -t<lo t s i j-e := by omega
      by_cases hh : i+j≤t+e
      · rw [if_pos hh,ceil_zero t (lo t s i j-e) ht (by unfold lo at *; omega)]
        omega
      · rw [if_neg hh,ceil_one t (lo t s i j-e) ht (by unfold lo at *; omega)]
  unfold blockMin blockNorm
  rw [h1,h2]
  by_cases a : t-f≤min i j <;> by_cases b : 1≤p ∧ i+j≤e <;>
    by_cases c : i+j≤t+e <;> simp [a,b,c] <;> omega

/-- The four radial regimes. -/
def radialTable (p q t e f i : Int) : Int :=
  if q<p then (if t-f≤i then -1 else 1)
  else if q=p then (if t-f≤i then -1 else if i≤e then 0 else 1)
  else if q=p+1 then (if i≤e then -1 else if t-f≤i then 0 else 1)
  else (if i≤e then -1 else 1)

theorem radial_table (p q t e f i : Int) :
    radialNorm p q t e f i=radialTable p q t e f i := by
  unfold radialNorm radialTable baseNorm
  by_cases h : t-f≤i <;> by_cases he : i≤e <;>
    by_cases h1 : q<p <;> by_cases h2 : q=p <;> by_cases h3 : q=p+1 <;>
    simp [h,he,h1,h2,h3] <;> omega

/-- Savings matrix: zero at geodesic types; all other entries are 0,1,2.
    Only the sum cut and (in delta=2) a high suffix square remain. -/
def weightTable (p q t e f i j : Int) : Int :=
  let a := radialTable p q t e f i
  let b := radialTable p q t e f j
  if a<0 ∨ b<0 then 0
  else if q<p then 2
  else if q=p then
    if a=1 ∧ b=1 then 2 else if a≠b then 1 else if i+j≤e then 1 else 0
  else if q=p+1 then
    if a=1 ∧ b=1 then 1+(if i+j≤t+e then 1 else 0)
    else if a≠b then (if i+j≤t+e then 1 else 0) else 1
  else if i+j≤t+e then 2
  else if q=p+2 ∧ t-f≤min i j then 1 else 0

set_option maxHeartbeats 8000000
/-- Formal weight table from the exact symbolic distance formulas. -/
theorem weight_table (p q t e f i j : Int)
    (ht : 0<t) (he : 0≤e ∧ e<t) (hf : 0≤f ∧ f<t)
    (hp : 0≤p) (hq : 1≤q) (hi0 : 0≤i ∧ i≤t) (hj0 : 0≤j ∧ j≤t) :
    max 0 (baseNorm p q+radialNorm p q t e f i+radialNorm p q t e f j-
           blockNorm p q t e f i j) = weightTable p q t e f i j := by
  rw [radial_table,radial_table]
  unfold weightTable radialTable baseNorm blockNorm
  have hmin : (t-f≤min i j) ↔ (t-f≤i ∧ t-f≤j) := by omega
  simp only [hmin]
  by_cases h8 : q<p
  · simp only [h8,if_true]
    by_cases h1 : t-f≤i <;> by_cases h2 : t-f≤j <;>
      by_cases h5 : i+j≤e <;> by_cases h6 : i+j≤t+e <;>
      simp [h1,h2,h5,h6,show 1≤p by omega] <;> omega
  · simp only [h8,if_false]
    by_cases h9 : q=p
    · simp only [h9,if_true]
      by_cases h1 : t-f≤i <;> by_cases h2 : t-f≤j <;>
        by_cases h3 : i≤e <;> by_cases h4 : j≤e <;>
        by_cases h5 : i+j≤e <;> by_cases h6 : i+j≤t+e <;>
        simp [h1,h2,h3,h4,h5,h6,show 1≤p by omega] <;> omega
    · simp only [h9,if_false]
      by_cases h10 : q=p+1
      · simp only [h10,if_true]
        by_cases h1 : t-f≤i <;> by_cases h2 : t-f≤j <;>
          by_cases h3 : i≤e <;> by_cases h4 : j≤e <;>
          by_cases h5 : i+j≤e <;> by_cases h6 : i+j≤t+e <;>
          by_cases h7 : 1≤p <;>
          simp [h1,h2,h3,h4,h5,h6,h7] <;> omega
      · simp only [h10,if_false]
        by_cases h1 : t-f≤i <;> by_cases h2 : t-f≤j <;>
          by_cases h3 : i≤e <;> by_cases h4 : j≤e <;>
          by_cases h5 : i+j≤e <;> by_cases h6 : i+j≤t+e <;>
          by_cases h7 : 1≤p <;> by_cases h11 : q=p+2 <;>
          simp [h1,h2,h3,h4,h5,h6,h7,h11] <;> omega

/-- Exact matching-savings matrix theorem at actual integer arguments. -/
theorem exact_savings_table (t s m p q e f i j : Int) (ht : 0<t)
    (hs0 : 0≤s) (hm0 : 1≤m) (hp : 0≤p) (hq : 1≤q)
    (he : 0≤e ∧ e<t) (hf : 0≤f ∧ f<t)
    (hs : s=p*t-e) (hm : m=q*t-f)
    (hi0 : 0≤i ∧ i≤t) (hj0 : 0≤j ∧ j≤t) :
    savings t s m i j=weightTable p q t e f i j := by
  unfold savings
  rw [normalized_base t s m p q e f ht he hf hs hm,
      normalized_radial t s m p q e f i ht he hf hs hm hi0,
      normalized_radial t s m p q e f j ht he hf hs hm hj0,
      normalized_block t s m p q e f i j ht he hf hp hs0 hs hm hi0 hj0]
  exact weight_table p q t e f i j ht he hf hp hq hi0 hj0

#print axioms ceil_repr
#print axioms block_min_exact
#print axioms normalized_base
#print axioms normalized_radial
#print axioms normalized_block
#print axioms radial_table
#print axioms weight_table
#print axioms exact_savings_table
end KneserAllCurvature82
