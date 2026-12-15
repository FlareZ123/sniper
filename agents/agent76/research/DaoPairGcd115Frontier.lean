import Lean

namespace DaoPairGcd115Frontier

-- The Jacobian lcm budget and a strict nonexternal primewise cost estimate
-- leave an explicit degree budget for simple external pair-sum factors.
theorem external_simple_budget (g sigma overlap E D n external : Int)
    (hJac : 4*D - 3*n + 6 <= g + sigma + 2*overlap)
    (hLocal : g + sigma + 2*overlap <= 2*E - 2 + external) :
    4*D - 3*n + 6 - 2*E + 2 <= external := by omega

-- In the residual pairwise-coprime common-septic lane, d_i=7, e_i=4,
-- D_0=28, n=25, E_0=16. Any hypothetical full syzygy therefore
-- needs at least 13 units of degree among external simple pair-sum factors.
theorem septic_pairwise_coprime_frontier (g sigma overlap external : Int)
    (hJac : 43 <= g + sigma + 2*overlap)
    (hLocal : g + sigma + 2*overlap <= 30 + external) :
    13 <= external := by omega

#print axioms external_simple_budget
#print axioms septic_pairwise_coprime_frontier
end DaoPairGcd115Frontier
