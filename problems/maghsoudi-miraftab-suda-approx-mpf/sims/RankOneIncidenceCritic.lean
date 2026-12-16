import Lean

set_option autoImplicit false

/-!
Arithmetic and finite-sum core of the positive rank-one clique obstruction.
The graph-to-incidence identities are established in the analytic manuscript;
this file does not claim to formalize that bridge or arbitrary real weights.
-/

namespace RankOneIncidenceCritic

theorem weighted_vertex_capacity
    (a e k r d R : Nat) (ha : a ≤ k) (hr : r ≤ R) (hd : d ≤ R)
    (he : a * e ≤ r * a + d * (k - a)) : a * e ≤ R * k := by
  have h₁ := Nat.mul_le_mul_right a hr
  have h₂ := Nat.mul_le_mul_right (k-a) hd
  have h₃ : r*a+d*(k-a) ≤ R*a+R*(k-a) := Nat.add_le_add h₁ h₂
  have hsum : R*a+R*(k-a) = R*k := by
    rw [← Nat.mul_add, Nat.add_sub_of_le ha]
  omega

theorem sum_capacity (xs : List Nat) (M : Nat)
    (h : ∀ x ∈ xs, x ≤ M) : xs.sum ≤ xs.length * M := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      have ha := h a (by simp)
      have ht : ∀ x ∈ xs, x ≤ M := by
        intro x hx
        exact h x (by simp [hx])
      have hi := ih ht
      simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega

theorem incidence_order_bound
    (m t r s delta : Nat)
    (hidentity : m+t = r*s+delta+1)
    (hr : m ≤ t * max r (t-1))
    (hs : m ≤ t * max s (t-1)) :
    m+t ≤ t*t+t := by
  by_cases hm : m ≤ t*t
  · omega
  have rlarge : t < r := by
    by_cases hrt : r ≤ t
    · have hx : max r (t-1) ≤ t := Nat.max_le.mpr ⟨hrt, Nat.sub_le t 1⟩
      have hy := Nat.mul_le_mul_left t hx
      omega
    · omega
  have slarge : t < s := by
    by_cases hst : s ≤ t
    · have hx : max s (t-1) ≤ t := Nat.max_le.mpr ⟨hst, Nat.sub_le t 1⟩
      have hy := Nat.mul_le_mul_left t hx
      omega
    · omega
  have hx : max r (t-1) = r := Nat.max_eq_left (by omega)
  rw [hx] at hr
  have hprod := Nat.mul_le_mul_left r (show t+1 ≤ s by omega)
  simp only [Nat.mul_add, Nat.mul_one] at hprod
  rw [Nat.mul_comm r t] at hprod
  omega

end RankOneIncidenceCritic

#print axioms RankOneIncidenceCritic.weighted_vertex_capacity
#print axioms RankOneIncidenceCritic.sum_capacity
#print axioms RankOneIncidenceCritic.incidence_order_bound
