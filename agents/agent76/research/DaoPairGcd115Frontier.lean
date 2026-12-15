import Lean

namespace DaoPairGcd115Frontier

-- The Jacobian lcm budget and the nonexternal primewise cost estimate
-- leave an explicit degree budget for simple external pair-sum factors.
theorem external_simple_budget (g sigma overlap E D n external : Int)
    (hJac : 4*D - 3*n + 6 <= g + sigma + 2*overlap)
    (hLocal : g + sigma + 2*overlap <= 2*E + external) :
    4*D - 3*n + 6 - 2*E <= external := by omega

-- In the residual pairwise-coprime common-septic lane, d_i=7, e_i=4,
-- D_0=28, n=25, E_0=16. Any hypothetical full syzygy therefore
-- needs at least 11 units of degree among external simple pair-sum factors.
theorem septic_pairwise_coprime_frontier (g sigma overlap external : Int)
    (hJac : 43 <= g + sigma + 2*overlap)
    (hLocal : g + sigma + 2*overlap <= 32 + external) :
    11 <= external := by omega

-- Primewise common multiplicity of F_i=L_i B_i^3 and F_j=L_j B_j^3
-- is bounded by the sum of the two L-multiplicities when B_i,B_j are coprime.
theorem pairwise_common_valuation_le (ai aj li lj : Nat)
    (hcoprime : ai = 0 \∨ aj = 0) :
    min (li + 3*ai) (lj + 3*aj) <= li + lj := by
  rcases hcoprime with hai | haj
  · subst ai
    simp
    omega
  · subst aj
    simp
    omega

-- Summing the primewise inequality gives deg gcd(F_i,F_j)<=deg(L_i)+deg(L_j)=8.
theorem pairwise_common_gcd_degree_le_eight (g : Nat)
    (h : g <= 4+4) : g <= 8 := by omega

-- If only B_1 has positive order at a prime, the six pairwise minima
-- of the four F_i orders are at most twice the sum of the three other L orders.
theorem one_B_positive_pairwise_minima_le_twice_sum
    (a l1 l2 l3 l4 : Nat) :
    min (l1+3*a) l2 + min (l1+3*a) l3 + min (l1+3*a) l4
      + min l2 l3 + min l2 l4 + min l3 l4
      <= 2*(l2+l3+l4) := by
  have h1 : min (l1+3*a) l2 <= l2 := Nat.min_le_right _ _
  have h2 : min (l1+3*a) l3 <= l3 := Nat.min_le_right _ _
  have h3 : min (l1+3*a) l4 <= l4 := Nat.min_le_right _ _
  have h4 : min l2 l3 + min l2 l4 + min l3 l4 <= l2+l3+l4 := by
    have h := six_pairwise_minima_le_sum l2 l3 l4 0 (Or.inr (Or.inr (Or.inr rfl)))
    simpa using h
  omega

-- In the pairwise-coprime B_i lane, each prime in the common gcd G
-- divides at most one B_i, hence its G-multiplicity is counted in at
-- least three of the quartics L_i. Since sum deg(L_i)=16, 3*deg(G)<=16.
theorem pairwise_coprime_common_gcd_degree_le_five (g : Nat)
    (h : 3*g <= 16) : g <= 5 := by omega

theorem reduced_pair_sum_degree_at_least_twenty (g : Nat)
    (hg : g <= 5) : 20 <= 25-g := by omega

-- If 3A_i+M_i=3A_j+M_j on a degree-c curve, with deg(A_i)=deg(A_j)=7c
-- and deg(M_i)=deg(M_j)=4c, the positive part of A_i-A_j has degree
-- at most 4c/3. Hence the common-zero divisor has degree at least 17c/3.
theorem common_zero_degree_lower (c common excess : Nat)
    (hdecomp : common + excess = 7*c)
    (hexcess : 3*excess <= 4*c) :
    17*c <= 3*common := by omega

-- At a point of the normalization of an external component, basepoint
-- freeness of four B_i implies at least one of their vanishing orders is 0.
-- The six pairwise minima are then bounded by the sum of all four orders.
theorem six_pairwise_minima_le_sum (a b c d : Nat)
    (hzero : a = 0 \∨ b = 0 \∨ c = 0 \∨ d = 0) :
    min a b + min a c + min a d + min b c + min b d + min c d
      <= a + b + c + d := by
  rcases hzero with ha | hb | hc | hd
  · subst a
    simp
    omega
  · subst b
    simp
    omega
  · subst c
    simp
    omega
  · subst d
    simp
    omega

-- Six divisor lower bounds 3*d_ij >= 17*c sum to 34*c, contradicting
-- the basepoint-free upper bound 28*c for any positive-degree component.
theorem six_common_divisor_bounds_contradict (c d1 d2 d3 d4 d5 d6 : Nat)
    (hc : 0 < c)
    (h1 : 17*c <= 3*d1) (h2 : 17*c <= 3*d2)
    (h3 : 17*c <= 3*d3) (h4 : 17*c <= 3*d4)
    (h5 : 17*c <= 3*d5) (h6 : 17*c <= 3*d6)
    (hupper : d1+d2+d3+d4+d5+d6 <= 28*c) : False := by
  omega

#print axioms external_simple_budget
#print axioms septic_pairwise_coprime_frontier
#print axioms six_pairwise_minima_le_sum
#print axioms six_common_divisor_bounds_contradict
end DaoPairGcd115Frontier
