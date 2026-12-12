import Std

/-! Exact ordered arithmetic used in the Bessel-lobe sign argument.
The real analytic proof supplies positive lobe integrals with strict growth.
This file checks the alternating-sum step and the transfer of strict growth
under a nondecreasing nonnegative weight, over rational scalars. -/
namespace FoxWrightBessel52

def Alternating : List Rat → Rat
  | [] => 0
  | x :: xs => x - Alternating xs

def DescendingPositive : List Rat → Prop
  | [] => True
  | [x] => 0 < x
  | x :: y :: xs => 0 < x ∧ y < x ∧ DescendingPositive (y :: xs)

/-- For newest-to-oldest positive, strictly decreasing masses, the alternating
sum has the sign of the newest lobe and is at most that lobe's mass. -/
theorem alternating_positive_bound (x : Rat) (xs : List Rat)
    (h : DescendingPositive (x :: xs)) :
    0 < Alternating (x :: xs) ∧ Alternating (x :: xs) ≤ x := by
  induction xs generalizing x with
  | nil =>
    change 0 < x at h
    simp only [Alternating, Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
    exact ⟨h, Rat.le_refl⟩
  | cons y ys ih =>
    change 0 < x ∧ y < x ∧ DescendingPositive (y :: ys) at h
    obtain ⟨hx,hy,hys⟩ := h
    obtain ⟨ha,hb⟩ := ih y hys
    have hlt : Alternating (y::ys) < x := by
      apply Rat.not_le.mp
      intro hbad
      exact (Rat.not_le.mpr hy) (Rat.le_trans hbad hb)
    change 0 < x - Alternating (y::ys) ∧ x - Alternating (y::ys) ≤ x
    constructor
    · exact (Rat.lt_iff_sub_pos _ _).1 hlt
    · apply Rat.sub_right_le_iff_le_add.mpr
      have h := (Rat.add_le_add_left (a:=0) (b:=Alternating (y::ys)) (c:=x)).2 (Rat.le_of_lt ha)
      simpa only [Rat.add_zero] using h

/-- Weighted integrals on consecutive disjoint lobes inherit strict growth
if the earlier mass is at most the boundary weight times its base mass,
and the later mass at least the same weight times its larger base mass. -/
theorem weighted_growth (u v k L R : Rat) (hk : 0 < k) (huv : u < v)
    (hL : L ≤ k*u) (hR : k*v ≤ R) : L < R := by
  have hmid := Rat.mul_lt_mul_of_pos_left huv hk
  apply Rat.not_le.mp
  intro hbad
  exact (Rat.not_le.mpr hmid) (Rat.le_trans hR (Rat.le_trans hbad hL))

/-- Consecutive lobe base masses A_j+A_{j-1} strictly increase when the
positive endpoint magnitudes A_j strictly increase. -/
theorem adjacent_lobe_growth (a b c : Rat) (h : a < c) : a+b < b+c := by
  rw [Rat.add_comm a b]
  exact (Rat.add_lt_add_left (a:=a) (b:=c) (c:=b)).2 h

/-- If every finite rational-approximation correction has the same sign as
its nonzero Bessel anchor, their nonnegative weighted sum cannot cancel it. -/
def weightedSum : List (Rat × Rat) → Rat
  | [] => 0
  | (r,v) :: xs => r*v + weightedSum xs

def NonnegativePairs : List (Rat × Rat) → Prop
  | [] => True
  | (r,v) :: xs => 0 ≤ r ∧ 0 ≤ v ∧ NonnegativePairs xs

theorem weighted_sum_nonnegative (xs : List (Rat × Rat)) (h : NonnegativePairs xs) :
    0 ≤ weightedSum xs := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons p xs ih =>
    obtain ⟨r,v⟩ := p
    change 0 ≤ r ∧ 0 ≤ v ∧ NonnegativePairs xs at h
    change 0 ≤ r*v + weightedSum xs
    apply Rat.add_nonneg
    · have hmul := Rat.mul_le_mul_of_nonneg_left h.2.1 h.1
      simpa only [Rat.mul_zero] using hmul
    · exact ih h.2.2

theorem positive_anchor (b : Rat) (hb : 0 < b) (xs : List (Rat × Rat))
    (h : NonnegativePairs xs) : 0 < b + weightedSum xs := by
  have h1 := (Rat.add_le_add_left (a:=0) (b:=weightedSum xs) (c:=b)).2
      (weighted_sum_nonnegative xs h)
  rw [Rat.add_zero] at h1
  apply Rat.not_le.mp
  intro hbad
  exact (Rat.not_le.mpr hb) (Rat.le_trans h1 hbad)

#print axioms alternating_positive_bound
#print axioms weighted_growth
#print axioms adjacent_lobe_growth
#print axioms weighted_sum_nonnegative
#print axioms positive_anchor
end FoxWrightBessel52
