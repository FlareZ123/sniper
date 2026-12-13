import Std

namespace OddProtectedReserve76

-- Saturation survives addition (the unweighted and already-scaled terms).
theorem sat_add (a b x y T : Nat)
    (ha : min a T <= x) (hb : min b T <= y) :
    min (a+b) T <= x+y := by
  simp only [Nat.min_def] at *
  split at ha <;> split at hb <;> split <;> omega

-- A threshold after spending the residue d. The old threshold pays both.
theorem sat_spend (a x T U d : Nat)
    (h : min a U <= x) (hU : T+d <= U) :
    min (a-d) T <= x-d := by
  simp only [Nat.min_def] at *
  split at h <;> split <;> omega

-- Taking the minimum of the low-mass bound and the remaining unprotected
-- capacity preserves a smaller saturation threshold.
theorem sat_cap (a x R C T : Nat)
    (hx : min a T <= x) (hc : min R T <= C) :
    min (min a R) T <= min x C := by
  simp only [Nat.min_def] at *
  split at hx <;> split at hc <;> split <;> split <;> omega

-- Backward threshold recurrence uses a ceiling when traversing an a-edge.
theorem ceil_half (u v : Nat) (h : (u+1)/2 <= v) : u <= 2*v := by omega

-- A positive demand needs at most one more normalized low-mass unit.
theorem uniform_spend (M s d : Nat) (hd : d < s) :
    M*s+d <= (M+1)*s := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

-- Rank protection costs strictly less than two units of top weight.
-- At least M units of top weight remain available at lower ranks.
theorem guard_capacity (R P M s : Nat)
    (hR : (M+2)*s <= R) (hP : P <= 2*s) : M*s <= R-P := by
  rw [Nat.add_mul] at hR
  omega

-- The sharp-family obstruction: needing h-1 coins of weight two leaves
-- no possibility of a higher-weight free coin in total mass 2h.
theorem sharp_rank_one (h c v : Nat)
    (hc : h-1 <= c) (hv : 4 <= v) (hm : 2*c+v <= 2*h) : False := by omega

-- With positive residual, an actual free word of rank a has weight <= R.
theorem scalar_ancestor (R a d j : Nat)
    (h : j <= a+d) (hR : 2^a <= R) : 2^(j-d) <= R := by
  have h1 : j-d <= a := by omega
  exact Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2) h1) hR

-- The small explicit counterexample's last three demands consume three
-- low coins, and any rank >=3 coin at the head costs at least eight.
theorem small_barrier (c v : Nat)
    (hc : 3 <= c) (hv : 8 <= v) (hm : 4*c+v <= 16) : False := by omega

#print axioms sat_add
#print axioms sat_spend
#print axioms sat_cap
#print axioms ceil_half
#print axioms uniform_spend
#print axioms guard_capacity
#print axioms sharp_rank_one
#print axioms scalar_ancestor
#print axioms small_barrier
end OddProtectedReserve76
