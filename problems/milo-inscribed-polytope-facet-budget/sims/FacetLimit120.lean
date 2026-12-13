import Std

namespace FacetLimit120

/-- A two-parameter abstract logarithmic volume capacity, where `n` is dimension
and `k` is the facet budget. The geometric Cartesian-product construction
supplies the superadditivity hypothesis. This file checks the all-order
repetition and padding machinery, not real volume or mixed volumes. -/
def Super (a : Nat → Nat → Rat) : Prop :=
  ∀ n k m l, a n k + a m l ≤ a (n+m) (k+l)

def MonoBudget (a : Nat → Nat → Rat) : Prop :=
  ∀ n k l, k ≤ l → a n k ≤ a n l

/-- Abstract repeated Cartesian products including a padding block. -/
theorem repeated_with_padding (a : Nat → Nat → Rat) (h : Super a)
    (n k r s q : Nat) :
    (q : Rat) * a n k + a r s ≤ a (q*n+r) (q*k+s) := by
  induction q with
  | zero => simp [Rat.zero_add]
  | succ q ih =>
    have h1 := h n k (q*n+r) (q*k+s)
    have h2 : a n k + ((q : Rat) * a n k + a r s) ≤
        a n k + a (q*n+r) (q*k+s) := by grind
    have h3 := Rat.le_trans h2 h1
    have hn : n + (q*n+r) = (q+1)*n+r := by rw [Nat.add_mul]; omega
    have hk : k + (q*k+s) = (q+1)*k+s := by rw [Nat.add_mul]; omega
    rw [hn,hk] at h3
    have hq : ((q+1 : Nat) : Rat) = (q : Rat) + 1 := by simp
    rw [hq, Rat.add_mul]
    grind

/-- A rational budget F=u/v is preserved by adding admissible blocks. -/
theorem budget_add (u v n k m l : Nat)
    (h1 : k*v ≤ u*n) (h2 : l*v ≤ u*m) :
    (k+l)*v ≤ u*(n+m) := by
  rw [Nat.add_mul, Nat.mul_add]
  omega

/-- Arbitrarily many copies plus padding stay under the rational budget. -/
theorem budget_repeat (u v n k r s q : Nat)
    (h1 : k*v ≤ u*n) (h2 : s*v ≤ u*r) :
    (q*k+s)*v ≤ u*(q*n+r) := by
  induction q with
  | zero => simpa using h2
  | succ q ih =>
    have h := budget_add u v n k (q*n+r) (q*k+s) h1 ih
    have hn : n + (q*n+r) = (q+1)*n+r := by rw [Nat.add_mul]; omega
    have hk : k + (q*k+s) = (q+1)*k+s := by rw [Nat.add_mul]; omega
    rwa [hn,hk] at h

/-- Floor division of a rational facet budget is equivalent to the integer
cross-multiplied budget condition. -/
theorem budget_floor (u v n k : Nat) (hv : 0 < v) :
    k ≤ (u*n)/v ↔ k*v ≤ u*n := by
  exact Nat.le_div_iff_mul_le hv

/-- Product of repeated blocks and padding, with the exact floor budget. -/
theorem capacity_lower (a : Nat → Nat → Rat) (h : Super a)
    (hm : MonoBudget a) (u v n k r s q : Nat) (hv : 0 < v)
    (h1 : k*v ≤ u*n) (h2 : s*v ≤ u*r) :
    (q : Rat)*a n k + a r s ≤ a (q*n+r) ((u*(q*n+r))/v) := by
  have h3 := budget_repeat u v n k r s q h1 h2
  have h4 := (budget_floor u v (q*n+r) (q*k+s) hv).2 h3
  exact Rat.le_trans (repeated_with_padding a h n k r s q)
    (hm _ _ _ h4)

/-- Every sufficiently large dimension has a block decomposition with the
padding dimension in the fixed interval [b,b+n). -/
theorem bounded_padding (N n b : Nat) (hn : 0<n) (hb : b≤N) :
    ∃ q r : Nat, N = q*n+r ∧ b≤r ∧ r<b+n := by
  refine ⟨(N-b)/n, b+(N-b)%n, ?_, by omega, ?_⟩
  · have h := Nat.mod_add_div (N-b) n
    rw [Nat.mul_comm n ((N-b)/n)] at h
    omega
  · have h := Nat.mod_lt (N-b) hn
    omega

#print axioms repeated_with_padding
#print axioms budget_add
#print axioms budget_repeat
#print axioms budget_floor
#print axioms capacity_lower
#print axioms bounded_padding

end FacetLimit120
