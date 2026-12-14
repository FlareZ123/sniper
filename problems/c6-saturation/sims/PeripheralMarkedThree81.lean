import Lean
namespace PeripheralMarkedThree81
theorem active_far_lower (fa f0 rho em : Nat)
    (hneg : rho+3+em <= fa+f0) (hlinks : f0 <= em+1) : rho+2 <= fa := by omega
theorem active_far_lower_zero (fa f0 rho : Nat)
    (hneg : rho+3 <= fa+f0) (hlinks : f0 <= 2) : rho+1 <= fa := by omega
theorem old_marked_subgraph_budget (m0 v0 s0 v1 s1 m p q : Nat)
    (hm : m0+v1 <= m) (hp : p+s0+s1 <= v0+v1)
    (hq : q+p = 2*m) : 2*m0+s0+s1 <= q+v0 := by omega
theorem leafless_required_group (v m p s q : Nat)
    (hv : 2 <= v) (hm : v <= m+1) (hp : p+s <= v)
    (hq : q+p = 2*m) : s <= q := by omega
theorem rank_cost_exclusion (rho lb ej em q f : Nat)
    (hr : lb <= rho) (he : q <= em) (hneg : rho+ej+em <= f) : lb+ej+q <= f := by omega
theorem connector_total_bound (E h z p : Nat)
    (hE : E = 3) (hh : h <= E) (hz : 2*z <= h) (hp : p <= E+3) : z <= 1 /\ p <= 6 := by omega
end PeripheralMarkedThree81
#print axioms PeripheralMarkedThree81.active_far_lower
#print axioms PeripheralMarkedThree81.active_far_lower_zero
#print axioms PeripheralMarkedThree81.old_marked_subgraph_budget
#print axioms PeripheralMarkedThree81.leafless_required_group
#print axioms PeripheralMarkedThree81.rank_cost_exclusion
#print axioms PeripheralMarkedThree81.connector_total_bound
