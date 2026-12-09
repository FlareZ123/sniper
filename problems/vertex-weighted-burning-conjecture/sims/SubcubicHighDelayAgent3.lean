import Std
namespace SubcubicHighDelayAgent3

-- Pure arithmetic supporting the analytic tree proof.
theorem two_radius_budget (n W : Nat) (hlo : W ≤ n) (hhi : n ≤ 4 * W) :
    let B := (n + 2 * W + 2) / 3
    W ≤ B ∧ B ≤ 2 * W ∧ n - W ≤ 3 * (B-W) ∧
      n - W ≤ (B-W) + n / 2 := by
  dsimp
  omega

theorem budget_lower (n W B : Nat)
    (hBW : W ≤ B) (hcap : n ≤ 3 * (B-W) + W) :
    (n + 2 * W + 2) / 3 ≤ B := by omega

theorem even_reduction (n t : Nat) (ht : 4*t ≤ n) :
    (n+2)/4 = (n-4*t+2)/4+t ∧ n%4 = (n-4*t)%4 ∧
      3*(n/4) = 3*((n-4*t)/4)+3*t := by omega

theorem larger_budgets_small_residue (n s : Nat) (h : n%4 ≤ 1) (hs : n/4 ≤ s) :
    s + 3*(n/4) - n/4 = s+n/2 := by omega

theorem larger_budgets_big_residue (n s : Nat) (h : 2 ≤ n%4) (hs : n/4+1 ≤ s) :
    s + (3*(n/4)+2) - (n/4+1) = s+n/2 := by omega

theorem smaller_budgets (n s : Nat) (hs : s ≤ n/4) :
    3*s ≤ s+n/2 ∧ 3*s ≤ n := by omega

end SubcubicHighDelayAgent3
