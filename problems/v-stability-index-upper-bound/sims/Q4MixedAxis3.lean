import Std
namespace Q4MixedAxis3

-- The top-corner count geometry is independent of phase.
theorem inward_count (X Y S T sL tW s : Int)
    (hx : X=S-sL+1) (hy : Y=T-tW+1)
    (ht : 3≤tW) (hs : X≤s ∧ s<S) :
    0≤s-X ∧ s-X<sL ∧ Y<T := by omega

theorem outward_repair_count (X D E S tW s : Int)
    (hx : X+D=S+2) (he : E=tW+1) (hs : 0≤s ∧ s≤X-3)
    (hd : 0≤D) : 0≤s+D ∧ s+D<S ∧ E-1=tW := by omega

theorem axis_end_count (X s : Int)
    (h : X-2≤s ∧ s<X) : s=X-2 ∨ s=X-1 := by omega

theorem one_block_phase (g I : Int) : (g-I)+I=g := by omega

theorem one_block_hit_shift (g I : Int) : (2*I-g)-I=I-g := by omega

theorem equal_phase_hit_shift (a b g : Int) (h : a+b=g) :
    (1-a)-b=1-g := by omega

theorem opposite_phase_hit_shift (a : Int) : (a-1)-(-1)=a := by omega

-- The strict age-one orbit minimum cannot have a hit at a nonzero shift row.
def sumR : List (Int×Int) → Int
  | [] => 0
  | p::ps => p.1 + sumR ps

def sumW : List (Int×Int) → Int
  | [] => 0
  | p::ps => p.2 + sumW ps

def shifted (d : Int) : List (Int×Int) → Int
  | [] => 0
  | p::ps => (p.1+p.2)%d + shifted d ps

def wraps (d : Int) : List (Int×Int) → Int
  | [] => 0
  | p::ps => (if d≤p.1+p.2 then 1 else 0)+wraps d ps

theorem wrap_one (d x : Int) (h : d≤x ∧ x<2*d) : x%d=x-d := by
  rw [← Int.sub_emod_right, Int.emod_eq_of_lt (by omega : 0≤x-d) (by omega : x-d<d)]

theorem wraps_nonneg (d : Int) (xs : List (Int×Int)) : 0≤wraps d xs := by
  induction xs with
  | nil => simp [wraps]
  | cons p ps ih =>
    simp only [wraps]
    split <;> omega

theorem shifted_mass (d : Int) (xs : List (Int×Int))
    (h : ∀ p ∈ xs, 0≤p.1 ∧ p.1<d ∧ 0≤p.2 ∧ p.2<d) :
    shifted d xs = sumR xs+sumW xs-d*wraps d xs := by
  induction xs with
  | nil => simp [shifted,sumR,sumW,wraps]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, 0≤q.1 ∧ q.1<d ∧ 0≤q.2 ∧ q.2<d := by
      intro q hq
      exact h q (by simp [hq])
    have hi := ih ht
    simp only [shifted,sumR,sumW,wraps]
    rw [hi]
    by_cases hw : d≤p.1+p.2
    · rw [wrap_one d (p.1+p.2) (by omega), if_pos hw, Int.mul_add, Int.mul_one]
      omega
    · rw [Int.emod_eq_of_lt (by omega : 0≤p.1+p.2) (by omega : p.1+p.2<d), if_neg hw, Int.mul_add, Int.mul_zero]
      omega

theorem hit_forces_wrap (d : Int) (xs : List (Int×Int))
    (h : ∃ p ∈ xs, p.1=d-1 ∧ 0<p.2) : 1≤wraps d xs := by
  induction xs with
  | nil => simp at h
  | cons p ps ih =>
    obtain ⟨q,hq,hr,hw⟩ := h
    simp only [List.mem_cons] at hq
    simp only [wraps]
    rcases hq with he | ht
    · subst q
      rw [if_pos (by omega : d≤p.1+p.2)]
      have hn := wraps_nonneg d ps
      omega
    · have htail := ih ⟨q,ht,hr,hw⟩
      split <;> omega

theorem age_one_hit (d : Int) (xs : List (Int×Int))
    (hd : 0<d) (hw : sumW xs=d)
    (h : ∀ p ∈ xs, 0≤p.1 ∧ p.1<d ∧ 0≤p.2 ∧ p.2<d)
    (hh : ∃ p ∈ xs, p.1=d-1 ∧ 0<p.2) :
    shifted d xs≤sumR xs := by
  rw [shifted_mass d xs h, hw]
  have hn := hit_forces_wrap d xs hh
  have hm := Int.mul_le_mul_of_nonneg_left hn (by omega : 0≤d)
  rw [Int.mul_one] at hm
  omega

theorem q4_private_unit (d m b : Int)
    (hd : d=4*m) (hm : 1≤m) (hb : 1≤b) (h : 3*(b*m)≤d) : b=1 := by
  by_cases hb2 : 2≤b
  · have h2 := Int.mul_le_mul_of_nonneg_right hb2 (by omega : 0≤m)
    omega
  · omega

theorem q4_private_mass (d m j ell shared : Int)
    (hd : d=4*m) (hm : 1≤m) (hj : 1≤j)
    (he : ell=m) (hs : 0<shared) (h : j*m+ell+shared≤d) : j≤2 := by
  by_cases hj3 : 3≤j
  · have h3 := Int.mul_le_mul_of_nonneg_right hj3 (by omega : 0≤m)
    omega
  · omega

theorem mod_four_partition (t : Int) : t%4=0 ∨ t%4=1 ∨ t%4=2 ∨ t%4=3 := by omega

theorem positive_successor_hit (t : Int) (h : t%4=1) : 0≤t-1 → (t-1)%4=0 := by omega

theorem j_predecessor_hit (t : Int) (h : t%4=3) : (t-1)%4=2 := by omega

theorem two_label_count (n a b : Nat) (hab : a≠b)
    (ha : a<n) (hb : b<n) : 2≤n := by omega

#print axioms inward_count
#print axioms outward_repair_count
#print axioms axis_end_count
#print axioms one_block_phase
#print axioms one_block_hit_shift
#print axioms equal_phase_hit_shift
#print axioms opposite_phase_hit_shift
#print axioms shifted_mass
#print axioms hit_forces_wrap
#print axioms age_one_hit
#print axioms q4_private_unit
#print axioms q4_private_mass
#print axioms mod_four_partition
#print axioms positive_successor_hit
#print axioms j_predecessor_hit
#print axioms two_label_count
end Q4MixedAxis3
