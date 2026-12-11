import Std

/-! Finite algebra for the simple regular permutation-block construction.
The probabilistic discrepancy, one-factorization, and greedy limit arguments
are proved in prose, not formalized by these lemmas. -/
namespace PermutationBlocks6
set_option maxHeartbeats 3000000

theorem regular_degree (m r j f q c : Rat)
    (hm : m = 2*r*j) (hq : q = 3*(j-1))
    (hf : f = 2*r*(j-1)) (hc : c = m-q) :
    m*c + 3*j*f = m^2 := by grind

theorem edge_density (m r f q w : Rat)
    (hq : 2*r*q = 3*f) (hw : r*(m-1)*w = f) :
    3*r*(m-1)*w = 2*r*q := by grind

theorem codegree_bound (m c f : Rat) (hc : c <= m) (hf : f <= m) :
    c+2*f <= 3*m := by grind

theorem sample_negative_covariance (p r : Rat)
    (hp : 0 <= p) (hpr : p <= r) :
    p*(p-1)*r <= p*p*(r-1) := by
  have h := Rat.mul_nonneg hp (show 0 <= r-p by grind)
  grind

theorem two_weight_square (x : Rat) (hx : 0 <= x) (h2 : x <= 2) :
    x*x <= 2*x := by
  have h := Rat.mul_nonneg hx (show 0 <= 2-x by grind)
  grind

theorem missing_factors (m a r : Rat)
    (ha : 0 <= a) (har : a <= m) (hr : 0 <= r) :
    r*a*(a-1) <= r*a*(m-1) := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg hr ha) (show 0 <= m-a by grind)
  grind

theorem terminal_minority_bound (n b j L : Nat)
    (hj : j <= b) (hL : L+3*j=n) :
    n <= L+3*b := by omega

#print axioms regular_degree
#print axioms edge_density
#print axioms codegree_bound
#print axioms sample_negative_covariance
#print axioms two_weight_square
#print axioms missing_factors
#print axioms terminal_minority_bound
end PermutationBlocks6
