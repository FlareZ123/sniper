import Std
namespace FactorCritical92
theorem deletion_cost (d c a p t : Nat) (hd : d = 2*t+c) :
    d + a + 2*p - (t+a+p) = t+c+p := by omega
theorem deletion_nonincrease (d c a p t : Nat) (hd : d = 2*t+c) :
    d-t <= d + a + 2*p - (t+a+p) := by omega
theorem deletion_exact_cost (d c t : Nat) (hd : d = 2*t+c) :
    2*(d-t) = d+c := by omega
theorem witness_onset (d c t cost : Nat) (hd : d = 2*t+c)
    (hc : 1 <= c) (hcost : cost = d-t) :
    t+1 <= cost /\ d <= 2*cost-1 /\ d-(t+1) = cost-1 := by omega
theorem small_component (s m : Nat) (hs : s = 2*m+1) (hg : 5 <= s) :
    3 <= m+1 := by omega
theorem cost_three (m other : Nat) (hm : 2 <= m) (h : m+1+other <= 3) :
    m=2 /\ other=0 := by omega
theorem singleton_cost (d c t : Nat) (hd : d=c) (hm : d=2*t+c) :
    t=0 /\ d-t=c := by omega
theorem finite_power_cutoff (j deg b : Nat) (hj : 1 <= j)
    (hd : 2*j <= deg+1) (hb : b+1 < j) :
    b < deg-j := by omega
#print axioms deletion_cost
#print axioms deletion_nonincrease
#print axioms deletion_exact_cost
#print axioms witness_onset
#print axioms small_component
#print axioms cost_three
#print axioms singleton_cost
#print axioms finite_power_cutoff
end FactorCritical92
