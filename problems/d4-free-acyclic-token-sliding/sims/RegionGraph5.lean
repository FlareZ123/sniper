import Std

/-! Independent graph/window bridge for D4-free cyclic transitive blowups.
This file treats the ordered block data as axiomatized *inputs* (not Lean axioms).
All block, arc and triangle assertions below are derived from those inputs. -/
namespace RegionGraph5

structure Blocks where
  n : Int
  r : Int
  hn : 0 < n
  hr : 0 < r
  p : Int → Int
  b : Int → Int
  strictP : ∀ i j, i < j → p i < p j
  left : ∀ x, p (b x) ≤ x
  right : ∀ x, x < p (b x + 1)
  periodP : ∀ i, p (i + (2*r+1)) = p i + n

namespace Blocks
variable (C : Blocks)

def q : Int := 2*C.r+1
def R (x : Int) : Int := C.p (C.b x + C.r + 1)-1
def Arc (x y : Int) : Prop := 0 < (y-x)%C.n ∧ (y-x)%C.n ≤ C.R x - x

theorem p_mono {i j : Int} (h : i ≤ j) : C.p i ≤ C.p j := by
  rcases Int.lt_or_eq_of_le h with h | rfl
  · exact Int.le_of_lt (C.strictP i j h)
  · exact Int.le_refl _

theorem block_unique {x i : Int} (h1 : C.p i ≤ x) (h2 : x < C.p (i+1)) : C.b x = i := by
  have h3 := C.left x
  have h4 := C.right x
  apply Classical.byContradiction
  intro hn
  rcases Int.lt_or_gt_of_ne hn with h | h
  · have := C.p_mono (show C.b x+1 ≤ i by omega)
    omega
  · have := C.p_mono (show i+1 ≤ C.b x by omega)
    omega

theorem block_mono {x y : Int} (h : x ≤ y) : C.b x ≤ C.b y := by
  apply Classical.byContradiction
  intro hn
  have hp := C.p_mono (show C.b y+1 ≤ C.b x by omega)
  have := C.left x
  have := C.right y
  omega

theorem block_period (x : Int) : C.b (x+C.n) = C.b x + C.q := by
  apply C.block_unique
  · unfold q
    rw [C.periodP]
    have := C.left x
    omega
  · unfold q
    rw [show C.b x + (2*C.r+1) + 1 = C.b x+1+(2*C.r+1) by omega, C.periodP]
    have := C.right x
    omega

theorem R_mono {x y : Int} (h : x ≤ y) : C.R x ≤ C.R y := by
  have hb := C.block_mono h
  unfold R
  have := C.p_mono (show C.b x+C.r+1 ≤ C.b y+C.r+1 by omega)
  omega

theorem R_ge (x : Int) : x ≤ C.R x := by
  unfold R
  have hp := C.p_mono (show C.b x+1 ≤ C.b x+C.r+1 by have := C.hr; omega)
  have := C.right x
  omega

theorem R_lt_period (x : Int) : C.R x < x+C.n := by
  unfold R
  have hp := C.p_mono (show C.b x+C.r+1 ≤ C.b x+(2*C.r+1) by have := C.hr; omega)
  rw [C.periodP] at hp
  have := C.left x
  omega

theorem R_period (x : Int) : C.R (x+C.n) = C.R x+C.n := by
  unfold R
  rw [C.block_period]
  unfold q
  rw [show C.b x+(2*C.r+1)+C.r+1 = (C.b x+C.r+1)+(2*C.r+1) by omega, C.periodP]
  omega

theorem R_sub_period (x : Int) : C.R (x-C.n) = C.R x-C.n := by
  have h := C.R_period (x-C.n)
  rw [show x-C.n+C.n = x by omega] at h
  omega

theorem R_iff_block {x y : Int} : y ≤ C.R x ↔ C.b y ≤ C.b x+C.r := by
  have hl := C.left y
  have hr := C.right y
  unfold R
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    have := C.p_mono (show C.b x+C.r+1 ≤ C.b y by omega)
    omega
  · intro h
    have := C.p_mono (show C.b y+1 ≤ C.b x+C.r+1 by omega)
    omega

theorem arc_forward {x y : Int} (h1 : x < y) (h2 : y < x+C.n) : C.Arc x y ↔ y ≤ C.R x := by
  unfold Arc
  rw [Int.emod_eq_of_lt (show 0 ≤ y-x by omega) (show y-x<C.n by omega)]
  omega

theorem arc_shift_target (x y : Int) : C.Arc x (y+C.n) ↔ C.Arc x y := by
  unfold Arc
  rw [show y+C.n-x=(y-x)+C.n by omega,Int.add_emod_right]

theorem arc_shift_source (x y : Int) : C.Arc (x+C.n) y ↔ C.Arc x y := by
  unfold Arc
  rw [C.R_period,show y-(x+C.n)=(y-x)-C.n by omega,Int.sub_emod_right]
  omega

theorem arc_backward {x y : Int} (h1 : x < y) (h2 : y < x+C.n) : C.Arc y x ↔ C.R x < y := by
  rw [← C.arc_shift_target y x, C.arc_forward h2 (by omega)]
  rw [C.R_iff_block,C.block_period]
  have he := C.R_iff_block (x := x) (y := y)
  unfold q
  omega

/-! Every strictly ordered subset of a forward window is transitive, with
increasing arcs. The reverse arc is ruled out, not merely ignored. -/
theorem interval_pair {a x y : Int} (hx : a ≤ x) (hxy : x < y) (hy : y ≤ C.R a) :
    C.Arc x y ∧ ¬ C.Arc y x := by
  have hp := C.R_lt_period a
  have hm := C.R_mono hx
  have hperiod : y < x+C.n := by omega
  exact ⟨(C.arc_forward hxy hperiod).2 (by omega), fun h => by
    have := (C.arc_backward hxy hperiod).1 h
    omega⟩

/-! Conversely if a is a source and the other lifted vertices are within one
period to its right, they all lie in its forward window. -/
theorem source_lift {a z : Int} (h1 : a < z) (h2 : z < a+C.n) (h : C.Arc a z) : z ≤ C.R a :=
  (C.arc_forward h1 h2).1 h

/-! External slide: the old source is necessarily retained, and any retained
vertex z other than it must not point into the new token's lift. Otherwise
(a,z,v) is a directed triangle. -/
theorem external_donor_not_source {a d v : Int} (hD : v ≤ C.R d) (hV : C.R a < v) : d ≠ a := by
  intro h; subst d; omega

theorem external_triangle {a z v : Int} (haz : a < z) (hz : z ≤ C.R a)
    (hv : C.R a < v) (hp : v < a+C.n) (hZv : v ≤ C.R z) :
    C.Arc a z ∧ C.Arc z v ∧ C.Arc v a := by
  have h1 : z < a+C.n := by omega
  have h2 : z < v := by omega
  have h3 : v < z+C.n := by omega
  have h4 : a < v := by omega
  exact ⟨(C.arc_forward haz h1).2 hz, (C.arc_forward h2 h3).2 hZv,
    (C.arc_backward h4 hp).2 hv⟩

theorem external_last_and_sole {a d z v : Int}
    (ha : a ≤ z) (hz : z ≤ C.R a) (hd : a ≤ d) (hD : v ≤ C.R d)
    (hv : C.R a < v) (hp : v < a+C.n)
    (ht : ¬ (C.Arc a z ∧ C.Arc z v ∧ C.Arc v a)) :
    z < d ∧ C.b z < C.b d := by
  have hnot : d ≠ a := C.external_donor_not_source hD hv
  have had : a < d := by omega
  have hblock : C.b a < C.b d := by
    have hm := C.block_mono hd
    apply Classical.byContradiction
    intro hn
    have heq : C.b a = C.b d := by omega
    have heqR : C.R a = C.R d := by simp [R,heq]
    omega
  have hb : C.b z < C.b d := by
    apply Classical.byContradiction
    intro hn
    have hB : C.b d ≤ C.b z := by omega
    have haZ : a < z := by
      apply Classical.byContradiction
      intro h
      have heq : a = z := by omega
      rw [← heq] at hB
      omega
    have hR : C.R d ≤ C.R z := by
      unfold R
      have := C.p_mono (show C.b d+C.r+1 ≤ C.b z+C.r+1 by omega)
      omega
    exact ht (C.external_triangle haZ hz hv hp (by omega))
  constructor
  · apply Classical.byContradiction
    intro hn
    have := C.block_mono (show d ≤ z by omega)
    omega
  · exact hb

/-! If there is no triangle, all retained vertices fit the new source's
window after subtracting one period. This also covers the old source. -/
theorem external_new_window {a z v : Int}
    (ha : a ≤ z) (hz : z ≤ C.R a) (hv : C.R a < v) (hp : v < a+C.n)
    (ht : ¬ (C.Arc a z ∧ C.Arc z v ∧ C.Arc v a)) :
    v-C.n < z ∧ z ≤ C.R (v-C.n) := by
  have hR : C.R z < v := by
    apply Classical.byContradiction
    intro hn
    by_cases he : z = a
    · subst z; omega
    · exact ht (C.external_triangle (by omega) hz hv hp (by omega))
  have h1 : z < v := by omega
  have h2 : v < z+C.n := by omega
  have hArc := (C.arc_backward h1 h2).2 hR
  rw [← C.arc_shift_target v z] at hArc
  have hzR := (C.arc_forward h2 (by omega)).1 hArc
  rw [C.R_sub_period]
  omega

/-! Exact recipient interval. d is the donor block index, e the block of
last retained token. The condition `b a >= d-r` follows from old validity.
The resulting tuple's entire span lies in the new source's window, and
its wrap slide is a genuine directed arc in the quotient. -/
theorem wrap_interval {a z donor y : Int}
    (haz : a ≤ z) (hzd : z < donor) (hd : donor ≤ C.R a)
    (hylo : C.p (C.b z-C.r) ≤ y)
    (hyhi : y < C.p (C.b donor-C.r)) :
    y < a ∧ C.b y < C.b a ∧ z ≤ C.R y ∧ C.Arc donor y := by
  have hda := C.R_iff_block.1 hd
  have haL := C.left a
  have hp := C.p_mono (show C.b donor-C.r ≤ C.b a by omega)
  have hya : y < a := by omega
  have hyB : C.b y < C.b donor-C.r := by
    apply Classical.byContradiction
    intro h
    have := C.p_mono (show C.b donor-C.r ≤ C.b y by omega)
    have := C.left y
    omega
  have hzB : C.b z-C.r ≤ C.b y := by
    apply Classical.byContradiction
    intro h
    have := C.p_mono (show C.b y+1 ≤ C.b z-C.r by omega)
    have := C.right y
    omega
  have hza := C.block_mono haz
  have h_y_R : z ≤ C.R y := C.R_iff_block.2 (by omega)
  have hR := C.R_lt_period y
  have hbyper := C.block_period y
  have hDonorNext : C.b donor < C.b (y+C.n) := by
    unfold q at hbyper
    omega
  have hnext : donor < y+C.n := by
    apply Classical.byContradiction
    intro h
    have := C.block_mono (show y+C.n ≤ donor by omega)
    omega
  have hnext2 : y+C.n < donor+C.n := by omega
  have hR2 : y+C.n ≤ C.R donor := C.R_iff_block.2 (by unfold q at hbyper; omega)
  exact ⟨hya,by omega,h_y_R,(C.arc_shift_target donor y).1 ((C.arc_forward hnext hnext2).2 hR2)⟩

theorem wrap_interval_necessary {z donor y : Int}
    (hyz : z ≤ C.R y) (hY : y+C.n ≤ C.R donor) :
    C.p (C.b z-C.r) ≤ y ∧ y < C.p (C.b donor-C.r) := by
  have h1 := C.R_iff_block.1 hyz
  have h2 := C.R_iff_block.1 hY
  rw [C.block_period] at h2
  unfold q at h2
  have h3 := C.p_mono (show C.b z-C.r ≤ C.b y by omega)
  have h4 := C.p_mono (show C.b y+1 ≤ C.b donor-C.r by omega)
  have := C.left y
  have := C.right y
  exact ⟨by omega,by omega⟩

/-! The donor's entire forward window lies strictly within the old source's
next period; this proves the external-lift hypothesis, not just assumes it. -/
theorem donor_window {a donor : Int} (hd : donor ≤ C.R a) : C.R donor < a+C.n := by
  have hB := C.R_iff_block.1 hd
  unfold R
  have hp := C.p_mono (show C.b donor+C.r+1 ≤ C.b a+(2*C.r+1) by omega)
  rw [C.periodP] at hp
  have := C.left a
  omega

/-! A barrier is crossable precisely when the next position is in a new
block. Crossing may not be inferred just from the presence of a barrier. -/
theorem barrier_step {s k : Int} (h : C.R s = s+k-1) :
    s+k ≤ C.R (s+1) ↔ s+1 = C.p (C.b s+1) := by
  have hr := C.right s
  constructor
  · intro hn
    by_cases hlt : s+1 < C.p (C.b s+1)
    · have hleft := C.left s
      have hb := C.block_unique (x:=s+1) (i:=C.b s) (by omega) hlt
      have hR : C.R (s+1) = C.R s := by simp [R,hb]
      omega
    · omega
  · intro he
    have hb : C.b (s+1) = C.b s+1 := by
      apply C.block_unique
      · omega
      · rw [he]
        exact C.strictP _ _ (by omega)
    have hp := C.strictP (C.b s+C.r+1) (C.b s+C.r+2) (by omega)
    unfold R at *
    rw [hb]
    rw [show C.b s+1+C.r+1=C.b s+C.r+2 by omega]
    omega

/-! If the retained prefix fills the barrier interval, the donor and
recipient blocks are exactly as claimed in Section 6. -/
theorem crossing_blocks {s k donor y : Int}
     (hBarrier : C.R s = s+k-1)
    (hend : s+k-1 < donor) (hvalid : donor ≤ C.R (s+1))
    (hy : y ≤ s) (hnew : s+k-1 ≤ C.R y) :
    C.b (s+1)=C.b s+1 ∧ C.b donor=C.b s+C.r+1 ∧ C.b y=C.b s := by
  have hs := (C.barrier_step hBarrier).1 (by omega)
  have hb : C.b (s+1)=C.b s+1 := by
    apply C.block_unique
    · omega
    · rw [hs]; exact C.strictP _ _ (by omega)
  have hD1 := C.R_iff_block.1 hvalid
  rw [hb] at hD1
  have hD2 : C.b s+C.r < C.b donor := by
    have hh := C.R_iff_block (x:=s) (y:=donor)
    omega
  have hY1 := C.block_mono hy
  have hBend : C.b (s+k-1)=C.b s+C.r := by
    apply C.block_unique
    · have hp := C.strictP (C.b s+C.r) (C.b s+C.r+1) (by omega)
      unfold R at hBarrier
      omega
    · unfold R at hBarrier
      omega
  have hY2 := C.R_iff_block.1 hnew
  rw [hBend] at hY2
  exact ⟨hb,by omega,by omega⟩

/-! Conversely every vertex of the barrier block is a valid recipient
from every vertex of the next donor block, when the retained prefix is
exactly the forced interval. -/
theorem crossing_converse {s k donor y : Int}
    (hk : 2 ≤ k) (hBarrier : C.R s = s+k-1)
    (hs : s+1=C.p (C.b s+1))
    (hD : C.b donor=C.b s+C.r+1) (hY : C.b y=C.b s) :
    y ≤ s ∧ s+k-1 < donor ∧ donor ≤ C.R (s+1) ∧
      s+k-1 ≤ C.R y ∧ C.Arc donor y := by
  have hb : C.b (s+1)=C.b s+1 := by
    apply C.block_unique
    · omega
    · rw [hs]; exact C.strictP _ _ (by omega)
  have h1 := C.left donor
  rw [hD] at h1
  have h2 := C.right y
  rw [hY] at h2
  have h3 : s+k-1<donor := by unfold R at hBarrier; omega
  have h4 : donor ≤ C.R (s+1) := C.R_iff_block.2 (by omega)
  have h5 : C.R y=C.R s := by simp [R,hY]
  have hEnd : C.b (s+k-1)=C.b s+C.r := by
    apply C.block_unique
    · have hp := C.strictP (C.b s+C.r) (C.b s+C.r+1) (by omega)
      unfold R at hBarrier; omega
    · unfold R at hBarrier; omega
  have hlo : C.p (C.b (s+k-1)-C.r) ≤ y := by
    rw [hEnd,show C.b s+C.r-C.r=C.b s by omega,←hY]; exact C.left y
  have hhi : y < C.p (C.b donor-C.r) := by
    rw [hD,show C.b s+C.r+1-C.r=C.b s+1 by omega]; omega
  have hwrap := C.wrap_interval (a:=s+1) (z:=s+k-1) (donor:=donor) (y:=y) (by omega) h3 h4 hlo hhi
  exact ⟨by omega,h3,h4,by omega,hwrap.2.2.2⟩

end Blocks

#print axioms Blocks.donor_window
#print axioms Blocks.barrier_step
#print axioms Blocks.crossing_blocks
#print axioms Blocks.crossing_converse
#print axioms Blocks.arc_backward
#print axioms Blocks.interval_pair
#print axioms Blocks.external_last_and_sole
#print axioms Blocks.external_new_window
#print axioms Blocks.wrap_interval
#print axioms Blocks.wrap_interval_necessary
end RegionGraph5
