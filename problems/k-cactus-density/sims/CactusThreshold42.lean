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
    (q n m : Nat) (hq : 1 ≤ q) (hn : q + 1 ≤ n)
    (hsigma : (q + 1) * (n - 2) < 2 * (m - 1)) :
    q * (n - 1) < 2 * m := by
  have hn2 : n - 2 + 1 = n - 1 := by omega
  have hmul : q * (n - 1) ≤ (q + 1) * (n - 2) + 1 := by
    calc
      q * (n - 1) = q * ((n - 2) + 1) := by rw [hn2]
      _ = q * (n - 2) + q := by simp [Nat.mul_add]
      _ ≤ q * (n - 2) + ((n - 2) + 1) := Nat.add_le_add_left (by omega) _
      _ = (q + 1) * (n - 2) + 1 := by
        rw [Nat.add_mul]
        simp [Nat.one_mul, Nat.add_assoc]
  have hlarge : (q + 1) * (n - 2) + 1 < 2 * m := by omega
  exact lt_of_le_of_lt hmul hlarge

/-- The low-degree deletion step also works at n=q+1: after deleting
such a vertex, the remaining q-vertex simple graph would have too many edges. -/
theorem endpoint_low_degree_impossible
    (q m d : Nat) (hq : 1 ≤ q)
    (hm : q * q < 2 * m)
    (hd : 5 * d < q + 1)
    (hsimple : 2 * (m - d) ≤ q * (q - 1)) : False := by
  have hd5 : 5 * d ≤ q := by omega
  have h2d : 2 * d ≤ q := by omega
  have hqle : q ≤ q * q := by
    calc
      q = q * 1 := by simp
      _ ≤ q * q := Nat.mul_le_mul_left q hq
  have hdm : d ≤ m := by omega
  have hsum : 2 * m = 2 * (m - d) + 2 * d := by
    calc
      2 * m = 2 * ((m - d) + d) := by rw [Nat.sub_add_cancel hdm]
      _ = 2 * (m - d) + 2 * d := Nat.mul_add _ _ _
  have hupper : 2 * m ≤ q * (q - 1) + 2 * d := by
    calc
      2 * m = 2 * (m - d) + 2 * d := hsum
      _ ≤ q * (q - 1) + 2 * d := Nat.add_le_add_right hsimple _
  have hqsub : (q - 1) + 1 = q := by omega
  have hqfactor : q * (q - 1) + q = q * q := by
    calc
      q * (q - 1) + q = q * (q - 1) + q * 1 := by simp
      _ = q * ((q - 1) + 1) := by rw [Nat.mul_add]
      _ = q * q := by rw [hqsub]
  have hbound : q * (q - 1) + 2 * d ≤ q * (q - 1) + q :=
    Nat.add_le_add_left h2d _
  have hcontr : q * q < q * q := lt_of_lt_of_le hm (le_trans hupper hbound)
  exact Nat.lt_irrefl _ hcontr

end CactusThreshold42
