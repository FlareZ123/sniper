import Std

/-! Kernel arithmetic for the single-negative phase-slot restriction and the
    exact affine checks used in the fixed-nine full-group leader classification.
    The manuscript gives the orbit, maximality and finite-enumeration bridges. -/
namespace NearPureLeader39

def wraps (d : Int) (xs : List (Int × Int)) : Int :=
  (xs.map fun p => if d ≤ p.1 + p.2 then (1 : Int) else 0).sum

def before (xs : List (Int × Int)) : Int := (xs.map Prod.fst).sum

def steps (xs : List (Int × Int)) : Int := (xs.map Prod.snd).sum

def after (d : Int) (xs : List (Int × Int)) : Int :=
  (xs.map fun p => (p.1+p.2)%d).sum

private theorem add_mod (d z a : Int) (_hd : 0 < d)
    (hz0 : 0 ≤ z) (hz1 : z < d) (ha0 : 0 ≤ a) (ha1 : a < d) :
    (z+a)%d = z+a - (if d≤z+a then d else 0) := by
  by_cases h : d≤z+a
  · have hh : ((z+a-d)+d)%d = (z+a-d)%d := by
      rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
    have he : z+a-d+d=z+a := by omega
    rw [he] at hh
    rw [ite_eq_left h, hh, Int.emod_eq_of_lt (by omega) (by omega)]
  · rw [ite_eq_right h, Int.sub_zero, Int.emod_eq_of_lt (by omega) (by omega)]

private theorem sub_mod (d z a : Int) (_hd : 0 < d)
    (hz0 : 0 ≤ z) (hz1 : z < d) (ha0 : 0 ≤ a) (ha1 : a ≤ d) :
    (z-a)%d = z-a + (if z<a then d else 0) := by
  by_cases h : z<a
  · have hh : (z-a+d)%d = (z-a)%d := by
      rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
    rw [ite_eq_left h, ← hh, Int.emod_eq_of_lt (by omega) (by omega)]
  · rw [ite_eq_right h, Int.add_zero, Int.emod_eq_of_lt (by omega) (by omega)]

theorem positive_mass (d : Int) (hd : 0<d) (xs : List (Int×Int))
    (hb : ∀ p ∈ xs, 0≤p.1 ∧ p.1<d ∧ 0≤p.2 ∧ p.2<d) :
    after d xs = before xs + steps xs - d * wraps d xs := by
  induction xs with
  | nil => simp [after,before,steps,wraps]
  | cons p ps ih =>
    have hp := hb p (by simp)
    have ht : ∀ q ∈ ps, 0≤q.1 ∧ q.1<d ∧ 0≤q.2 ∧ q.2<d := by
      intro q hq; exact hb q (by simp [hq])
    have he := add_mod d p.1 p.2 hd hp.1 hp.2.1 hp.2.2.1 hp.2.2.2
    simp only [after,before,steps,wraps,List.map_cons,List.sum_cons] at *
    rw [he, ih ht, Int.mul_add]
    by_cases h : d≤p.1+p.2 <;> simp [h] <;> omega

theorem wraps_nonneg (d : Int) (xs : List (Int×Int)) : 0≤wraps d xs := by
  induction xs with
  | nil => simp [wraps]
  | cons p ps ih =>
    simp only [wraps,List.map_cons,List.sum_cons] at *
    by_cases h : d≤p.1+p.2 <;> simp [h] <;> omega

theorem wrap_of_member (d : Int) (xs : List (Int×Int)) (p : Int×Int)
    (hp : p∈xs) (hw : d≤p.1+p.2) : 1≤wraps d xs := by
  induction xs with
  | nil => simp at hp
  | cons q qs ih =>
    simp only [List.mem_cons] at hp
    simp only [wraps,List.map_cons,List.sum_cons]
    rcases hp with he | hm
    · subst q
      rw [ite_eq_left hw]
      have hn := wraps_nonneg d qs
      unfold wraps at hn
      omega
    · have hq := ih hm
      unfold wraps at hq
      by_cases hh : d≤q.1+q.2 <;> simp [hh] <;> omega

/-- At a residue-mass minimum, a positive-row hit in a zero-sum signed column
    with exactly one negative source forces that source to underflow, and
    exactly one positive row can wrap. -/
theorem single_negative_hit (d z a : Int) (hd : 0<d)
    (hz : 0≤z ∧ z<d) (ha : 0<a ∧ a<d)
    (xs : List (Int×Int))
    (hb : ∀ p∈xs, 0≤p.1 ∧ p.1<d ∧ 0≤p.2 ∧ p.2<d)
    (hs : steps xs=a)
    (hmin : z+before xs ≤ (z-a)%d+after d xs)
    (hhit : ∃ p∈xs, p.1=d-1 ∧ 0<p.2) :
    z<a ∧ wraps d xs=1 := by
  rcases hhit with ⟨p,hp,h1,h2⟩
  have hw : 1≤wraps d xs := wrap_of_member d xs p hp (by omega)
  rw [positive_mass d hd xs hb, hs, sub_mod d z a hd hz.1 hz.2 (by omega) (by omega)] at hmin
  by_cases hu : z<a
  · rw [ite_eq_left hu] at hmin
    have hbnd : wraps d xs≤1 := by
      by_cases hn : wraps d xs≤1
      · exact hn
      · exfalso
        have hpos : 0<wraps d xs-1 := by omega
        have hp := Int.mul_pos hd hpos
        rw [Int.mul_sub,Int.mul_one] at hp
        omega
    exact ⟨hu, by omega⟩
  · rw [ite_eq_right hu] at hmin
    have hp := Int.mul_pos hd (show 0<wraps d xs by omega)
    omega

theorem wraps_append (d : Int) (a b : List (Int×Int)) :
    wraps d (a++b)=wraps d a+wraps d b := by
  simp [wraps,List.map_append,List.sum_append]

theorem two_wraps (d : Int) (a b c : List (Int×Int)) (p q : Int×Int)
    (hp : d≤p.1+p.2) (hq : d≤q.1+q.2) :
    2≤wraps d (a++p::(b++q::c)) := by
  simp only [wraps_append]
  have ha := wraps_nonneg d a
  have hb := wraps_nonneg d b
  have hc := wraps_nonneg d c
  simp [wraps,List.map_append,List.sum_append,hp,hq] at *
  omega

def m (j : Int) : Int := 12*j+11
def d (j : Int) : Int := 24*j+22

/-- A low source residue is one of exactly six explicit affine count slots. -/
theorem slots6 (j b s : Int) (hj : 5≤j) (hb : 0≤b ∧ b<12)
    (hs : 0≤s ∧ s<m j) (hr : (b-12*s)%d j<12) :
    ∃ l : Int, 0≤l ∧ l<6 ∧ s=2*l*j+(b+22*l)/12 := by
  let r := (b-12*s)%d j
  let l := -((b-12*s)/d j)
  have hd : 0<d j := by simp [d]; omega
  have h0 : 0≤r := Int.emod_nonneg _ (by omega)
  have he : b-12*s+l*d j=r := by
    dsimp [r,l]
    have h := Int.emod_add_mul_ediv (b-12*s) (d j)
    rw [Int.neg_mul, Int.mul_comm ((b-12*s)/d j) (d j)]
    omega
  have hl0 : 0≤l := by
    by_cases hn : 0≤l
    · exact hn
    · exfalso
      have hle : l≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hle (show 0≤d j by omega)
      change l*d j ≤ -1*d j at hm
      have hd' : d j=24*j+22 := rfl
      omega
  have hR : r<12 := hr
  have hl1 : l<6 := by
    by_cases hn : l<6
    · exact hn
    · exfalso
      have hm := Int.mul_le_mul_of_nonneg_right (show 6≤l by omega) (show 0≤d j by omega)
      have hd' : d j=24*j+22 := rfl
      have hm' : m j=12*j+11 := rfl
      omega
  refine ⟨l,hl0,hl1,?_⟩
  have hl : l=0 ∨ l=1 ∨ l=2 ∨ l=3 ∨ l=4 ∨ l=5 := by omega
  rcases hl with h|h|h|h|h|h <;> rw [h] at he ⊢ <;> simp [d] at he ⊢ <;> omega

/-- The analogous four source slots in the second column. -/
theorem slots4 (j b s : Int) (hj : 5≤j) (hb : 0≤b ∧ b<8)
    (hs : 0≤s ∧ s<m j) (hr : (b-8*s)%d j<8) :
    ∃ l : Int, 0≤l ∧ l<4 ∧ s=3*l*j+(b+22*l)/8 := by
  let r := (b-8*s)%d j
  let l := -((b-8*s)/d j)
  have hd : 0<d j := by simp [d]; omega
  have h0 : 0≤r := Int.emod_nonneg _ (by omega)
  have he : b-8*s+l*d j=r := by
    dsimp [r,l]
    have h := Int.emod_add_mul_ediv (b-8*s) (d j)
    rw [Int.neg_mul, Int.mul_comm ((b-8*s)/d j) (d j)]
    omega
  have hl0 : 0≤l := by
    by_cases hn : 0≤l
    · exact hn
    · exfalso
      have hle : l≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hle (show 0≤d j by omega)
      change l*d j ≤ -1*d j at hm
      have hd' : d j=24*j+22 := rfl
      omega
  have hR : r<8 := hr
  have hl1 : l<4 := by
    by_cases hn : l<4
    · exact hn
    · exfalso
      have hm := Int.mul_le_mul_of_nonneg_right (show 4≤l by omega) (show 0≤d j by omega)
      have hd' : d j=24*j+22 := rfl
      have hm' : m j=12*j+11 := rfl
      omega
  refine ⟨l,hl0,hl1,?_⟩
  have hl : l=0 ∨ l=1 ∨ l=2 ∨ l=3 := by omega
  rcases hl with h|h|h|h <;> rw [h] at he ⊢ <;> simp [d] at he ⊢ <;> omega

/-- The exact quotient test behind every affine interval in the checker. -/
theorem quotient_bounds (n d q : Int) (hd : 0<d)
    (h1 : q*d≤n) (h2 : n≤(q+1)*d-1) : n/d=q := by
  apply (Int.ediv_eq_iff_of_pos hd).2
  constructor
  · exact h1
  · rw [Int.add_mul,Int.one_mul] at h2
    omega

/-- A nonnegative affine function at a ray's first point, with nonnegative
    slope, stays nonnegative on the whole ray. -/
theorem affine_ray (a b j0 j : Int) (ha : 0≤a) (hj : j0≤j)
    (h0 : 0≤a*j0+b) : 0≤a*j+b := by
  have h := Int.mul_nonneg ha (show 0≤j-j0 by omega)
  rw [Int.mul_sub] at h
  omega

/-- On a finite integer interval, the two endpoint tests suffice. -/
theorem affine_interval (a b l h j : Int) (hj : l≤j ∧ j≤h)
    (hl : 0≤a*l+b) (hh : 0≤a*h+b) : 0≤a*j+b := by
  by_cases ha : 0≤a
  · exact affine_ray a b l j ha hj.1 hl
  · have hc : 0≤ -a := by omega
    have h := Int.mul_nonneg hc (show 0≤h-j by omega)
    rw [Int.neg_mul,Int.mul_sub] at h
    omega

end NearPureLeader39

#print axioms NearPureLeader39.positive_mass
#print axioms NearPureLeader39.single_negative_hit
#print axioms NearPureLeader39.two_wraps
#print axioms NearPureLeader39.slots6
#print axioms NearPureLeader39.slots4
#print axioms NearPureLeader39.quotient_bounds
#print axioms NearPureLeader39.affine_ray
#print axioms NearPureLeader39.affine_interval
