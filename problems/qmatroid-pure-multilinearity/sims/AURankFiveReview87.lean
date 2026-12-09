import Std
import AUValuation15

namespace AURankFiveReview87

-- The all-nonnegative valuation branch would factor each cubic minor as
-- G_i G_j with equal degrees d, hence 2*d = 3. No such integer d exists.
theorem no_positive_degree_factor (d : Nat) (h : 2 * d = 3) : False := by
  omega

-- In the five-coordinate star/antistar count, every pair minor has degree 3.
theorem cubic_star_antistar_budget (star anti : Nat)
    (h : 2 * star + 3 * anti = 3) : star = 0 ∧ anti = 1 := by
  omega

-- Specialization of the general negative-orbit saturation lemma to n=5:
-- four nonexceptional coordinates, total available degree n-2 = 3.
theorem rank_five_negative_orbit_saturates
    (l : List Int) (a d : Int)
    (hlen : l.length = 4)
    (ha : 1 ≤ a) (hd : 1 ≤ d)
    (h : ∀ b ∈ l, a ≤ b)
    (budget : d * (l.sum - a) ≤ 3) :
    a = 1 ∧ d = 1 ∧ ∀ b ∈ l, b = 1 := by
  have hlen' : 2 ≤ l.length := by omega
  have budget' : d * (l.sum - a) ≤ (l.length : Int) - 1 := by
    rw [hlen]
    exact budget
  exact AUValuation15.saturatedNegative l a d hlen' ha hd h budget'

#print axioms no_positive_degree_factor
#print axioms cubic_star_antistar_budget
#print axioms rank_five_negative_orbit_saturates

end AURankFiveReview87
