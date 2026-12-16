import Std

namespace C6FarHubPaths121

/-- In the charged-component identity, q=2(k-1)-b+3r-p. -/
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
    negativity bounds the total cycle/piece budget. -/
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

/-- If f=2, p=0, b>=2, k>=b and r>=1, then q=2(k-1)-b+3r>=3. -/
theorem two_far_cyclic_connector_cost (b k r q : Int)
    (hb : 2<=b) (hkb : b<=k) (hr : 1<=r)
    (heq : q + b + 2 = 2*k + 3*r) : 3<=q := by omega

/-- A cyclic connector of cost at least three is incompatible with a
    negative-defect f=2 peripheral component. -/
theorem two_far_cyclic_connector_impossible (R Q q : Int)
    (hR : 0<=R) (hQ : 0<=Q) (hqQ : q<=Q) (hq : 3<=q)
    (hneg : R+Q-3<0) : False := by omega

/-- For f=1, negativity and a cyclic connector force the unique arithmetic
    equality r=q=1 and no other residual cost. -/
theorem one_far_cyclic_budget (R Q r q : Int)
    (hR : 0<=R) (hQ : 0<=Q) (hr : 1<=r) (hq : r<=q)
    (hneg : R+Q-2<0) : R=0 ∧ Q=1 ∧ r=1 ∧ q=1 := by omega

/-- If all connector components are trees, the remaining negative
    incidence-cycle budgets for f=1 are exact. -/
theorem one_far_incidence_cycle_frontier (R Q : Int)
    (hR : 1<=R) (hQ : 0<=Q) (hneg : R+Q-2<0) : R=1 ∧ Q=0 := by omega

/-- If all connector components are trees, the remaining negative
    incidence-cycle budgets for f=2 are exact. -/
theorem two_far_incidence_cycle_frontier (R Q : Int)
    (hR : 1<=R) (hQ : 0<=Q) (hneg : R+Q-3<0) :
    (R=1 ∧ Q<=1) ∨ (R=2 ∧ Q=0) := by omega

/-- For f=2 and a zero-cost tree connector, b>=1 and k>=b force b=k=2. -/
theorem two_far_zero_connector_budget (b k : Int)
    (hb : 1<=b) (hkb : b<=k)
    (heq : 2*(k-1)-b=0) : b=2 ∧ k=2 := by omega

/-- For f=2, a q=1 tree connector has only the (b,k)=(1,2) or (3,3)
    possibilities when p=0. -/
theorem two_far_unit_connector_budget (b k : Int)
    (hb : 1<=b) (hkb : b<=k)
    (heq : 2*(k-1)-b=1) :
    (b=1 ∧ k=2) ∨ (b=3 ∧ k=3) := by omega

/-- A nontrivial zero-cost marked group has two marks, one edge, and one
    leaf at each mark. -/
theorem zero_cost_marked_group (m e p : Int)
    (hm : 2<=m) (hconn : m-1<=e) (hp : p<=m)
    (heq : 2*e-p=0) : m=2 ∧ e=1 ∧ p=2 := by omega

end C6FarHubPaths121

#print axioms C6FarHubPaths121.cyclic_budget_lower
#print axioms C6FarHubPaths121.unicyclic_unit_budget
#print axioms C6FarHubPaths121.unicyclic_two_budget
#print axioms C6FarHubPaths121.peripheral_negative_frontier
#print axioms C6FarHubPaths121.peripheral_tree_budget
#print axioms C6FarHubPaths121.principal_gap
#print axioms C6FarHubPaths121.two_far_cyclic_connector_cost
#print axioms C6FarHubPaths121.two_far_cyclic_connector_impossible
#print axioms C6FarHubPaths121.one_far_cyclic_budget
#print axioms C6FarHubPaths121.one_far_incidence_cycle_frontier
#print axioms C6FarHubPaths121.two_far_incidence_cycle_frontier
#print axioms C6FarHubPaths121.two_far_zero_connector_budget
#print axioms C6FarHubPaths121.two_far_unit_connector_budget
#print axioms C6FarHubPaths121.zero_cost_marked_group
