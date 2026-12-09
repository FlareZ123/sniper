import Std

namespace MixedQuota38

def mixed (c : Nat → Nat) (xs : List Nat) : Prop :=
  ∃ x ∈ xs, ∃ y ∈ xs, c x ≠ c y

theorem mixed_cons_core (c : Nat → Nat) (a b : Nat) (xs : List Nat)
    (h : c a ≠ c b) : mixed c (a :: b :: xs) := by
  exact ⟨a, by simp, b, by simp, h⟩

-- A nonempty monochromatic core and an outsider make a row legal,
-- regardless of any third temporarily transported label.
theorem core_outsider (c : Nat → Nat) (core : List Nat) (x q : Nat)
    (hne : core ≠ []) (h : ∀ a ∈ core, c a ≠ c x) :
    mixed c (q :: x :: core) := by
  cases core with
  | nil => contradiction
  | cons a rest =>
    exact ⟨a, by simp, x, by simp, h a (by simp)⟩

-- At the paused marked cycle, the residual outgoing outsider can be
-- replaced by ANY label; the two-color core remains after deletion.
theorem paused_residual_mark (c : Nat → Nat) (core : List Nat) (q : Nat)
    (hne : core ≠ []) (h : ∀ a ∈ core, c a ≠ c q) :
    mixed c (q :: core) ∧ ∀ x, mixed c (x :: q :: core) := by
  cases core with
  | nil => contradiction
  | cons a rest =>
    have hq : c a ≠ c q := h a (by simp)
    exact ⟨⟨a, by simp, q, by simp, hq⟩,
      fun x => ⟨a, by simp, q, by simp, hq⟩⟩

-- Exact local literal membership: the two distinguished outsiders, the
-- transported token, and the final majority token are all fresh as needed.
theorem pause_literal (core : List Nat) (a x q z b : Nat)
    (hc : core.Nodup) (ha : a ∉ core) (hx : x ∉ core)
    (hq : q ∉ core) (hz : z ∉ core) (hb : b ∉ core)
    (hax : a ≠ x) (hqx : q ≠ x) (hqz : q ≠ z) (hbz : b ≠ z) :
    (a :: x :: core).Nodup ∧ (q :: x :: core).Nodup ∧
    (q :: z :: core).Nodup ∧ (b :: z :: core).Nodup := by
  simp [List.nodup_cons, hc, ha, hx, hq, hz, hb, hax, hqx, hqz, hbz]

-- The rank-r frozen core is nonempty for r >= 3.
theorem rank_core (r : Nat) (h : 3 ≤ r) : 1 ≤ r-2 := by omega

-- At a dynamic transition or one interleaved residual, one extra saving
-- suffices because the selected hole had all but one discrepancy corrected.
theorem one_extra (r T g ci gi : Nat)
    (hT : ci ≤ T) (hg : gi ≤ g) (hrow : ci + gi + 1 = r) :
    r ≤ T + g + 1 := by omega

-- Two distinct static majority families cannot both fit in a deficit
-- of fewer than r cheap cycles plus agreements.
theorem static_disjoint (r T g ci cj gi gj : Nat)
    (hr : 3 ≤ r) (hT : ci + cj ≤ T) (hg : gi + gj ≤ g)
    (hi : ci + gi + 1 = r) (hj : cj + gj + 1 = r) :
    r ≤ T + g := by omega

-- Splitting a marked cycle at a temporary pivot retains its total cost.
theorem split_cost (s j : Nat) (h1 : 1 ≤ j) (h2 : j+1 < s) :
    j + (s-j-1) = s-1 := by omega

-- Fixed-hole phase: a cap-one label is placed at most once, then outside
-- routing saves r from the total number of outside slots.
theorem quota_budget (r k a p q : Nat)
    (ha : a ≤ k) (hr : 3 ≤ r) (hk : 2 ≤ k)
    (hp : p ≤ a) (hq : q ≤ r*k-a-r) :
    p+q ≤ r*(k-1) := by
  have hkr : k ≤ r*k := by
    have h : 1*k ≤ r*k := Nat.mul_le_mul_right k (by omega)
    simpa using h
  have hka : r*k = r*(k-1)+r := by
    have he : k = (k-1)+1 := by omega
    calc
      r*k = r*((k-1)+1) := congrArg (r*·) he
      _ = r*(k-1)+r := by simp [Nat.mul_add]
  have hbase : a ≤ r*(k-1) := by
    have h2 : k ≤ 2*(k-1) := by omega
    have h3 : 2*(k-1) ≤ r*(k-1) := Nat.mul_le_mul_right _ (by omega)
    omega
  omega

theorem all_occupied_budget (r k p q : Nat) (hk : 1 ≤ k)
    (hp : p ≤ k-1) (hq : q ≤ (r-1)*(k-1)) (hr : 1 ≤ r) :
    p+q ≤ r*(k-1) := by
  have he : r = (r-1)+1 := by omega
  have h : r*(k-1) = (r-1)*(k-1)+(k-1) := by
    calc
      r*(k-1) = ((r-1)+1)*(k-1) := congrArg (·*(k-1)) he
      _ = _ := by simp [Nat.add_mul]
  omega

#print axioms mixed_cons_core
#print axioms core_outsider
#print axioms paused_residual_mark
#print axioms pause_literal
#print axioms rank_core
#print axioms one_extra
#print axioms static_disjoint
#print axioms split_cost
#print axioms quota_budget
#print axioms all_occupied_budget
end MixedQuota38
