import Std
import Lean

/-!
# Scalar certificates for the polygon projection argument

These declarations concern a generic linearly ordered commutative ring.
They prove the explicit two-coordinate squared-norm calculation, its strict
two-sided perturbation consequence, and the exact two-constraint elimination
certificate.  The list lemmas certify preservation of an active inequality
under a finite convex combination with strictly positive coefficients.

This file does not define Euclidean regular polygons, polygon containment,
reflection axes, polar polytopes, or Smilansky's facet theorem.  It therefore
does not formalize the original polygon-contact theorem.  The geometric
identification of the scalar variables and the existence of the relevant
perturbations remain obligations of the accompanying analytic manuscript.

No additional axioms, `sorry`, or native-decision certificates are used.
-/

set_option autoImplicit false

namespace ProjectionScalar69

universe u

section RingIdentities

variable {R : Type u} [Lean.Grind.CommRing R]

/-- The literal sum of squares of two scalar coordinates. -/
def normSq (x y : R) : R := x ^ 2 + y ^ 2

/-- Exact midpoint identity, with no order hypotheses. -/
theorem midpoint_normSq_identity (x y d e t : R) :
    normSq (x + t * d) (y + t * e) +
        normSq (x - t * d) (y - t * e) =
      2 * normSq x y + 2 * (t ^ 2) * normSq d e := by
  unfold normSq
  grind

/-- The weighted-slack identity eliminates the translation parameter `s`. -/
theorem pair_elimination_identity (A B C D s r : R) :
    A - C - (A * D - C * B) * r =
      (-C) * (1 - (A * s + B * r)) +
        A * (1 - (C * s + D * r)) := by
  grind

/-- Explicit finite weighted sum, independent of any geometric interpretation. -/
def weightedSlack : List (R × R) → R
  | [] => 0
  | p :: ps => p.1 * p.2 + weightedSlack ps

end RingIdentities

section OrderedRing

variable {R : Type u} [Lean.Grind.CommRing R]
  [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R]
  [Lean.Grind.OrderedRing R]

open Lean.Grind

theorem normSq_nonneg (x y : R) : 0 ≤ normSq x y := by
  have hx : (0 : R) ≤ x ^ 2 := OrderedRing.sq_nonneg
  have hy : (0 : R) ≤ y ^ 2 := OrderedRing.sq_nonneg
  simpa only [normSq, Semiring.add_comm (0 : R), Semiring.add_zero] using
    OrderedAdd.add_le_add hx hy

theorem normSq_pos (x y : R) (h : x ≠ 0 ∨ y ≠ 0) :
    0 < normSq x y := by
  rcases h with hx | hy
  · have hx' : (0 : R) < x ^ 2 := OrderedRing.sq_pos hx
    have hy' : (0 : R) ≤ y ^ 2 := OrderedRing.sq_nonneg
    have hsum : x ^ 2 ≤ x ^ 2 + y ^ 2 := by
      simpa only [Semiring.add_zero] using OrderedAdd.add_le_right (x ^ 2) hy'
    exact Std.lt_of_lt_of_le hx' hsum
  · have hx' : (0 : R) ≤ x ^ 2 := OrderedRing.sq_nonneg
    have hy' : (0 : R) < y ^ 2 := OrderedRing.sq_pos hy
    have hsum : y ^ 2 ≤ x ^ 2 + y ^ 2 := by
      simpa only [Semiring.add_comm (0 : R), Semiring.add_zero] using
        OrderedAdd.add_le_left hx' (y ^ 2)
    exact Std.lt_of_lt_of_le hy' hsum

/-- A nonzero two-sided displacement strictly increases the squared norm
in at least one of the two directions.  No feasibility assertion is made. -/
theorem one_direction_strictly_increases
    (x y d e t : R) (ht : t ≠ 0) (hd : d ≠ 0 ∨ e ≠ 0) :
    normSq x y < normSq (x + t * d) (y + t * e) ∨
      normSq x y < normSq (x - t * d) (y - t * e) := by
  have ht2 : (0 : R) < t ^ 2 := OrderedRing.sq_pos ht
  have hd2 : (0 : R) < normSq d e := normSq_pos d e hd
  have hprod : (0 : R) < (t ^ 2) * normSq d e :=
    OrderedRing.mul_pos ht2 hd2
  have hmid := midpoint_normSq_identity x y d e t
  grind

/-- Two feasible inequalities with opposite translation coefficients imply
the exact projected radial inequality. -/
theorem pair_elimination (A B C D s r : R)
    (hA : 0 < A) (hC : C < 0)
    (hfirst : A * s + B * r ≤ 1)
    (hsecond : C * s + D * r ≤ 1) :
    (A * D - C * B) * r ≤ A - C := by
  have hnC : (0 : R) ≤ -C :=
    Std.le_of_lt (OrderedAdd.neg_pos_iff.mpr hC)
  have hAn : (0 : R) ≤ A := Std.le_of_lt hA
  have hs1 : (0 : R) ≤ 1 - (A * s + B * r) :=
    OrderedAdd.sub_nonneg_iff.mpr hfirst
  have hs2 : (0 : R) ≤ 1 - (C * s + D * r) :=
    OrderedAdd.sub_nonneg_iff.mpr hsecond
  have hp1 := OrderedRing.mul_nonneg hnC hs1
  have hp2 := OrderedRing.mul_nonneg hAn hs2
  have hsum : (0 : R) ≤
      (-C) * (1 - (A * s + B * r)) +
        A * (1 - (C * s + D * r)) := by
    simpa only [Semiring.add_comm (0 : R), Semiring.add_zero] using
      OrderedAdd.add_le_add hp1 hp2
  rw [← pair_elimination_identity A B C D s r] at hsum
  exact OrderedAdd.sub_nonneg_iff.mp hsum

/-- Positivity of the exact radial denominator, under the displayed signs. -/
theorem pair_denominator_pos (A B C D : R)
    (hA : 0 < A) (hB : 0 < B) (hC : C < 0) (hD : 0 < D) :
    0 < A * D - C * B := by
  have hAD : (0 : R) < A * D := OrderedRing.mul_pos hA hD
  have hCB : C * B < (0 : R) := OrderedRing.mul_neg_of_neg_of_pos hC hB
  exact OrderedAdd.sub_pos_iff.mpr (Std.lt_trans hCB hAD)

theorem weightedSlack_nonneg (terms : List (R × R)) :
    (∀ p ∈ terms, 0 ≤ p.1 ∧ 0 ≤ p.2) →
      0 ≤ weightedSlack terms := by
  induction terms with
  | nil =>
    intro _
    exact Std.le_refl (0 : R)
  | cons p ps ih =>
    intro h
    have hp : 0 ≤ p.1 ∧ 0 ≤ p.2 := h p (by simp)
    have hps : ∀ q ∈ ps, 0 ≤ q.1 ∧ 0 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hprod : (0 : R) ≤ p.1 * p.2 := OrderedRing.mul_nonneg hp.1 hp.2
    have hrest : (0 : R) ≤ weightedSlack ps := ih hps
    simpa only [weightedSlack, Semiring.add_comm (0 : R), Semiring.add_zero] using
      OrderedAdd.add_le_add hprod hrest

/-- A vanishing weighted sum of nonnegative slacks, with positive weights,
forces every listed slack to vanish.  A zero weight would invalidate this
conclusion, so positivity is explicit for every entry. -/
theorem weightedSlack_zero_forces_each_zero (terms : List (R × R)) :
    (∀ p ∈ terms, 0 < p.1 ∧ 0 ≤ p.2) →
      weightedSlack terms = 0 →
        ∀ p ∈ terms, p.2 = 0 := by
  induction terms with
  | nil =>
    intro _ _ p hp
    simp at hp
  | cons p ps ih =>
    intro h hzero
    have hp : 0 < p.1 ∧ 0 ≤ p.2 := h p (by simp)
    have hps : ∀ q ∈ ps, 0 < q.1 ∧ 0 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hprod : (0 : R) ≤ p.1 * p.2 :=
      OrderedRing.mul_nonneg (Std.le_of_lt hp.1) hp.2
    have hrest : (0 : R) ≤ weightedSlack ps := by
      apply weightedSlack_nonneg
      intro q hq
      have hq' := hps q hq
      exact ⟨Std.le_of_lt hq'.1, hq'.2⟩
    have hsum : p.1 * p.2 + weightedSlack ps = 0 := hzero
    have hprod0 : p.1 * p.2 = 0 := by grind
    have hrest0 : weightedSlack ps = 0 := by grind
    have hp0 : p.2 = 0 := by
      by_cases hz : p.2 = 0
      · exact hz
      · have hpos : (0 : R) < p.2 := by grind
        have hmulpos : (0 : R) < p.1 * p.2 := OrderedRing.mul_pos hp.1 hpos
        grind
    intro q hq
    rcases List.mem_cons.mp hq with hqp | hqp
    · simpa only [hqp] using hp0
    · exact ih hps hrest0 q hqp

end OrderedRing

end ProjectionScalar69

#print axioms ProjectionScalar69.midpoint_normSq_identity
#print axioms ProjectionScalar69.pair_elimination_identity
#print axioms ProjectionScalar69.normSq_nonneg
#print axioms ProjectionScalar69.normSq_pos
#print axioms ProjectionScalar69.one_direction_strictly_increases
#print axioms ProjectionScalar69.pair_elimination
#print axioms ProjectionScalar69.pair_denominator_pos
#print axioms ProjectionScalar69.weightedSlack_nonneg
#print axioms ProjectionScalar69.weightedSlack_zero_forces_each_zero
