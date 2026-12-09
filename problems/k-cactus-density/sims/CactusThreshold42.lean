import Std

namespace CactusThreshold42

/-- The recurrence used in the near-complete path count. -/
def F : Nat → Nat
  | 0 => 1
  | n + 1 => 1 + (n + 1) * F n

/-- The repository's factorial plateau sequence, with P_1=1. -/
def P : Nat → Nat
  | 0 => 0
  | n + 1 => 1 + n * P n

theorem F_eq_P_succ (n : Nat) : F n = P (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [F, P, ih]

theorem F_pred_eq_P (q : Nat) (hq : 1 ≤ q) : F (q - 1) = P q := by
  have h := F_eq_P_succ (q - 1)
  have hq' : (q - 1) + 1 = q := by omega
  simpa [hq'] using h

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
