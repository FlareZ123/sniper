import Std
namespace PFWeakBand96
set_option linter.unusedVariables false

-- Support feasibility for a constant diagonal band L <= column-row <= U.
def Fits (L U i j : Int) : Prop := L <= j-i ∧ j-i <= U

-- Crossed support assignments can be uncrossed. This is the matching
-- argument establishing that a nonzero determinant requires all diagonal
-- assignments to lie in the band.
theorem uncross {L U i i' j j' : Int}
    (hi : i <= i') (hj : j <= j')
    (h1 : Fits L U i j') (h2 : Fits L U i' j) :
    Fits L U i j ∧ Fits L U i' j' := by
  unfold Fits at *
  omega

-- At an irreducible support cut, both adjacent crossing assignments fit.
-- Any intermediate row b fits both columns. This supplies the row b
-- matchings in all three determinants of the interpolation identity.
theorem gap_fits {L U a b c x y : Int}
    (hab : a < b) (hbc : b < c)
    (hdiag1 : Fits L U a x) (hdiag2 : Fits L U c y)
    (hcross1 : Fits L U c x) (hcross2 : Fits L U a y) :
    Fits L U b x ∧ Fits L U b y := by
  unfold Fits at *
  omega

-- Missing a crossing assignment at a cut implies an entire corner block
-- is zero, using monotonicity of the row and column coordinates.
theorem lower_corner_zero {L U a c x i j : Int}
    (hc : x-c < L) (hi : c <= i) (hj : j <= x) :
    ¬ Fits L U i j := by
  unfold Fits
  omega

theorem upper_corner_zero {L U a c y i j : Int}
    (hc : U < y-a) (hi : i <= a) (hj : y <= j) :
    ¬ Fits L U i j := by
  unfold Fits
  omega

-- Removing either extreme from an interval of rows and inserting a
-- strictly interior missing row decreases the span. These inequalities
-- justify well-founded induction on row span (and likewise column span).
theorem span_left {a a' b c : Int}
    (ha : a < a') (hb : a < b) (hc : b < c) (h : a' <= c) :
    c-min a' b < c-a := by omega

theorem span_right {a b c' c : Int}
    (ha : a < b) (hb : b < c) (hc : c' < c) (h : a <= c') :
    max b c'-a < c-a := by omega

-- Abstract sign transfer after a Pluecker identity. In the actual proof
-- the positive factor on the left is a feasible lower-order minor.
theorem weak_transfer {d h p q u v : Int}
    (hh : 0 < h) (hp : 0 <= p) (hq : 0 <= q)
    (hu : 0 < u) (hv : 0 < v) (id : d*h = p*u+q*v) : 0 <= d := by
  by_cases hn : 0 <= d
  · exact hn
  · have hneg : d*h < 0 := Int.mul_neg_of_neg_of_pos (by omega) hh
    have hpu : 0 <= p*u := Int.mul_nonneg hp (by omega)
    have hqv : 0 <= q*v := Int.mul_nonneg hq (by omega)
    omega

theorem strict_transfer {d h p q u v : Int}
    (hh : 0 < h) (hp : 0 < p) (hq : 0 < q)
    (hu : 0 < u) (hv : 0 < v) (id : d*h = p*u+q*v) : 0 < d := by
  by_cases hn : 0 < d
  · exact hn
  · have hneg : d*h <= 0 := Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
    have hpu : 0 < p*u := Int.mul_pos hp hu
    have hqv : 0 < q*v := Int.mul_pos hq hv
    omega

-- Abstract Desnanot-Jacobi first-zero consequence.
theorem next_negative {prev current next correction : Int}
    (hp : 0 < prev) (hz : current=0) (hc : 0 < correction)
    (id : next*prev = current*current-correction) : next < 0 := by
  subst current
  by_cases hn : next < 0
  · exact hn
  · have h : 0 <= next*prev := Int.mul_nonneg (by omega) (by omega)
    omega

#print axioms uncross
#print axioms gap_fits
#print axioms lower_corner_zero
#print axioms upper_corner_zero
#print axioms span_left
#print axioms span_right
#print axioms weak_transfer
#print axioms strict_transfer
#print axioms next_negative
end PFWeakBand96
