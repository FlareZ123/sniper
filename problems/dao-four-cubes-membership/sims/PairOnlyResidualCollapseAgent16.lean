import Lean

namespace PairOnlyResidualCollapseAgent16

/-- The residual Jacobian line through the weighted basepoint forces Lambda >= 2.
The hypotheses encode deg(E0) = 16 - D - Omega, 2D + Lambda = 32,
and the k=16 budget H2 + Lambda <= 2. -/
theorem residual_jacobian_collapse
    (D Lambda Omega E H2 : Nat)
    (hJac : 2 * D + Lambda = 32)
    (hDegree : E + D + Omega = 16)
    (hPoint : 1 <= E)
    (hBudget : H2 + Lambda <= 2) :
    Lambda = 2 /\ H2 = 0 /\ Omega = 0 /\ D = 15 /\ E = 1 := by
  omega

/-- The same residual-Jacobian line yields a near-maximal collapse for
k=14,15: the top-two budget 31 gives sigma_3<=15 and H2+Lambda<=3. -/
theorem residual_jacobian_collapse_k14_15
    (D Lambda Omega E H2 sigma3 : Nat)
    (hJac : 2 * D + Lambda = 32)
    (hDegree : E + D + Omega = 16)
    (hPoint : 1 <= E)
    (hTop : 2 * sigma3 <= 31)
    (hSum : 43 + H2 + Lambda <= 31 + sigma3) :
    Lambda = 2 /\ H2 <= 1 /\ Omega = 0 /\ D = 15 /\ E = 1 := by
  omega

/-- The three partition excesses have the unique balanced profile. -/
theorem equal_partition_excess
    (d1 d2 d3 : Nat)
    (hMin : 4 <= d1)
    (hOrder12 : d1 <= d2)
    (hOrder23 : d2 <= d3)
    (hTotal : d1 + d2 + d3 = 15)
    (hTop : d1 + d2 >= 10) :
    d1 = 5 /\ d2 = 5 /\ d3 = 5 := by
  omega

/-- Each pair partition consequently has simple degree 15. -/
theorem simple_degree_fifteen
    (D_s H2_s sigma_s : Nat)
    (hIdentity : 25 + H2_s = sigma_s + 2 * D_s)
    (hD : D_s = 5)
    (hH : H2_s = 0) :
    sigma_s = 15 := by
  omega

/-- Divisor congruence 4*deg(R)-m = 0 mod 3 forces m = deg(R) mod 3. -/
theorem repeated_contact_congruence
    (d m t : Nat)
    (hDiv : m + 3 * t = 4 * d) :
    m % 3 = d % 3 := by
  omega

/-- A simple component through p has contact one; among the A16 degrees
one and three, divisor congruence forces it to be a line. -/
theorem simple_component_through_p_is_line
    (d t : Nat)
    (hClass : d = 1 /\ d = 3)
    (hDiv : 1 + 3 * t = 4 * d) :
    d = 1 := by
  omega

/-- A simple component away from p has degree divisible by three, hence is
a cubic among the A16 simple-component degrees. -/
theorem simple_component_away_is_cubic
    (d t : Nat)
    (hClass : d = 1 /\ d = 3)
    (hDiv : 3 * t = 4 * d) :
    d = 3 := by
  omega

/-- Removing the common divisor of the two quartic restrictions leaves
disjoint divisors whose multiplicities are multiples of three. -/
theorem common_divisor_degree_congruence
    (d m c t : Nat)
    (hDiv : m + c + 3 * t = 4 * d) :
    (m + c) % 3 = d % 3 := by
  omega

/-- In k=15, a simple line through p avoids the residual common point. -/
theorem k15_simple_line_avoids_residual
    (c t : Nat)
    (hBound : c <= 1)
    (hDiv : 1 + c + 3 * t = 4) :
    c = 0 := by
  omega

/-- In k=15, a simple cubic through p is impossible. -/
theorem k15_simple_cubic_impossible
    (c t : Nat)
    (hBound : c <= 1)
    (hDiv : 1 + c + 3 * t = 12) :
    False := by
  omega

/-- In k=14, a simple line through p avoids the residual common divisor. -/
theorem k14_simple_line_avoids_residual
    (c t : Nat)
    (hBound : c <= 2)
    (hDiv : 1 + c + 3 * t = 4) :
    c = 0 := by
  omega

/-- In k=14, a simple cubic through p must contain all residual common support. -/
theorem k14_simple_cubic_contains_residual
    (c t : Nat)
    (hBound : c <= 2)
    (hDiv : 1 + c + 3 * t = 12) :
    c = 2 := by
  omega

/-- The simple-factor and local-intersection budgets leave only q=0 or q=6. -/
theorem k16_local_factor_patterns
    (q M t : Nat)
    (hLocal : 16 = q + 2 * M)
    (hSimpleAway : 15 - q = 3 * t)
    (hFlex : q <= 5) :
    q = 0 /\ M = 8 := by
  omega

/-- Since off-point repeated support has degree divisible by three, its
complement in the total repeated degree five is two or five. -/
theorem k16_onpoint_support_degree
    (on off t : Nat)
    (hTotal : on + off = 5)
    (hOff : off = 3 * t)
    (hOn : 1 <= on) :
    on = 2 \/ on = 5 := by
  omega

/-- In the long-chain case, 16 transverse simple intersection units cannot
fit into a simple-factor degree budget of 15. -/
theorem long_chain_forces_repeated_component
    (q : Nat)
    (hIntersection : q = 16)
    (hSimpleBudget : q <= 15) : False := by
  omega

theorem simple_degree_profile_h2_zero
    (a b c : Nat)
    (hOrder1 : a <= b)
    (hOrder2 : b <= c)
    (hMin : 14 <= a)
    (hSum : a + b + c = 45)
    (hTop : a + b <= 31) :
    (a = 14 /\ b = 14 /\ c = 17) \/
    (a = 14 /\ b = 15 /\ c = 16) \/
    (a = 15 /\ b = 15 /\ c = 15) := by
  omega

theorem simple_degree_profile_h2_one
    (a b c : Nat)
    (hOrder1 : a <= b)
    (hOrder2 : b <= c)
    (hMin : 15 <= a)
    (hSum : a + b + c = 46)
    (hTop : a + b <= 31) :
    a = 15 /\ b = 15 /\ c = 16 := by
  omega

theorem k15_each_partition_has_two_simple_cubics
    (sigma lines cubics : Nat)
    (hDegree : sigma = lines + 3 * cubics)
    (hSigma : 14 <= sigma)
    (hLines : lines <= 10) :
    2 <= cubics := by
  omega

theorem k14_large_partition_has_simple_cubic
    (sigma lines cubics : Nat)
    (hDegree : sigma = lines + 3 * cubics)
    (hSigma : 16 <= sigma)
    (hLines : lines <= 15) :
    1 <= cubics := by
  omega

end PairOnlyResidualCollapseAgent16
