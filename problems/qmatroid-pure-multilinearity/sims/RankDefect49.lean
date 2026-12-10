import Std.Tactic

namespace RankDefect49

-- Numerical consequence of the image/row-space overlap bound.
theorem common_perturbation_bound
    (s r ai ar z : Nat)
    (hs : 8 ≤ s ∧ s ≤ 9)
    (hi : ai + 8 ≤ r + s)
    (hr : ar + 8 ≤ r + s)
    (hz : z ≤ 9)
    (h : s + 3*r ≤ z + ai + ar) :
    r + 7 ≤ s := by omega

theorem exact_eight_common_perturbation
    (r ai ar z : Nat)
    (hi : ai ≤ r) (hr : ar ≤ r) (hz : z ≤ 9)
    (h : 8 + 3*r ≤ z + ai + ar) : r ≤ 1 := by omega

theorem exact_nine_common_perturbation
    (r ai ar z : Nat)
    (hi : ai ≤ r+1) (hr : ar ≤ r+1) (hz : z ≤ 9)
    (h : 9 + 3*r ≤ z + ai + ar) : r ≤ 2 := by omega

theorem rank_two_equality
    (ai ar z : Nat)
    (hi : ai ≤ 3) (hr : ar ≤ 3) (hz : z ≤ 9)
    (h : 15 ≤ z + ai + ar) : ai = 3 ∧ ar = 3 ∧ z = 9 := by omega

theorem rank_pattern_eight (a b c : Nat)
    (ha : a ≤ 3) (hb : b ≤ 3) (hc : c ≤ 3) (h : a+b+c = 8) :
    (a=2 ∧ b=3 ∧ c=3) ∨ (a=3 ∧ b=2 ∧ c=3) ∨ (a=3 ∧ b=3 ∧ c=2) := by omega

theorem rank_pattern_nine (a b c : Nat)
    (ha : a ≤ 3) (hb : b ≤ 3) (hc : c ≤ 3) (h : a+b+c = 9) :
    a=3 ∧ b=3 ∧ c=3 := by omega

-- If six complementary projections in dimension 6 all have rank 3,
-- the four common-eigencharacter multiplicities would all be 3/2.
theorem no_six_dimensional_character_multiplicities (a b c d : Nat)
    (h1 : a+b=3) (h2 : a+c=3) (h3 : a+d=3)
    (h4 : a+b+c+d=6) : False := by omega

-- Label nonzero primal points by 1,2,...,7.  The following seven lines
-- are ordered by the nonzero dual normal vectors 1,2,...,7.
def lineDefects (a b c d e f g : BitVec 8) : List (BitVec 8) :=
  [b ^^^ d ^^^ f, a ^^^ d ^^^ e, c ^^^ d ^^^ g,
   a ^^^ b ^^^ c, b ^^^ e ^^^ g, a ^^^ f ^^^ g, c ^^^ e ^^^ f]

def defectSum (a b c d e f g : BitVec 8) : BitVec 8 :=
  a ^^^ b ^^^ c ^^^ d ^^^ e ^^^ f ^^^ g

-- The dual line sums have the common value s, so subtracting s is
-- a linear function on the dual 3-space (with value zero at zero).
theorem affine_defects (a b c d e f g : BitVec 8) :
  let s := defectSum a b c d e f g
  let u := b ^^^ d ^^^ f ^^^ s
  let v := a ^^^ d ^^^ e ^^^ s
  let w := a ^^^ b ^^^ c ^^^ s
  lineDefects a b c d e f g =
    [s ^^^ u, s ^^^ v, s ^^^ u ^^^ v, s ^^^ w,
     s ^^^ u ^^^ w, s ^^^ v ^^^ w, s ^^^ u ^^^ v ^^^ w] := by
  simp [lineDefects, defectSum]
  repeat' constructor
  all_goals
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp [BitVec.getLsbD_xor, Bool.xor_assoc, Bool.xor_comm, Bool.xor_left_comm]

-- In the nonzero-common-perturbation case a sum of two rank<=3
-- residuals must have rank at least 5, contradicting the preceding bound.
theorem no_common_nonzero_defect
    (s r ai ar z : Nat)
    (hs : 8 ≤ s ∧ s ≤ 9) (hrank : 5 ≤ r)
    (hi : ai+8 ≤ r+s) (hr : ar+8 ≤ r+s) (hz : z≤9)
    (h : s+3*r ≤ z+ai+ar) : False := by omega

#print axioms common_perturbation_bound
#print axioms exact_eight_common_perturbation
#print axioms exact_nine_common_perturbation
#print axioms rank_two_equality
#print axioms rank_pattern_eight
#print axioms rank_pattern_nine
#print axioms no_six_dimensional_character_multiplicities
#print axioms affine_defects
#print axioms no_common_nonzero_defect

end RankDefect49
