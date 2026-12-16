import Std

/-! Kernel arithmetic for the cross-coset pivot and coalescence theorem.
    The mathematical manuscript supplies the monomial-ideal and orbit bridges.
    No external libraries or axioms. -/
namespace Pivot39

theorem sub_mod (d z a : Int) (_hd : 0 < d)
    (hz0 : 0 ≤ z) (hz1 : z < d) (ha0 : 0 ≤ a) (ha1 : a ≤ d) :
    (z-a)%d = z-a + (if z<a then d else 0) := by
  by_cases h : z<a
  · have hh : (z-a+d)%d = (z-a)%d := by
      rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
    rw [ite_eq_left h, ← hh, Int.emod_eq_of_lt (by omega) (by omega)]
  · rw [ite_eq_right h, Int.add_zero, Int.emod_eq_of_lt (by omega) (by omega)]

theorem add_mod (d z a : Int) (_hd : 0 < d)
    (hz0 : 0 ≤ z) (hz1 : z < d) (ha0 : 0 ≤ a) (ha1 : a < d) :
    (z+a)%d = z+a - (if d≤z+a then d else 0) := by
  by_cases h : d≤z+a
  · have hh : ((z+a-d)+d)%d = (z+a-d)%d := by
      rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
    have he : z+a-d+d=z+a := by omega
    rw [he] at hh
    rw [ite_eq_left h, hh, Int.emod_eq_of_lt (by omega) (by omega)]
  · rw [ite_eq_right h, Int.sub_zero, Int.emod_eq_of_lt (by omega) (by omega)]

def shiftedLevel (L z a : Int) : Int := L-1+(if z<a then 1 else 0)

/-- The pivot leader and its exact new tie set, given the unique old minimum. -/
theorem pivot_level (L z y : Int) (hL : 0≤L) (h0 : L=0 → z=y) :
    0 ≤ shiftedLevel L z (y+1) ∧
      (shiftedLevel L z (y+1)=0 ↔ L=0 ∨ (L=1 ∧ y+1≤z)) := by
  unfold shiftedLevel
  by_cases h : z<y+1
  · rw [ite_eq_left h]
    omega
  · rw [ite_eq_right h]
    have hne : L≠0 := by intro hl; have := h0 hl; omega
    omega

def wraps (d : Int) (zs : List (Int×Int)) : Int :=
  (zs.map fun p => if d≤p.1+p.2 then (1:Int) else 0).sum

def mass (d : Int) (zs : List (Int×Int)) : Int :=
  (zs.map fun p => (p.1+p.2)%d).sum

def rawMass (zs : List (Int×Int)) : Int :=
  (zs.map fun p => p.1+p.2).sum

/-- Exact mass loss under simultaneous coordinate increments, independent of dimension. -/
theorem mass_wrap (d : Int) (hd : 0<d) (zs : List (Int×Int))
    (hb : ∀ p ∈ zs, 0≤p.1 ∧ p.1<d ∧ 0≤p.2 ∧ p.2<d) :
    mass d zs = rawMass zs - d * wraps d zs := by
  induction zs with
  | nil => simp [mass,rawMass,wraps]
  | cons p ps ih =>
    have hp := hb p (by simp)
    have ht : ∀ q ∈ ps, 0≤q.1 ∧ q.1<d ∧ 0≤q.2 ∧ q.2<d := by
      intro q hq; exact hb q (by simp [hq])
    have he := add_mod d p.1 p.2 hd hp.1 hp.2.1 hp.2.2.1 hp.2.2.2
    simp only [mass, rawMass, wraps, List.map_cons, List.sum_cons] at *
    rw [he, ih ht, Int.mul_add]
    by_cases h : d≤p.1+p.2 <;> simp [h] <;> omega

/-- The exact integer budget (number of wraps, not total increment) determines feasibility. -/
theorem budget_iff (d L W : Int) (hd : 0<d) :
    0≤d*(L-W) ↔ W≤L := by
  constructor
  · intro h
    by_cases hn : W≤L
    · exact hn
    · have hl : L-W<0 := by omega
      have := Int.mul_neg_of_pos_of_neg hd hl
      omega
  · intro h
    exact Int.mul_nonneg (by omega) (by omega)

/-- A feasible increment cannot wrap any initially tight coordinate. -/
theorem tight_frozen (d z a W : Int) (hW : W≤0)
    (hwrap : d≤z+a → 1≤W) : a≤d-1-z := by omega

/-- Pair coalescence: exact mass and hit transfer for two equally spaced residues. -/
theorem pair_merge (m z : Int) (hm : 0<m) (hz0 : 0≤z) (hz1 : z<2*m) :
    (2*z+1)%(2*m) = z+(z+m)%(2*m)-(m-1) ∧
      ((2*z+1)%(2*m)=2*m-1 ↔ z=2*m-1 ∨ (z+m)%(2*m)=2*m-1) := by
  have h := add_mod (2*m) z m (by omega) hz0 hz1 (by omega) (by omega)
  by_cases hz : z<m
  · have h1 : (z+m)%(2*m)=z+m := Int.emod_eq_of_lt (by omega) (by omega)
    have h2 : (2*z+1)%(2*m)=2*z+1 := Int.emod_eq_of_lt (by omega) (by omega)
    rw [h1,h2]
    omega
  · have h1 : (z+m)%(2*m)=z-m := by rw [h, ite_eq_left (by omega)]; omega
    have h2 : (2*z+1)%(2*m)=2*z+1-2*m := by
      have he : (2*z+1-2*m+2*m)%(2*m)=(2*z+1-2*m)%(2*m) := by
        rw [Int.add_emod,Int.emod_self,Int.add_zero,Int.emod_emod]
      have hn : 2*z+1-2*m+2*m=2*z+1 := by omega
      rw [hn] at he
      rw [he,Int.emod_eq_of_lt (by omega) (by omega)]
    rw [h1,h2]
    omega

def ceilD (a d : Int) : Int := -((-a)/d)

theorem ceil_bounds (a d k : Int) (hd : 0<d)
    (lo : (k-1)*d<a) (hi : a≤k*d) : ceilD a d=k := by
  have h : (-a)/d = -k := by
    apply (Int.ediv_eq_iff_of_pos hd).2
    constructor
    · rw [Int.neg_mul]; omega
    · rw [Int.neg_mul, Int.sub_mul, Int.one_mul] at *
      omega
  unfold ceilD
  rw [h]
  omega

def m (j : Int) := 13*j+9
def A (j : Int) := 4*j+3
def B (j : Int) := 6*j+4
def C (j : Int) := 8*j+6

def D0 (j s t : Int) : Int := ceilD (s+3*t-m j+1) (2*m j) + ceilD (5*s+t-m j) (2*m j)
def D1 (j s t : Int) : Int := ceilD (s+3*t+1) (2*m j) + ceilD (5*s+t) (2*m j)-1

/-- The novel V-private low plateau witnesses, for the whole unbounded interval. -/
theorem v_low (j t : Int) (hj : 2≤j) (ht0 : 1≤t) (ht1 : t<B j) :
    D1 j (C j) t=2 ∧ (m j-5*C j-t-m j)%(2*m j)≥7 := by
  unfold D1
  have h1 : ceilD (C j+3*t+1) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,B,C] at * <;> omega
  have h2 : ceilD (5*C j+t) (2*m j)=2 := by
    apply ceil_bounds <;> simp [m,B,C] at * <;> omega
  rw [h1,h2]
  constructor
  · decide
  · have he : (m j-5*C j-t-m j)%(2*m j)=(4*m j-5*C j-t)%(2*m j) := by
      have hn : m j-5*C j-t-m j+2*m j+2*m j=4*m j-5*C j-t := by omega
      have hsum : ∀ x : Int, (x+2*m j)%(2*m j)=x%(2*m j) := by
        intro x; rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
      rw [←hn,hsum,hsum]
    rw [he,Int.emod_eq_of_lt (by simp [m,C,B] at *; omega) (by simp [m,C,B] at *; omega)]
    simp [m,C,B] at *
    omega

/-- The V-private upper plateau and source witnesses. -/
theorem v_high (j t : Int) (hj : 2≤j) (ht0 : B j<t) (ht1 : t≤m j-2) :
    D1 j (m j-1) t=4 ∧ (m j-5*(m j-1)-t-m j)%(2*m j)≥7 := by
  unfold D1
  have h1 : ceilD (m j-1+3*t+1) (2*m j)=2 := by
    apply ceil_bounds <;> simp [m,B] at * <;> omega
  have h2 : ceilD (5*(m j-1)+t) (2*m j)=3 := by
    apply ceil_bounds <;> simp [m,B] at * <;> omega
  rw [h1,h2]
  constructor
  · decide
  · have hsum : ∀ x : Int, (x+2*m j)%(2*m j)=x%(2*m j) := by
      intro x; rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
    have hn : m j-5*(m j-1)-t-m j+2*m j+2*m j+2*m j=m j+5-t := by omega
    have he : (m j-5*(m j-1)-t-m j)%(2*m j)=(m j+5-t)%(2*m j) := by
      rw [←hn,hsum,hsum,hsum]
    rw [he,Int.emod_eq_of_lt (by simp [m,B] at *; omega) (by simp [m,B] at *; omega)]
    omega

/-- Carry repair: the parity-one witnesses that become tight after one wrap. -/
theorem carry_new_ties (j : Int) (hj : 2≤j) :
    D1 j 0 (B j)=1 ∧ D1 j (A j) 0=1 := by
  unfold D1
  have h1 : ceilD (0+3*B j+1) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,B] at * <;> omega
  have h2 : ceilD (5*0+B j) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,B] at * <;> omega
  have h3 : ceilD (A j+3*0+1) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,A] at * <;> omega
  have h4 : ceilD (5*A j+0) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,A] at * <;> omega
  rw [h1,h2,h3,h4]
  decide

/-- Both double-wrap candidates have enough budget: their old gain is zero. -/
theorem double_wrap_gains (j : Int) (hj : 2≤j) :
    D0 j 0 0=0 ∧ D1 j 0 0=0 ∧ D0 j (A j-1) 0=1 ∧ D1 j (A j-1) 0=1 := by
  unfold D0 D1
  have h1 : ceilD (0+3*0-m j+1) (2*m j)=0 := by
    apply ceil_bounds <;> simp [m] at * <;> omega
  have h2 : ceilD (5*0+0-m j) (2*m j)=0 := by
    apply ceil_bounds <;> simp [m] at * <;> omega
  have h3 : ceilD (0+3*0+1) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m] at * <;> omega
  have h4 : ceilD (5*0+0) (2*m j)=0 := by
    apply ceil_bounds <;> simp [m] at * <;> omega
  have h5 : ceilD (A j-1+3*0-m j+1) (2*m j)=0 := by
    apply ceil_bounds <;> simp [m,A] at * <;> omega
  have h6 : ceilD (5*(A j-1)+0-m j) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,A] at * <;> omega
  have h7 : ceilD (A j-1+3*0+1) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,A] at * <;> omega
  have h8 : ceilD (5*(A j-1)+0) (2*m j)=1 := by
    apply ceil_bounds <;> simp [m,A] at * <;> omega
  rw [h1,h2,h3,h4,h5,h6,h7,h8]
  decide

end Pivot39

#print axioms Pivot39.sub_mod
#print axioms Pivot39.add_mod
#print axioms Pivot39.pivot_level
#print axioms Pivot39.mass_wrap
#print axioms Pivot39.budget_iff
#print axioms Pivot39.tight_frozen
#print axioms Pivot39.pair_merge
#print axioms Pivot39.ceil_bounds
#print axioms Pivot39.v_low
#print axioms Pivot39.v_high
#print axioms Pivot39.carry_new_ties
#print axioms Pivot39.double_wrap_gains
