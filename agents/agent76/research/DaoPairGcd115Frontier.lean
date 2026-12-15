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

-- Bezout: a simple external factor of degree c contributes a common-zero
-- divisor of degree at least 17c/3 to a pair of coprime degree-seven forms.
-- Their total intersection is 49, hence c <= 8.
theorem external_factor_degree_bound (c : Int)
    (hc : 0 <= c) (hBezout : 17*c <= 147) : c <= 8 := by omega

-- Since no external factor can occur in two pair sums, the degree-weighted
-- total is the sum of degrees of distinct components. If every component
-- has degree at most eight, total degree at least eleven requires two.
theorem at_least_two_external_components (count total : Int)
    (hc : 0 <= count) (htotal : 11 <= total)
    (hmax : total <= 8*count) : 2 <= count := by omega

#print axioms external_simple_budget
#print axioms septic_pairwise_coprime_frontier
#print axioms external_factor_degree_bound
#print axioms at_least_two_external_components
end DaoPairGcd115Frontier
