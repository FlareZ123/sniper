import Std

namespace C6FarHubPaths121

/-- In the charged-component identity, q=2(k-1)-b+3r-p. The structural
    inputs are k>=b (at least one mark attachment per B vertex) and p<=k
    (at most one charged leaf per attachment). -/
theorem cyclic_budget_lower (b k p r q : Int)
    (hkb : b <= k) (hpk : p <= k) (hr : 2 <= r)
    (heq : q + p + b + 2 = 2*k + 3*r) : r+1 <= q := by omega

/-- A unicyclic connector at the extremal q=1 budget has exactly one port
    and one charge per B vertex. -/
theorem unicyclic_unit_budget (b k p q : Int)
    (hkb : b <= k) (hpk : p <= k)
    (heq : q + p + b + 2 = 2*k + 3)
    (hq : q = 1) : k=b ∧ p=b := by omega

/-- At q=2, a unicyclic connector has precisely one unit of slack, either
    one uncharged port at k=b, or one extra port with all ports charged. -/
theorem unicyclic_two_budget (b k p q : Int)
    (hkb : b <= k) (hpk : p <= k)
    (heq : q + p + b + 2 = 2*k + 3)
    (hq : q = 2) :
    (k=b ∧ p=b-1) ∨ (k=b+1 ∧ p=k) := by omega

/-- For a peripheral exceptional component, d=R+Q-f-1. With f<=2,
    negativity forces the tiny cycle/budget frontier. -/
theorem peripheral_negative_frontier (R Q f d : Int)
    (hf : f <= 2) (heq : d=R+Q-f-1) (hd : d < 0) : R+Q <= 2 := by omega

/-- If the incidence graph is acyclic, a peripheral negative component with
    two far vertices needs total piece cost at most two. -/
theorem peripheral_tree_budget (Q f d : Int)
    (hf : f=2) (heq : d=Q-f-1) (hd : d<0) : Q<=2 := by omega

/-- The A85 principal exceptional charge leaves one unit below D>=2
    when rho=1 and f=2. -/
theorem principal_gap (rho f d : Int)
    (hr : rho=1) (hf : f=2) (hlo : d >= rho-f+4) : d>=3 := by omega

/-- If the incidence graph carries a cycle, negativity with f<=2 leaves
    only the three tiny incidence-cycle budgets. -/
theorem peripheral_incidence_cycle_frontier (R Q f d : Int)
    (hR : 1<=R) (hQ : 0<=Q) (hf : f<=2)
    (heq : d=R+Q-f-1) (hd : d<0) :
    (R=1 ∧ Q<=1) ∨ (R=2 ∧ Q=0) := by omega

/-- The improved cyclic-connector charge clears peripheral rank two. -/
theorem peripheral_rank_two_cleared (rho f Q d : Int)
    (hr : rho=2) (hf : f<=2) (hQ : rho+1<=Q)
    (heq : d=Q-f-1) : 0<=d := by omega

/-- With one cycle and one far vertex, the strengthened connector charge
    gives nonnegative incremental defect. -/
theorem peripheral_rank_one_one_far (rho f Q d : Int)
    (hr : rho=1) (hf : f=1) (hQ : rho+1<=Q)
    (heq : d=Q-f-1) : 0<=d := by omega

/-- The remaining connector-cycle boundary is rho=1,f=2,Q=2,d=-1. -/
theorem peripheral_connector_rank_one_last_case (rho f Q d : Int)
    (hr : rho=1) (hf : f=2) (hQ : rho+1<=Q)
    (hQ2 : Q<=2) (heq : d=Q-f-1) : Q=2 ∧ d = -1 := by omega

end C6FarHubPaths121

#print axioms C6FarHubPaths121.cyclic_budget_lower
#print axioms C6FarHubPaths121.unicyclic_unit_budget
#print axioms C6FarHubPaths121.unicyclic_two_budget
#print axioms C6FarHubPaths121.peripheral_negative_frontier
#print axioms C6FarHubPaths121.peripheral_tree_budget
#print axioms C6FarHubPaths121.principal_gap
#print axioms C6FarHubPaths121.peripheral_incidence_cycle_frontier
#print axioms C6FarHubPaths121.peripheral_rank_two_cleared
#print axioms C6FarHubPaths121.peripheral_rank_one_one_far
#print axioms C6FarHubPaths121.peripheral_connector_rank_one_last_case
