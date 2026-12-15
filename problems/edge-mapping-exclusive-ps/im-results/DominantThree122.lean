import Std.Tactic

/- Arithmetic only. The actual host/paired-graph and zero-membership
   hypotheses are proved in agent122-three-site-dominant.md. -/
namespace DominantThree122

theorem weighted_charge (K Q B L n S H : Int)
    (hz : 14 * L <= 10 * K - 2 * Q + 24 * B)
    (ht : n + 2 * S - L + H <= Q - 2 * B) :
    7 * (n + 2 * S + H) <= 6 * Q + 5 * K - 2 * B := by
  omega

theorem dominant_row (K Q B n S H q : Int)
    (hcharge : 7 * (n + 2 * S + H) <= 6 * Q + 5 * K - 2 * B)
    (hnq : n >= q - 2) (hns : n >= S) :
    15 * S + 7 * H + 2 * B <= 6 * (Q - q) + 5 * K + 12 := by
  omega

theorem dominant_deficit (K Q B S H q k : Int)
    (hdom : 15 * S + 7 * H + 2 * B <= 6 * (Q - q) + 5 * K + 12)
    (hs : S >= K - 1) (hq : Q - q <= 4 * (K - k)) :
    10 * k <= 14 * (K - k) + 27 - 7 * H - 2 * B := by
  omega

theorem two_small_row_bound (K r s S H B : Int)
    (hr : r <= 4) (hs : s <= 4) (hS : S >= K - 1)
    (hH : H >= 0) (hB : B >= 0)
    (hdom : 15 * S + 7 * H + 2 * B <= 6 * (r + s) + 5 * K + 12) :
    K <= 7 := by
  omega

theorem small_row_one_group (K k q h : Int)
    (hK : K <= 7) (hk : k <= K - 2) (hq : q <= 4)
    (hh : h >= 1) (heq : 5 * h = q + k) : h = 1 := by
  omega

def minPaths (q odd : Int) : Int :=
  if q = 4 then 1 + odd else if q = 3 then 1 else 0

theorem two_small_cliques_impossible (K r s S H B oi oj ok : Int)
    (hK : K >= 5) (hr : 1 <= r ∧ r <= 4) (hs : 1 <= s ∧ s <= 4)
    (hdef : K >= (5-r)+(5-s)+1)
    (hB : B >= 0)
    (hio : 0 <= oi ∧ oi <= 1) (hjo : 0 <= oj ∧ oj <= 1)
    (hko : 0 <= ok ∧ ok <= 1)
    (hOdd : S + oi + oj + ok >= K + 2)
    (hH : H >= minPaths r oi + minPaths s oj)
    (hdom : 15*S+7*H+2*B <= 6*(r+s)+5*K+12) : False := by
  have hr' : r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 := by omega
  have hs' : s = 1 ∨ s = 2 ∨ s = 3 ∨ s = 4 := by omega
  rcases hr' with h|h|h|h <;> rcases hs' with j|j|j|j <;>
    subst r <;> subst s <;> simp [minPaths] at hH <;> omega

#print axioms weighted_charge
#print axioms dominant_row
#print axioms dominant_deficit
#print axioms two_small_row_bound
#print axioms small_row_one_group
#print axioms two_small_cliques_impossible

end DominantThree122
