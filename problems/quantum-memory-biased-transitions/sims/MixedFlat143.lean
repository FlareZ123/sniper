import Lean

set_option warningAsError true

namespace MixedFlat143

-- Two nonzero orthogonal pieces of a multiplicity partition have
-- strictly smaller rank than the whole multiplicity.
theorem split_rank (r u v rest : Nat) (hu : 0 < u) (hv : 0 < v)
    (h : r = u + v + rest) : u < r ∧ v < r := by
  omega

-- For a>b? The paper uses p=a/(a+b), q=b/(a+b), a<b.
-- A genuinely split majority has squared norm q*d > 1, d>=2.
theorem majority_split (a b d : Rat) (ha : 0 < a) (hab : a < b)
    (hd : 2 ≤ d) : a+b < b*d := by
  have hb : 0 < b := by grind
  have hm : 0 ≤ b*(d-2) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Complementary scalar identity evaluated on one range vector and one
-- kernel vector of a proper nonzero projection.
theorem scalar_projection_conflict (k c : Rat) (hk : 0 < k)
    (hrange : k+c=1) (hker : c=1) : False := by
  grind

-- The two row budgets after normalization; selected contribution cannot
-- be cancelled by the other rows, even with arbitrary multiplicity unitary.
theorem strict_cancel (a b D S : Rat)
    (ha : 0 < a) (hab : a < b) (hD : 0 < D)
    (hbudget : b*(D+S) ≤ (a+b)*D) (hcancel : D ≤ S) : False := by
  have hb : 0 < b := by grind
  have hx : 0 < (b-a)*D := Rat.mul_pos (by grind) hD
  have hy : 0 ≤ b*(S-D) := Rat.mul_nonneg (by grind) (by grind)
  grind

#print axioms split_rank
#print axioms majority_split
#print axioms scalar_projection_conflict
#print axioms strict_cancel
end MixedFlat143
