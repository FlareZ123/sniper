import Std
import Lean

namespace NoncomparableSingleton67

set_option maxHeartbeats 1000000

-- The exact endpoint and total-incidence identity in the manuscript is
-- v*delta=d*B+C.  This lemma proves its low-band proximity bound.
theorem low_proximity (e d u v delta B C : Int)
    (he : 5 ≤ e) (hd : 15*e ≤ d) (hu : 0 ≤ u) (hv : v = d-u)
    (hlow : 2*u ≤ d) (hdelta : delta = d-(e-1)*u)
    (hB0 : -2*e ≤ B) (hB1 : B ≤ 2*e)
    (hC0 : 0 ≤ C) (hC1 : 4*C ≤ e*e)
    (hf : v*delta = d*B+C) : -e < delta-B ∧ delta-B < e := by
  have hd0 : 0 < d := by omega
  have hv0 : 0 < v := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hB0 (Int.le_of_lt hd0)
  have h2 := Int.mul_le_mul_of_nonneg_left (show d ≤ 2*v by omega) (show 0 ≤ 2*e by omega)
  have hdelta0 : -4*e ≤ delta := by
    by_cases hn : -4*e ≤ delta
    · exact hn
    · have h3 := Int.mul_lt_mul_of_pos_left (show delta < -4*e by omega) hv0
      grind
  have h4 := Int.mul_le_mul_of_nonneg_right (show 4 ≤ e-1 by omega) hu
  have h5 : 60*u ≤ 19*d := by grind
  have h6 : 12*u+e < 4*d := by omega
  have h7 := Int.mul_lt_mul_of_pos_left (show 8*u+e < 4*v by omega) (show 0 < e by omega)
  have h7' : 8*(u*e)+e*e < 4*(v*e) := by
    simpa [Int.mul_add, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc] using h7
  have h7low := Int.mul_lt_mul_of_pos_right (show 2*u < v by omega) (show 0 < e by omega)
  have h8 := Int.mul_le_mul_of_nonneg_left hB1 hu
  have h9 := Int.mul_le_mul_of_nonneg_left hB0 hu
  have hrel : v*(delta-B) = u*B+C := by
    rw [Int.mul_sub, hf]
    have heq : d*B - v*B = u*B := by rw [← Int.sub_mul, show d-v = u by omega]
    omega
  constructor
  · by_cases hn : -e < delta-B
    · exact hn
    · have h10 := Int.mul_le_mul_of_nonneg_left (show delta-B ≤ -e by omega) (Int.le_of_lt hv0)
      rw [hrel] at h10
      grind
  · by_cases hn : delta-B < e
    · exact hn
    · have h10 := Int.mul_le_mul_of_nonneg_left (show e ≤ delta-B by omega) (Int.le_of_lt hv0)
      rw [hrel] at h10
      grind

-- Integer residue representatives: proximity leaves just two adjacent cases.
theorem adjacent_quotients (e z h j : Int)
    (he : 0 < e) (hz0 : 1 ≤ z) (hz1 : z ≤ e)
    (h0 : -e < e*(j-h)-z) (h1 : e*(j-h)-z < e) :
    j = h ∨ j = h+1 := by
  by_cases hn : j = h ∨ j = h+1
  · exact hn
  · have hcases : j-h ≤ -1 ∨ 2 ≤ j-h := by omega
    rcases hcases with hh | hh
    · have hh' := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt he)
      grind
    · have hh' := Int.mul_le_mul_of_nonneg_left hh (Int.le_of_lt he)
      grind

-- Elimination of the first of the two low-band cases, allowing exactly the
-- forbidden divisibility d=(e-1)*q when the scalar denominator is zero.
theorem low_case_equal (e d z j D : Int)
    (he : 5 ≤ e) (hd : 15*e ≤ d) (hz0 : 1 ≤ z) (hz1 : z ≤ e)
    (hj0 : -2 ≤ j) (hj1 : j ≤ 0) (hD : D = z+j)
    (h : d*D = D*D-(e-1)*D+(e-1)*j*(j+1)) : j = -1 ∧ z = 1 := by
  have hj : j = -2 ∨ j = -1 ∨ j = 0 := by omega
  rcases hj with hj | hj | hj
  all_goals subst j
  all_goals
    by_cases hzero : D = 0
    · rw [hzero] at h hD
      grind
    · by_cases hpos : 0 < D
      · have hmul := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ D by omega)
        have hmul2 := Int.mul_le_mul_of_nonneg_left (show D ≤ e by omega) (show 0 ≤ D by omega)
        have hmul3 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ D by omega) (show 0 ≤ e-1 by omega)
        grind
      · have hneg : D = -1 := by omega
        rw [hneg] at h hD
        grind

-- Second low-band case.
theorem low_case_next (e d z j D : Int)
    (he : 5 ≤ e) (hd : 15*e ≤ d) (hz0 : 1 ≤ z) (hz1 : z ≤ e)
    (hj0 : -1 ≤ j) (hj1 : j ≤ 1) (hD : D = z+j+1-e)
    (h : d*D = D*D+(e-1)*D+(e-1)*j*(j+1)) :
    (j = -1 ∨ j = 0) ∧ z = e-j-1 := by
  have hj : j = -1 ∨ j = 0 ∨ j = 1 := by omega
  rcases hj with hj | hj | hj
  all_goals subst j
  all_goals
    by_cases hz : D = 0
    · rw [hz] at h hD
      grind
    · by_cases hp : 0 < D
      · have hmul := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ D by omega)
        have hmul2 := Int.mul_le_mul_of_nonneg_left (show D ≤ 2 by omega) (show 0 ≤ D by omega)
        have hmul3 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ D by omega) (show 0 ≤ e-1 by omega)
        grind
      · have hneg : 0 < -D := by omega
        have hmul := Int.mul_lt_mul_of_pos_right (show e-1 < d by omega) hneg
        have hs := Int.mul_nonneg (show 0 ≤ -D by omega) (show 0 ≤ -D by omega)
        grind

-- A high-band value v>=4 is impossible by a concave quadratic comparison.
theorem high_small (e d v B C : Int)
    (he : 5 ≤ e) (hd : 15*e ≤ d) (hv0 : 0 ≤ v) (hv1 : 2*v < d)
    (hB : -2*e ≤ B) (hC : 0 ≤ C)
    (hf : v*((e-1)*v-(e-2)*d) = d*B+C) : v ≤ 3 := by
  by_cases hn : v ≤ 3
  · exact hn
  · have hv4 : 4 ≤ v := by omega
    have hd0 : 0 < d := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hB (Int.le_of_lt hd0)
    have h2 := Int.mul_le_mul_of_nonneg_left (show 2*v ≤ d by omega) (show 0 ≤ e-1 by omega)
    have h3 := Int.mul_le_mul_of_nonneg_right (show 2 ≤ e-3 by omega) (Int.le_of_lt hd0)
    have h4 : 0 ≤ (e-2)*d-(e-1)*(v+4) := by grind
    have h5 := Int.mul_nonneg (show 0 ≤ v-4 by omega) h4
    have h6 := Int.mul_le_mul_of_nonneg_right (show 2 ≤ 2*e-8 by omega) (Int.le_of_lt hd0)
    grind

-- The high-band residue tests, except the single v=1,z=1 parity case.
theorem high_residue (e d v z h : Int)
    (he : 5 ≤ e) (hd : 15*e ≤ d) (hz0 : 1 ≤ z) (hz1 : z ≤ e)
    (hv : v = 1 ∨ v = 2 ∨ v = 3)
    (hh : (v = 2 ∧ (h = -2 ∨ h = 0)) ∨ ((v = 1 ∨ v = 3) ∧ h = -1))
    (hf : d*((e-2)*v+2*z+h*e) = (e-1)*v*v-z*(e-z)) : v = 1 ∧ z = 1 := by
  have hzprod := Int.mul_nonneg (show 0 ≤ z by omega) (show 0 ≤ e-z by omega)
  rcases hh with ⟨hv, hh⟩ | ⟨hv, hh⟩
  · subst v
    rcases hh with hh | hh
    · subst h
      by_cases hsmall : z ≤ 2
      · have hcases : z = 1 ∨ z = 2 := by omega
        rcases hcases with hz | hz <;> subst z <;> grind
      · have hp : 2 ≤ (e-2)*2+2*z-2*e := by omega
        have hmul := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ d by omega)
        grind
    · subst h
      have hp : 1 ≤ (e-2)*2+2*z := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ d by omega)
      grind
  · subst h
    rcases hv with hv | hv
    · subst v
      by_cases hz : z = 1
      · simp [hz]
      · have hp : 1 ≤ (e-2)+2*z-e := by omega
        have hmul := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ d by omega)
        grind
    · subst v
      have hp : 1 ≤ (e-2)*3+2*z-e := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ d by omega)
      grind

-- All floors needed at the last high-band parity test, expressed using
-- a common integer L and the exact sum of the four half-integers.
theorem parity_sum (L : Nat) : L/2+(3*L)/2+(5*L)/2+(7*L)/2 = 8*L-2*(L%2) := by
  have h1 : (3*L)/2 = L+L/2 := by omega
  have h2 : (5*L)/2 = 2*L+L/2 := by omega
  have h3 : (7*L)/2 = 3*L+L/2 := by omega
  omega

theorem parity_obstruction (L W0 W2 : Nat) (hL : 1 ≤ L)
    (h0 : W0 = 4*L-1) (h2 : W2 = 4*L-2*(L%2)) : W0 ≠ W2 := by omega

-- Outside-target interval-gap certificate.  No hypothesis that an interval
-- has fewer than d points is needed; the lower j terms have at most one hit.
theorem outside_gap (e d r m c X w j : Int)
    (he : 0 ≤ e) (hc : 1 ≤ c) (hj : 1 ≤ j ∧ j ≤ m) (hw : e < w)
    (h1 : X < c*w) (h2 : m*(w-e) < X-r)
    (hk : e*m ≤ d+r) :
    (j ≥ c → 0 < j*w-X ∧ j*w-X < d ∧ d-(j*w-X) > d+r-e*j) ∧
    (j*w ≤ X → X-j*w+d > d+r-e*j) := by
  have hmul := Int.mul_le_mul_of_nonneg_right hj.2 (show 0 ≤ w-e by omega)
  have hmul2 := Int.mul_le_mul_of_nonneg_left hj.2 (show 0 ≤ e by omega)
  constructor
  · intro h
    have hmul3 := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ w by omega)
    grind
  · intro h
    grind

-- Scalar margin bounds for even and odd quotients. Delta=X-c*e.
theorem outside_even_margin (e c r delta t : Int)
    (he : 5 ≤ e) (hc : 7 ≤ c) (hr : r ≤ 2*c)
    (hdelta : 2*delta ≤ e-1) (ht : 2*c*t ≤ 2*delta+2*c) :
    2*c*t < c*e+delta-r := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show 7 ≤ c by omega) (show 0 ≤ e-4 by omega)
  grind

theorem outside_odd_margin (e c r delta t : Int)
    (he : 7 ≤ e) (hc : 7 ≤ c) (hr : r ≤ 2*c+e)
    (hdelta : 0 ≤ delta ∧ delta ≤ e-1)
    (ht : c*(t-1) ≤ delta) : (2*c+1)*t < c*e+delta-r := by
  have ht1 : 7*(t-1) ≤ delta := by
    by_cases hn : 0 ≤ t-1
    · have hmul := Int.mul_le_mul_of_nonneg_right hc hn
      omega
    · omega
  have ht2 : 7*((2*c+1)*t) ≤ 15*delta+14*c+7 := by grind
  have h3 := Int.mul_le_mul_of_nonneg_left hc (show 0 ≤ e-4 by omega)
  grind

theorem outside_five_margin (c r delta : Int)
    (hc : 7 ≤ c) (hr : r ≤ 2*c+5) (hdelta : 0 ≤ delta) :
    2*c+1 < 5*c+delta-r := by omega

#print axioms low_proximity
#print axioms adjacent_quotients
#print axioms low_case_equal
#print axioms low_case_next
#print axioms high_small
#print axioms high_residue
#print axioms parity_sum
#print axioms parity_obstruction
#print axioms outside_gap
#print axioms outside_even_margin
#print axioms outside_odd_margin
#print axioms outside_five_margin
end NoncomparableSingleton67
