import Lean.Elab.Tactic.Omega
import Lean

/-
Exact algebraic bridge for the maximum-slack transfer in the admissible-set
recurrence. This file does not formalize the combinatorial recurrence or the
curvature conjecture; it isolates the sign argument once those inputs are proved.
All rational transfer coefficients may be cleared to a common positive
denominator, leaving the integer sign statements below.
-/

theorem transfer_left_nonneg
    (w1 w2 a d1 d0 c : Int)
    (hw1 : 0 <= w1) (hw2 : 0 <= w2) (ha : 0 <= a)
    (hd1 : 0 <= d1) (hd0 : 0 <= d0) (hc : c <= 0) :
    0 <= w1 * d1 + w2 * d0 - a * c := by
  have h1 : 0 <= w1 * d1 := Int.mul_nonneg hw1 hd1
  have h2 : 0 <= w2 * d0 := Int.mul_nonneg hw2 hd0
  have h3 : 0 <= -(a * c) :=
    Int.neg_nonneg.mpr (Int.mul_nonpos_of_nonneg_of_nonpos ha hc)
  have hsum : 0 <= w1 * d1 + w2 * d0 + -(a * c) :=
    Int.add_nonneg (Int.add_nonneg h1 h2) h3
  simpa [Int.sub_eq_add_neg] using hsum

theorem transfer_right_nonpos
    (w1 w2 a d1 d0 c : Int)
    (hw1 : 0 <= w1) (hw2 : 0 <= w2) (ha : 0 <= a)
    (hd1 : d1 <= 0) (hd0 : d0 <= 0) (hc : 0 <= c) :
    w1 * d1 + w2 * d0 - a * c <= 0 := by
  have h1 : w1 * d1 <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos hw1 hd1
  have h2 : w2 * d0 <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos hw2 hd0
  have h3 : -(a * c) <= 0 := (Int.neg_nonpos_iff (a * c)).mpr (Int.mul_nonneg ha hc)
  have hsum : w1 * d1 + w2 * d0 + -(a * c) <= 0 :=
    Int.add_nonpos (Int.add_nonpos h1 h2) h3
  simpa [Int.sub_eq_add_neg] using hsum


def firstDiff (a : Int -> Int) (k : Int) : Int := a (k + 1) - a k

def secondDiff (r : Int -> Int) (k : Int) : Int :=
  r (k + 1) - 2 * r k + r (k - 1)

def maxSlackNextDiff (m : Int) (a r : Int -> Int) (k : Int) : Int :=
  (2 * m - 1 - r (k + 1)) * firstDiff a k
    + (2 + r (k - 1)) * firstDiff a (k - 1)
    - a k * secondDiff r k

theorem maxSlack_left_sign
    (m : Int) (a r : Int -> Int) (k : Int)
    (hw1 : 0 <= 2 * m - 1 - r (k + 1))
    (hw2 : 0 <= 2 + r (k - 1))
    (ha : 0 <= a k)
    (hd1 : 0 <= firstDiff a k)
    (hd0 : 0 <= firstDiff a (k - 1))
    (hc : secondDiff r k <= 0) :
    0 <= maxSlackNextDiff m a r k := by
  exact transfer_left_nonneg
    (2 * m - 1 - r (k + 1)) (2 + r (k - 1)) (a k)
    (firstDiff a k) (firstDiff a (k - 1)) (secondDiff r k)
    hw1 hw2 ha hd1 hd0 hc

theorem maxSlack_right_sign
    (m : Int) (a r : Int -> Int) (k : Int)
    (hw1 : 0 <= 2 * m - 1 - r (k + 1))
    (hw2 : 0 <= 2 + r (k - 1))
    (ha : 0 <= a k)
    (hd1 : firstDiff a k <= 0)
    (hd0 : firstDiff a (k - 1) <= 0)
    (hc : 0 <= secondDiff r k) :
    maxSlackNextDiff m a r k <= 0 := by
  exact transfer_right_nonpos
    (2 * m - 1 - r (k + 1)) (2 + r (k - 1)) (a k)
    (firstDiff a k) (firstDiff a (k - 1)) (secondDiff r k)
    hw1 hw2 ha hd1 hd0 hc

theorem logconcavity_forbids_negative_then_positive
    (b0 b1 b2 : Int)
    (hb0 : 0 < b0) (hb1 : 0 < b1)
    (hlog : b0 * b2 <= b1 * b1) :
    0 <= b1 - b0 \/ b2 - b1 <= 0 := by
  by_cases h1 : 0 <= b1 - b0
  · exact Or.inl h1
  · right
    by_cases h2 : b2 - b1 <= 0
    · exact h2
    · have h01 : b1 < b0 := by omega
      have h12 : b1 < b2 := by omega
      have h01' : b1 * b1 < b0 * b1 := Int.mul_lt_mul_of_pos_right h01 hb1
      have h12' : b0 * b1 < b0 * b2 := Int.mul_lt_mul_of_pos_left h12 hb0
      exact False.elim ((Int.not_lt_of_ge hlog) (Int.lt_trans h01' h12'))

theorem no_negative_then_positive_tight
    (p : Int) (d : Int -> Int)
    (hleft : forall k, k < p -> 0 <= d k)
    (hright : forall k, p + 1 <= k -> d k <= 0) :
    forall i j, i < j -> ¬ (d i < 0 /\\ 0 < d j) := by
  intro i j hij hsign
  by_cases hi : i < p
  · exact (Int.not_lt_of_ge (hleft i hi)) hsign.1
  by_cases hj : p + 1 <= j
  · exact (Int.not_lt_of_ge (hright j hj)) hsign.2
  have hip : p <= i := Int.le_of_not_gt hi
  have hjp : j <= p := by omega
  omega

theorem no_negative_then_positive
    (p : Int) (d : Int -> Int)
    (hleft : forall k, k < p -> 0 <= d k)
    (hright : forall k, p + 2 <= k -> d k <= 0)
    (hcentral : 0 <= d p \/ d (p + 1) <= 0) :
    forall i j, i < j -> ¬ (d i < 0 /\\ 0 < d j) := by
  intro i j hij hsign
  by_cases hi : i < p
  · exact (Int.not_lt_of_ge (hleft i hi)) hsign.1
  by_cases hj : p + 2 <= j
  · exact (Int.not_lt_of_ge (hright j hj)) hsign.2
  have hip : p <= i := Int.le_of_not_gt hi
  have hjp : j <= p + 1 := by omega
  have hieq : i = p := by omega
  have hjeq : j = p + 1 := by omega
  subst i
  subst j
  rcases hcentral with hpos | hneg
  · exact (Int.not_lt_of_ge hpos) hsign.1
  · exact (Int.not_lt_of_ge hneg) hsign.2
#check transfer_left_nonneg
#check transfer_right_nonpos
#check maxSlack_left_sign
#check maxSlack_right_sign
#check logconcavity_forbids_negative_then_positive
#check no_negative_then_positive_tight
#check no_negative_then_positive
