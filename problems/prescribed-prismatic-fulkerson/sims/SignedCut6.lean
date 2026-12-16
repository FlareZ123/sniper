import Std

namespace SignedCut6

def iabs (x : Int) : Int := max x (-x)
def clip (d s : Int) : Int := min d (max 0 s)
def excess (d s : Int) : Int := iabs (s - clip d s)

theorem clip_left (d s : Int) (hd : 0 ≤ d) :
    excess d s + clip d s = iabs s := by
  unfold excess clip iabs
  omega

theorem clip_right (d s : Int) (hd : 0 ≤ d) :
    excess d s - clip d s = iabs (s - d) - d := by
  unfold excess clip iabs
  omega

theorem twice_min (p n h : Int) :
    p+n-h-iabs (p-n-h) = 2 * min n (p-h) := by
  unfold iabs
  omega

theorem one_end_bound (D d t r P N : Int)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (ht : 0 ≤ t)
    (hr : 0 ≤ r) (hr' : r ≤ 2*t+1)
    (hN : N ≤ r*D) (hP : P ≤ (2*t+1-r)*(d+D)) :
    min N (P-t*d) ≤ (2*t)*D := by
  by_cases h : r ≤ 2*t
  · have hh := Int.mul_le_mul_of_nonneg_right h hD
    omega
  · have he : r = 2*t+1 := by omega
    have hp : P ≤ 0 := by simpa [he] using hP
    have hh := Int.mul_nonneg ht hd
    have hz : 0 ≤ (2*t)*D := Int.mul_nonneg (by omega) hD
    omega

theorem two_end_bound (D d t r P N : Int)
    (hD : 0 ≤ D) (hd : 0 ≤ d) (ht : 2 ≤ t)
    (hr : 0 ≤ r) (hr' : r ≤ 2*t)
    (hN : N ≤ r*D) (hP : P ≤ (2*t-r)*(d+D)) :
    min N (P-(t-1)*d) ≤ (2*t-2)*D := by
  by_cases h : r ≤ 2*t-2
  · have hh := Int.mul_le_mul_of_nonneg_right h hD
    omega
  · have he : 2*t-r ≤ 1 := by omega
    have hh := Int.mul_le_mul_of_nonneg_right he (by omega : 0 ≤ d+D)
    have hp : P ≤ d+D := by omega
    have hh' := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ t-1) hd
    have hz := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ 2*t-2) hD
    omega

theorem high_one (D k q : Int) (hD : 0 ≤ D) (hk : 3*D ≤ 2*k)
    (hq : 3 ≤ q) : k ≤ q*(k-D) := by
  have hnon : 0 ≤ k-D := by omega
  have h := Int.mul_le_mul_of_nonneg_right hq hnon
  omega

theorem high_two (D k q : Int) (hD : 0 ≤ D) (hk : 3*D ≤ 2*k)
    (hq : 6 ≤ q) : 2*k ≤ q*(k-D) := by
  have hnon : 0 ≤ k-D := by omega
  have h := Int.mul_le_mul_of_nonneg_right hq hnon
  omega

theorem extreme_even (D score : Int) (he : ∃ z : Int, score = 2*z)
    (hbad : 2*(2*D-1) < score) (hub : score ≤ 4*D) : score = 4*D := by
  obtain ⟨z,hz⟩ := he
  omega

#print axioms clip_left
#print axioms clip_right
#print axioms twice_min
#print axioms one_end_bound
#print axioms two_end_bound
#print axioms high_one
#print axioms high_two
#print axioms extreme_even

end SignedCut6
