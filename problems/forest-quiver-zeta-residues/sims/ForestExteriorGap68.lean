import Std

set_option linter.unusedVariables false

namespace ForestExteriorGap68

-- The two-arm numerator after summing the minimum label.
theorem fork_cross_product (a b c : Int) :
    (1-a*b)*(1-a*c)*(1-a*b*c)
      - b*(1-a)*(1-a*c)*(1-a*b*c)
      - c*(1-a)*(1-a*b)*(1-a*b*c)
      + b*c*(1-a)*(1-a*b)*(1-a*c)
      = (1-b)*(1-c)*(1-a*a*b*c) := by
  grind

-- Prefix chain + elementary terminal fork: the rank shift cancels.
theorem fork_exponent (wP ws Mr : Int) :
    (wP+Mr)+(ws-Mr)=wP+ws := by omega

theorem fork_numerator_below (M W wP ws B : Int)
    (hB : 1 ≤ B) (hM : 0 < M) (hP : 0 < wP)
    (hs : 0 < ws) (hsM : ws < M) (hPW : wP ≤ W) :
    0 < wP+ws ∧ wP+ws < B*M+W := by
  have hBM : M ≤ B*M := by
    simpa using Int.mul_le_mul_of_nonneg_right hB (by omega : 0 ≤ M)
  omega

-- Three leaves, rank at least four: the low leaf-deletion exponent
-- lies below every maximal-component order after doubling, and
-- above them after tripling.
theorem three_leaf_gap (M S w r : Int)
    (hM : 0 < M) (hS : 0 < S) (hSM : S < M)
    (hw : 0 < w) (hwS : w < S) (hr : 3 ≤ r) :
    2*((r-1)*M+S-w) < (2*r-1)*M+S ∧
    2*r*M < 3*((r-1)*M+S-w) := by
  have hmul : 0 ≤ (r-3)*M := Int.mul_nonneg (by omega) (by omega)
  grind

theorem three_leaf_ratio (M S w r : Int)
    (hM : 0 < M) (hS : 0 < S) (hSM : S < M)
    (hw : 0 < w) (hwS : w < S) (hr : 3 ≤ r) :
    2*((r-1)*M+S-w) < (2*r-1)*M+S ∧
    (2*r-1)*M+S < 3*((r-1)*M+S-w) := by
  have hmul : 0 ≤ (r-3)*M := Int.mul_nonneg (by omega) (by omega)
  grind

-- Four leaves at rank two: the only possible competing multiple
-- of the smaller deletion order is its double.
theorem four_leaf_gap (M S w : Int)
    (hM : 0 < M) (hS : 0 < S) (hSM : S < M)
    (hw : 0 < w) (hwS : w < S) :
    M+S-w < 2*M+S ∧ 2*M+S < 3*(M+S-w) ∧
    (2*M+S = 2*(M+S-w) ↔ S=2*w) ∧
    (S < 2*w → 2*(M+S-w) < 2*M+S) := by omega

-- Three leaves at rank three: all maximal-component orders
-- lie strictly above the double and below the fourth multiple.
theorem three_leaf_rank_three (M S w : Int)
    (hM : 0 < M) (hS : 0 < S) (hSM : S < M)
    (hw : 0 < w) (hwS : w < S) :
    2*(M+S-w) < 3*M+S ∧ 3*M+S < 4*(M+S-w) ∧
    (3*M+S = 3*(M+S-w) ↔ 2*S=3*w) ∧
    (2*S < 3*w → 3*(M+S-w) < 3*M+S) := by omega

-- A high good block of outdegree L is itself a maximal-component
-- ideal.  Its minimal congruence representative cannot occur
-- if the selected ideal is lighter than U times the minimum hull.
theorem high_minimum_impossible (A J H U : Int)
    (hAH : H ≤ A) (hUJ : J < U*H) (hU : 0 < U) :
    U*A ≠ J := by
  have h := Int.mul_le_mul_of_nonneg_left hAH (by omega : 0 ≤ U)
  omega

-- The extra numerator factors for terminal forks can reduce
-- the exponent lower bound by at most one.
theorem ramified_fork_power (r V u ell k L : Int)
    (hr : 1 ≤ r) (hk : k ≤ L) (hell : 2*r*(L-1) ≤ ell-1)
    (hL : 3 ≤ L) (h : (r*V-u)*(ell-1) ≤ r*(k-1)) :
    r*V ≤ u := by
  by_cases hn : r*V ≤ u
  · exact hn
  exfalso
  have hdiff : 1 ≤ r*V-u := by omega
  have hpos : 0 ≤ ell-1 := by
    have hh := Int.mul_nonneg (show 0 ≤ 2*r by omega) (show 0 ≤ L-1 by omega)
    omega
  have hh1 := Int.mul_le_mul_of_nonneg_right hdiff hpos
  have hh2 := Int.mul_le_mul_of_nonneg_left (show k-1 ≤ L-1 by omega) (show 0 ≤ r by omega)
  have hh3 := Int.mul_pos (show 0 < r by omega) (show 0 < L-1 by omega)
  grind

end ForestExteriorGap68

#print axioms ForestExteriorGap68.fork_cross_product
#print axioms ForestExteriorGap68.fork_exponent
#print axioms ForestExteriorGap68.fork_numerator_below
#print axioms ForestExteriorGap68.three_leaf_gap
#print axioms ForestExteriorGap68.three_leaf_ratio
#print axioms ForestExteriorGap68.four_leaf_gap
#print axioms ForestExteriorGap68.three_leaf_rank_three
#print axioms ForestExteriorGap68.high_minimum_impossible
#print axioms ForestExteriorGap68.ramified_fork_power
