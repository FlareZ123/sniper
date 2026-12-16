import Std
namespace PairCouplingAgent6
def overlap (l a b : Nat) : Nat := if a + b <= l then 0 else a + b - l
theorem entering_slack_pays_overlap (s l a b : Nat) (h_enter : a <= s)
    (h_exit : 2 * a + b <= s + l) : a + overlap l a b <= s := by
  by_cases h : a + b <= l
  · simp [overlap, h]
    omega
  · simp [overlap, h]
    omega
theorem pair_local_prefix (s a u A B h : Nat) (h_A : A <= a)
    (h_AB : A + B <= u + h) (h_slack : a + h <= s) :
    2 * A + B <= s + u := by omega
theorem pair_local_prefix_from_endpoints (s l a b u A B : Nat)
    (h_A : A <= a) (h_AB : A + B <= u + overlap l a b)
    (h_enter : a <= s) (h_exit : 2 * a + b <= s + l) :
    2 * A + B <= s + u := by
  apply pair_local_prefix s a u A B (overlap l a b) h_A h_AB
  exact entering_slack_pays_overlap s l a b h_enter h_exit
#print axioms entering_slack_pays_overlap
#print axioms pair_local_prefix
#print axioms pair_local_prefix_from_endpoints
end PairCouplingAgent6
