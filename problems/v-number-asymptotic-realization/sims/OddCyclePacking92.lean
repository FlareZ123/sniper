import Std
namespace OddCyclePacking92
theorem odd_cycle_cost (l r : Nat) (hl : l = 2*r+1) (h3 : 3 <= l)
    (h5 : Not (l = 5)) : r+1 <= 2*(l/3) := by
  rcases Nat.lt_or_gt_of_ne h5 with h | h <;> omega
theorem edge_antineighborhood (l : Nat) (h3 : 3 <= l) :
    (l-3)/3 + 1 = l/3 := by omega
theorem ordinary_packing_bound (cost weight sigma : Nat)
    (hc : cost <= 2*weight) (hs : weight <= sigma+1) : cost <= 2*sigma+2 := by omega
theorem five_only (p sigma : Nat) (hp : 2 <= p)
    (hs : 2*p <= sigma+2) : 3*p <= 2*sigma+2 := by omega
theorem loop_bound (cost weight sigma : Nat) (hc : cost+1 <= 2*weight)
    (hs : weight <= sigma+1) : cost <= 2*sigma+1 := by omega
theorem intercept_bound (gamma b d : Nat) (hg : gamma=b+1)
    (h : gamma <= 2*d+2) : b <= 2*d+1 := by omega
#print axioms odd_cycle_cost
#print axioms edge_antineighborhood
#print axioms ordinary_packing_bound
#print axioms five_only
#print axioms loop_bound
#print axioms intercept_bound
end OddCyclePacking92
