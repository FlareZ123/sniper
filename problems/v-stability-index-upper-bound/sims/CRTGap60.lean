import Std
namespace CRTGap60

-- The integer coordinate maxima in a signed-root certificate occur at the
-- largest lift, even when its Kronecker-delta correction is 1.
theorem diagonal_max (a w r s d e x y : Int)
    (ha : 0 < a) (hw : 1 ≤ w) (hrs : r < s)
    (hd : 0 ≤ d ∧ d ≤ 1) (he : 0 ≤ e ∧ e ≤ 1)
    (hx : a*x = w*r-d) (hy : a*y = w*s-e) : x ≤ y := by
  have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ s-r by omega) (show 0 ≤ w by omega)
  simp [Int.mul_sub] at h
  apply Int.le_of_mul_le_mul_left _ ha
  omega

-- Omitted-coordinate score is a positive-slope rational affine function
-- with correction in [0,1). Its integer values are monotone at distinct lifts.
theorem affine_integer_max (N C r s d e x y : Int)
    (hN : 0 < N) (hC : 0 < C) (hrs : r < s)
    (hd : 0 ≤ d ∧ d < N) (he : 0 ≤ e ∧ e < N)
    (hx : N*x = C*r+d) (hy : N*y = C*s+e) : x ≤ y := by
  by_cases hn : x ≤ y
  · exact hn
  · have h1 := Int.mul_le_mul_of_nonneg_left (show y+1 ≤ x by omega) (show 0 ≤ N by omega)
    have h2 := Int.mul_lt_mul_of_pos_left hrs hC
    rw [Int.mul_add, Int.mul_one] at h1
    omega

-- Negative-slope version, used at the minimum lift when S>1.
theorem affine_integer_min (N C r s d e x y : Int)
    (hN : 0 < N) (hC : C < 0) (hrs : r < s)
    (hd : 0 ≤ d ∧ d < N) (he : 0 ≤ e ∧ e < N)
    (hx : N*x = C*r+d) (hy : N*y = C*s+e) : y ≤ x := by
  apply affine_integer_max N (-C) (-s) (-r) e d y x <;> try omega
  · rw [Int.neg_mul_neg]; exact hy
  · rw [Int.neg_mul_neg]; exact hx

-- At S>1 a strictly shorter integer span beats any endpoint correction.
-- Here Snum/N=S, and endpoint reciprocal corrections are scaled by N.
theorem shorter_gap_wins (N S L M c d : Int)
    (hN : 0 < N) (hS : N < S) (hL : L < M)
    (hc : -N ≤ 2*c ∧ 2*c ≤ N) (hd : -N ≤ 2*d ∧ 2*d ≤ N) :
    S*L+c < S*M+d := by
  have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ M-L by omega) (show 0 ≤ S by omega)
  simp [Int.mul_sub] at h
  omega

-- The shortest positive representative in the open half-circle is unique.
theorem positive_lift_or_long_negative (N t r h : Int)
    (hN : 0 < N) (ht : 0 < t ∧ 2*t < N) (hr : r = t+N*h) :
    r = t ∨ t < r ∨ r < -t := by
  by_cases hp : h=0
  · simp [hp] at hr; omega
  · by_cases hpos : 0 < h
    · have hmul := Int.mul_pos hN hpos
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left (show h ≤ -1 by omega) (show 0 ≤ N by omega)
      simp at hmul
      omega

-- If the largest diagonal generator is omitted from a prime, the base
-- count at g_0 vanishes. For S>1 a negative root lift then cannot be used.
theorem negative_root_needs_zero_generator (N C r e z : Int)
    (hN : 0 < N) (hC : 0 < C) (hr : r < 0) (he : 0 ≤ e)
    (hz : N*z = C*r-e) : z < 0 := by
  have h := Int.mul_neg_of_pos_of_neg hC hr
  by_cases hn : z < 0
  · exact hn
  · have hnon := Int.mul_nonneg (show 0 ≤ N by omega) (show 0 ≤ z by omega)
    omega

-- Positive lifts divisible by an omitted modulus are at least 2, and the
-- selected diagonal count must decrease, excluding a zero base count.
theorem positive_root_needs_diagonal_generator (a w r z : Int)
    (ha : 0 < a) (hw : 1 ≤ w) (hr : 2 ≤ r) (hz : a*z = 1-w*r) : z < 0 := by
  have h := Int.mul_le_mul_of_nonneg_right hw (show 0 ≤ r by omega)
  simp at h
  by_cases hn : z < 0
  · exact hn
  · have hnon := Int.mul_nonneg (show 0 ≤ a by omega) (show 0 ≤ z by omega)
    omega

-- Kernel normal form: a subtraction is possible iff all positive kernel
-- coordinates are available. The negative coordinates impose no restriction.
theorem subtract_kernel (b ell : Int) (hb : 0 ≤ b) :
    0 ≤ b-ell ↔ max 0 ell ≤ b := by omega

-- Once both extremes have been moved inward, the range is shorter.
theorem inward_range (L R x : Int) (h : L ≤ x ∧ x < R) : x-L < R-L := by omega

-- Exact onset follows from a universal lower line and its first persistent
-- attainment; this makes no assumptions about prior larger values.
theorem exact_onset (v line : Nat → Int) (K : Nat) (_hK : 0 < K)
    (hbefore : ∀ k, 0 < k → k < K → v k ≠ line k)
    (hafter : ∀ k, K ≤ k → v k = line k) :
    (∀ k, K ≤ k → v k = line k) ∧
    (∀ j, 0 < j → (∀ k, j ≤ k → v k = line k) → K ≤ j) := by
  refine ⟨hafter, ?_⟩
  intro j hj hall
  by_cases hn : K ≤ j
  · exact hn
  · exact False.elim (hbefore j hj (by omega) (hall j (by omega)))

#print axioms diagonal_max
#print axioms affine_integer_max
#print axioms affine_integer_min
#print axioms shorter_gap_wins
#print axioms positive_lift_or_long_negative
#print axioms negative_root_needs_zero_generator
#print axioms positive_root_needs_diagonal_generator
#print axioms subtract_kernel
#print axioms inward_range
#print axioms exact_onset
end CRTGap60
