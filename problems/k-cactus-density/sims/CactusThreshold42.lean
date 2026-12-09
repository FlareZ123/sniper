import Std

namespace CactusThreshold42

/-- If sigma=(m-1)/(n-2) exceeds (q+1)/2 and n>q, then
rho=m/(n-1) already exceeds q/2. -/
theorem sigma_gt_half_implies_rho_gt_half
    (q n m : Nat) (hn : q + 1 ≤ n)
    (hsigma : (q + 1) * (n - 2) < 2 * (m - 1)) :
    q * (n - 1) < 2 * m := by
  omega

/-- The low-degree deletion step also works at n=q+1: after deleting
such a vertex, the remaining q-vertex simple graph would have too many edges. -/
theorem endpoint_low_degree_impossible
    (q m d : Nat) (hq : 1 ≤ q)
    (hm : q * q < 2 * m)
    (hd : 5 * d < q + 1)
    (hsimple : 2 * (m - d) ≤ q * (q - 1)) : False := by
  omega

end CactusThreshold42
