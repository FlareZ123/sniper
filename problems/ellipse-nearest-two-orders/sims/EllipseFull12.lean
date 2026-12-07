import Std
namespace EllipseFull12
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem hexagon_alternating_impossible
    (d01 d02 d03 d04 d05 d12 d13 d14 d15 d23 d24 d25 d34 d35 d45 : Int)
    (h0123a : d01 + d23 < d02 + d13)
    (h0123b : d03 + d12 < d02 + d13)
    (h0124a : d01 + d24 < d02 + d14)
    (h0124b : d04 + d12 < d02 + d14)
    (h0125a : d01 + d25 < d02 + d15)
    (h0125b : d05 + d12 < d02 + d15)
    (h0134a : d01 + d34 < d03 + d14)
    (h0134b : d04 + d13 < d03 + d14)
    (h0135a : d01 + d35 < d03 + d15)
    (h0135b : d05 + d13 < d03 + d15)
    (h0145a : d01 + d45 < d04 + d15)
    (h0145b : d05 + d14 < d04 + d15)
    (h0234a : d02 + d34 < d03 + d24)
    (h0234b : d04 + d23 < d03 + d24)
    (h0235a : d02 + d35 < d03 + d25)
    (h0235b : d05 + d23 < d03 + d25)
    (h0245a : d02 + d45 < d04 + d25)
    (h0245b : d05 + d24 < d04 + d25)
    (h0345a : d03 + d45 < d04 + d35)
    (h0345b : d05 + d34 < d04 + d35)
    (h1234a : d12 + d34 < d13 + d24)
    (h1234b : d14 + d23 < d13 + d24)
    (h1235a : d12 + d35 < d13 + d25)
    (h1235b : d15 + d23 < d13 + d25)
    (h1245a : d12 + d45 < d14 + d25)
    (h1245b : d15 + d24 < d14 + d25)
    (h1345a : d13 + d45 < d14 + d35)
    (h1345b : d15 + d34 < d14 + d35)
    (h2345a : d23 + d45 < d24 + d35)
    (h2345b : d25 + d34 < d24 + d35)
    (v0 : d02 ≤ d05 ∨ d03 ≤ d05 ∨ d04 ≤ d05)
    (v1 : d13 ≤ d12 ∨ d14 ≤ d12 ∨ d15 ≤ d12)
    (v2 : d02 ≤ d12 ∨ d24 ≤ d12 ∨ d25 ≤ d12)
    (v3 : d03 ≤ d34 ∨ d13 ≤ d34 ∨ d35 ≤ d34)
    (v4 : d04 ≤ d34 ∨ d14 ≤ d34 ∨ d24 ≤ d34)
    (v5 : d15 ≤ d05 ∨ d25 ≤ d05 ∨ d35 ≤ d05)
    : False := by
  all_goals rcases v0 with v0 | v0 | v0
  all_goals try omega
  all_goals rcases v1 with v1 | v1 | v1
  all_goals try omega
  all_goals rcases v2 with v2 | v2 | v2
  all_goals try omega
  all_goals rcases v3 with v3 | v3 | v3
  all_goals try omega
  all_goals rcases v4 with v4 | v4 | v4
  all_goals try omega
  all_goals rcases v5 with v5 | v5 | v5
  all_goals try omega

theorem pentagon_outer_impossible
    (d01 d02 d03 d04 d12 d13 d14 d23 d24 d34 : Int)
    (h0123a : d01 + d23 < d02 + d13)
    (h0123b : d03 + d12 < d02 + d13)
    (h0124a : d01 + d24 < d02 + d14)
    (h0124b : d04 + d12 < d02 + d14)
    (h0134a : d01 + d34 < d03 + d14)
    (h0134b : d04 + d13 < d03 + d14)
    (h0234a : d02 + d34 < d03 + d24)
    (h0234b : d04 + d23 < d03 + d24)
    (h1234a : d12 + d34 < d13 + d24)
    (h1234b : d14 + d23 < d13 + d24)
    (v0 : d03 ≤ d04) (e0 : d04 < d02)
    (v1 : d14 ≤ d12 ∨ d13 ≤ d12)
    (v2 : d24 ≤ d12 ∨ d02 ≤ d12)
    (v3 : d03 ≤ d34) (e3 : d34 < d13)
    (v4 : d14 ≤ d04 ∨ d14 ≤ d34 ∨ d24 ≤ d04 ∨ d24 ≤ d34)
    : False := by
  rcases v1 with v1 | v1 <;> rcases v2 with v2 | v2 <;> rcases v4 with v4 | v4 | v4 | v4 <;> omega

theorem pentagon_mixed_consequences
    (d01 d02 d03 d04 d12 d13 d14 d23 d24 d34 : Int)
    (h0123a : d01 + d23 < d02 + d13)
    (h0123b : d03 + d12 < d02 + d13)
    (h0124a : d01 + d24 < d02 + d14)
    (h0124b : d04 + d12 < d02 + d14)
    (h0134a : d01 + d34 < d03 + d14)
    (h0134b : d04 + d13 < d03 + d14)
    (h0234a : d02 + d34 < d03 + d24)
    (h0234b : d04 + d23 < d03 + d24)
    (h1234a : d12 + d34 < d13 + d24)
    (h1234b : d14 + d23 < d13 + d24)
    (s0 : d02 ≤ d04)
    (v1 : d13 ≤ d12) (e1 : d12 < d14)
    (s2 : d24 ≤ d12)
    (v3 : d03 ≤ d34) (e3 : d34 < d13)
    (v4 : d14 ≤ d04 ∨ d14 ≤ d34 ∨ d24 ≤ d04 ∨ d24 ≤ d34)
    : d24 ≤ d04 ∧ d02 < d24 ∧ d02 < d12 := by
  rcases v4 with v4 | v4 | v4 | v4 <;> omega

#print axioms hexagon_alternating_impossible
#print axioms pentagon_outer_impossible
#print axioms pentagon_mixed_consequences
end EllipseFull12
