import Std

namespace Maxmaxflow103

-- The mark count and the median split are exact natural-number obligations.
def sqSum : List Nat → Nat
  | [] => 0
  | x :: xs => x*x + sqSum xs

theorem sqSum_median (m : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, 2*x ≤ m) : 2*sqSum xs ≤ m*xs.sum := by
  induction xs with
  | nil => simp [sqSum]
  | cons x xs ih =>
    have hx : 2*x ≤ m := h x (by simp)
    have ht : ∀ y ∈ xs, 2*y ≤ m := by
      intro y hy
      exact h y (by simp [hy])
    have hx' : 2*(x*x) ≤ m*x := by
      have hh := Nat.mul_le_mul_right x hx
      simpa [Nat.mul_assoc] using hh
    have hh := ih ht
    simp only [sqSum, List.sum_cons, Nat.mul_add]
    omega

theorem median_margin (m g a : Nat) (xs : List Nat)
    (hs : xs.sum = m) (hg : 2 ≤ g) (ha : a ≤ g)
    (hm : ∀ x ∈ xs, 2*x ≤ m) :
    3*(m*m) ≤ 6*(m*m - sqSum xs) ∧ a ≤ 2*(g-1) := by
  have h := sqSum_median m xs hm
  rw [hs] at h
  constructor <;> omega

theorem closure_margin (k m g a : Nat) (xs : List Nat)
    (hs : xs.sum = m) (hg : 2 ≤ g) (ha : a ≤ g)
    (hm : ∀ x ∈ xs, 2*x ≤ m) :
    3*(m*m) + 2210*(a*k) ≤
      4500*(k*(g-1)) + 6*(m*m - sqSum xs + (g-1)) := by
  obtain ⟨h1,h2⟩ := median_margin m g a xs hs hg ha hm
  have h3 : a*k ≤ 2*((g-1)*k) := by
    simpa [Nat.mul_assoc] using Nat.mul_le_mul_right k h2
  have h4 : 2210*(a*k) ≤ 4420*((g-1)*k) := by omega
  have h5 : 4420*((g-1)*k) ≤ 4500*((g-1)*k) := by omega
  have h6 : 2210*(a*k) ≤ 4500*(k*(g-1)) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using Nat.le_trans h4 h5
  omega

theorem threshold_gamma (k Q : Nat) (hk : 1 ≤ k) (hQ : 20000*(k*k) ≤ Q) :
    128*k < Q ∧ 64*Q ≤ 65*(Q-128*k) := by
  have hk2 : k ≤ k*k := by
    simpa using Nat.mul_le_mul_left k hk
  omega

theorem invariant_exponent (k m : Nat) (hm : m ≤ 2*k) :
    4500*(k*(m-1))+6*(m*m-1) ≤ 9024*(k*k) := by
  have h1 : k*(m-1) ≤ 2*(k*k) := by
    have h := Nat.mul_le_mul_left k (show m-1 ≤ 2*k by omega)
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have h2 : m*m ≤ 4*(k*k) := by
    have h := Nat.mul_le_mul hm hm
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  omega

theorem small_exponents (k Q a : Nat) (_hk : 1 ≤ k)
    (ha : a ≤ 2*k) (hQ : 20000*(k*k) ≤ Q) :
    2*(9024*(k*k)) ≤ Q ∧
    2*(130*(a*k)) ≤ Q ∧ 2*(10*(k*k)) ≤ Q := by
  have h : a*k ≤ 2*(k*k) := by
    simpa [Nat.mul_assoc] using Nat.mul_le_mul_right k ha
  omega

#print axioms sqSum_median
#print axioms median_margin
#print axioms closure_margin
#print axioms threshold_gamma
#print axioms invariant_exponent
#print axioms small_exponents

end Maxmaxflow103
