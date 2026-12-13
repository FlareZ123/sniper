import Std

namespace Projection127

-- The graph-theoretic inputs are spelled out in the companion note.
-- u is the number of actual tags; w the number of untagged mutual-row slots;
-- r is the number of residual memberships; x is the number of external tags.
theorem exposed_even (u w r x : Nat) (hr : 0 < r)
    (hrow : r + x ≤ u + w) (h1 : r = 1 → 2 ≤ u) :
    2 ≤ u + w := by
  by_cases h : r = 1
  · have := h1 h; omega
  · omega

theorem odd_recipient (u w r x : Nat)
    (hu : 2 ≤ u) (hp : u % 2 = 0)
    (hrow : r + x ≤ u + w)
    (hlight : u = 2 → 4 ≤ r + x) :
    4 ≤ u + w := by
  by_cases h : u = 2
  · have := hlight h; omega
  · omega

theorem light_consumption (u w r x : Nat)
    (hu : u = 2) (hrow : r + x ≤ u + w)
    (hlight : 4 ≤ r + x) : 2 ≤ w := by omega

theorem outside_image (u w : Nat) (hp : u % 2 = 0)
    (h : 0 < u ∨ 2 ≤ w) : 2 ≤ u + w := by omega

-- The total unmatched tags are 32 - 4B, and all untagged slots sum to 4B.
-- The sum over represented saturated vertices is at least 2N+2S.
theorem projection (s n S D U B W T : Nat)
    (hslots : T + 4*B = 32) (hmut : W ≤ 4*B)
    (hsat : 2*n + 2*S + U ≤ T + W)
    (hsite : 2*D ≤ U) (hodd : 6 ≤ S + D) : n + s ≤ s + 10 := by omega

theorem projection_stronger (s n S D U B W T : Nat)
    (hslots : T + 4*B = 32) (hmut : W ≤ 4*B)
    (hsat : 2*n + 2*S + U ≤ T + W)
    (hsite : 2*D ≤ U) (hodd : 6 ≤ S + D) :
    2*(n+s) + (U-2*D) ≤ 2*s+20 := by omega

theorem four_sites (n S D U B W T : Nat)
    (hslots : T + 4*B = 32) (hmut : W ≤ 4*B)
    (hsat : 2*n + 2*S + U ≤ T + W)
    (hsite : 2*D ≤ U) (hodd : 6 ≤ S + D) : n + 4 ≤ 14 := by omega

theorem three_sites (n S D U B W T : Nat)
    (hslots : T + 4*B = 32) (hmut : W ≤ 4*B)
    (hsat : 2*n + 2*S + U ≤ T + W)
    (hsite : 2*D ≤ U) (hodd : 6 ≤ S + D) : n + 3 ≤ 13 := by omega

-- For the q=8 site at u=0 and odd t, precisely one mixed cycle.
-- qGood=8-b, its K5 capacity=5-h, h≤a, and a+b≤2.
-- The remaining pure residual cycle(s) use at least 5 residual vertices.
-- Hence all inequalities are tight: b=0,a=h=2, with a single 5-cycle.
theorem q8_cycle_tight (a b h qGood c rem : Nat)
    (hh : h ≤ a) (hab : a+b ≤ 2) (hq : qGood+b=8)
    (hc : c+h=5) (hr : rem+c=qGood) (hrem : 5 ≤ rem) :
    a=2 ∧ b=0 ∧ h=2 ∧ c=3 ∧ rem=5 := by omega

-- At a q=8 site with ≤2 holes, each positive K5 mixed cycle uses ≥3
-- residual vertices. Odd mixed-cycle count therefore forces exactly one.
theorem odd_mixed_cycle_count (m qGood : Nat)
    (hq : qGood ≤ 8) (hc : 3*m ≤ qGood) (ho : m%2=1) : m=1 := by omega

end Projection127

#print axioms Projection127.exposed_even
#print axioms Projection127.odd_recipient
#print axioms Projection127.light_consumption
#print axioms Projection127.outside_image
#print axioms Projection127.projection
#print axioms Projection127.projection_stronger
#print axioms Projection127.four_sites
#print axioms Projection127.three_sites
#print axioms Projection127.q8_cycle_tight
#print axioms Projection127.odd_mixed_cycle_count
