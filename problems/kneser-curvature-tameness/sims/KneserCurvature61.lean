import Std

namespace KneserCurvature61

/-- The ceiling of an integer divided by positive t. -/
def ceilDiv (a t : Int) : Int := (a+t-1)/t

theorem ceilDiv_mono (a b t : Int) (hab : a ≤ b) (ht : 0 < t) :
    ceilDiv a t ≤ ceilDiv b t := by
  unfold ceilDiv
  exact Int.ediv_le_ediv (by omega) (by omega)

def evenArm (m t i j : Int) := 2 * ceilDiv (m-min i j) t
def oddArm (s t i j : Int) := 2 * ceilDiv (max 0 (s-t+i+j)) t+1

theorem evenArm_bound (m t i j b d : Int) (ht : 0<t) (hi : i≤b) (hj : j≤d) :
    evenArm m t b d ≤ evenArm m t i j := by
  have h : min i j ≤ min b d := by omega
  have h' := ceilDiv_mono (m-min b d) (m-min i j) t (by omega) ht
  unfold evenArm
  omega

theorem oddArm_bound (s t i j a c : Int) (ht : 0<t) (hi : a≤i) (hj : c≤j) :
    oddArm s t a c ≤ oddArm s t i j := by
  have h : max 0 (s-t+a+c) ≤ max 0 (s-t+i+j) := by omega
  have h' := ceilDiv_mono _ _ t h ht
  unfold oddArm
  omega

/-- Filling any two threshold hulls is safe whenever their extreme pairs
    satisfy the two scalar inequalities. This is the central interval lemma. -/
theorem fill_safe (s m t i j a b c d D r l : Int)
    (ht : 0<t) (hi : a≤i ∧ i≤b) (hj : c≤j ∧ j≤d)
    (he : 2*D+r+l-4 ≤ 2*evenArm m t b d)
    (ho : 2*D+r+l-4 ≤ 2*oddArm s t a c) :
    2*D+r+l-4 ≤ 2*min (evenArm m t i j) (oddArm s t i j) := by
  have h1 := evenArm_bound m t i j b d ht hi.2 hj.2
  have h2 := oddArm_bound s t i j a c ht hi.1 hj.1
  omega

/-- The minimum over all integer intersections in an interval equals
    the lesser endpoint arm value; no convexity assumption on d is needed. -/
def dc (k t c : Int) := min (2*ceilDiv (k-c) t) (2*ceilDiv c t+1)

theorem interval_dist_lower (k t lo hi c : Int) (ht : 0<t)
    (hc : lo≤c ∧ c≤hi) :
    min (2*ceilDiv (k-hi) t) (2*ceilDiv lo t+1) ≤ dc k t c := by
  have he := ceilDiv_mono (k-hi) (k-c) t (by omega) ht
  have ho := ceilDiv_mono lo c t hc.1 ht
  unfold dc
  omega

theorem interval_dist_attained (k t lo hi : Int) (ht : 0<t) (h : lo≤hi) :
    ∃ c : Int, lo≤c ∧ c≤hi ∧ dc k t c =
      min (2*ceilDiv (k-hi) t) (2*ceilDiv lo t+1) := by
  by_cases h' : 2*ceilDiv (k-hi) t ≤ 2*ceilDiv lo t+1
  · refine ⟨hi, h, by omega, ?_⟩
    have ho := ceilDiv_mono lo hi t h ht
    unfold dc
    omega
  · refine ⟨lo, by omega, h, ?_⟩
    have he := ceilDiv_mono (k-hi) (k-lo) t (by omega) ht
    unfold dc
    omega

/-- Two reflected cuts: a cost improvement for a lower index is nonnegative
    in the eligible block and nonpositive in the ineligible block. -/
theorem paired_dual_raise (wi wj : Int) (h : wi≤wj) (_hb : 0≤wi) :
    3*wi+wj ≤ 2*wi+2*wj := by omega

theorem adjacent_second_cut (a b c d : Int) :
    min (4*a+2*b+c) (3*a+2*b+c+d) = 3*a+2*b+c+min a d := by omega

/-- In the diameter-two boundary nonedge problem, the reflection threshold
    covers every allowed edge by a lower index or the midpoint. -/
theorem triangular_cover (H i j : Int) (h : i+j≤H) :
    2*i<H ∨ 2*j<H ∨ 2*i=H := by omega

#print axioms ceilDiv_mono
#print axioms fill_safe
#print axioms interval_dist_lower
#print axioms interval_dist_attained
#print axioms paired_dual_raise
#print axioms adjacent_second_cut
#print axioms triangular_cover
end KneserCurvature61
