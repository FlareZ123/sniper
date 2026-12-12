import Lean

/-! Rank/exponent bridge for the deterministic marked-forest theorem.
The graph/quotient construction and EHL theorem are proved/cited in prose. -/
namespace ForestMarked114

theorem quotient_rank_bridge (n a k h r : Nat)
    (ha : a ≤ n) (hh : h ≤ n-a) (hk : h ≤ k)
    (hn : k ≤ n) (hq : r + k = a + h) :
    n - a - h = n - k - r := by omega

theorem exact_exponents (n N a k h r R c0 c1 : Nat)
    (hN : N + c0 + c1 = n) (hR : R + k = N + c1)
    (hr : r + k = a + h) (hra : r ≤ a) (hrr : r ≤ R)
    (hn : a ≤ N) (hh : h ≤ k) (hc : c1 ≤ h)
    (hsub : a-r ≤ N-R) :
    n-a-h = c0+(R-r) ∧ h = c1+(N-R-(a-r)) := by omega

theorem random_mark_factor (N a k r : Nat)
    (hN : a ≤ N) (hr : a ≤ r) (hk : r ≤ a+k)
    (hnull : a+k-r ≤ N) :
    (N-(a+k-r))+k = N+(r-a) := by omega

theorem anchor_pair_identity (s wu wv : Int) :
    s*(1-wu*wv) = s*(1-wu)+s*(1-wv)-s*(1-wu)*(1-wv) := by grind

#print axioms quotient_rank_bridge
#print axioms exact_exponents
#print axioms random_mark_factor
#print axioms anchor_pair_identity
end ForestMarked114
