import Std

/-! Scalar arithmetic used in the frequent-gap isolation argument.
The real-analysis and measure-theoretic argument is in the manuscript. -/
namespace FrequentGapParity

-- At the finer scale, a coarser dyadic number and a prefix start both
-- have even numerators. The difference retains an odd numerator.
theorem odd_minus_even (a b c k : Int) :
    (2*a+1) - (2*b+1)*(2*k) + 2*c =
      2*(a-(2*b+1)*k+c)+1 := by
  grind

theorem even_minus_odd (a b c k : Int) :
    (2*a+1)*(2*k) - (2*b+1) + 2*c =
      2*((2*a+1)*k-b+c-1)+1 := by
  grind

theorem odd_nonzero (z : Int) : 2*z+1 ≠ 0 := by omega

theorem odd_separation (z : Int) : 1 ≤ Int.natAbs (2*z+1) := by
  omega

theorem distinct_scale_separation (a b k : Int) :
    1 ≤ Int.natAbs ((2*a+1) - (2*b+1)*(2*k)) := by
  have h := odd_minus_even a b 0 k
  simp at h
  rw [h]
  exact odd_separation _

-- If a common real is within A and B of two dyadics, the triangle
-- inequality gives a bound on the separation. This integer-scaled
-- version checks the arithmetic implication.
theorem common_neighborhood (x y d A B : Int)
    (hx : x-d ≤ A) (hx' : d-x ≤ A)
    (hy : y-d ≤ B) (hy' : d-y ≤ B) :
    x-y ≤ A+B ∧ y-x ≤ A+B := by omega

-- A parent hull [s,s+a+r] has children [s,s+r] and [s+a,s+a+r].
-- A gap point belongs to the parent but neither child.
theorem gap_excludes_children (s a r x : Int)
    (ha : 0 ≤ a) (hr : 0 ≤ r) (h1 : s+r < x) (h2 : x < s+a) :
    s ≤ x ∧ x ≤ s+a+r ∧ ¬ (s ≤ x ∧ x ≤ s+r) ∧
      ¬ (s+a ≤ x ∧ x ≤ s+a+r) := by omega

-- In an overlap, the two branch residuals are within r-a of an endpoint.
theorem overlap_residuals (a r y : Int) (h1 : a ≤ y) (h2 : y ≤ r) :
    0 ≤ y-a ∧ y-a ≤ r-a ∧ 0 ≤ r-y ∧ r-y ≤ r-a := by omega

-- GPW P3: 1/(s(s+1)) >= 4/(5s^2) for s=4^k >= 4.
theorem p3_gap_numerators (s : Int) (hs : 4 ≤ s) :
    4*s*(s+1) ≤ 5*s*s := by
  have h : 0 ≤ s*(s-4) := Int.mul_nonneg (by omega) (by omega)
  grind

-- A branch missing one of k initial parents leaves at most k-1 labels.
theorem lost_branch (k survivors : Nat) (hk : 0 < k)
    (h : survivors+1 ≤ k) : survivors ≤ k-1 := by omega

end FrequentGapParity

#print axioms FrequentGapParity.odd_minus_even
#print axioms FrequentGapParity.even_minus_odd
#print axioms FrequentGapParity.odd_nonzero
#print axioms FrequentGapParity.odd_separation
#print axioms FrequentGapParity.distinct_scale_separation
#print axioms FrequentGapParity.common_neighborhood
#print axioms FrequentGapParity.gap_excludes_children
#print axioms FrequentGapParity.overlap_residuals
#print axioms FrequentGapParity.p3_gap_numerators
#print axioms FrequentGapParity.lost_branch
