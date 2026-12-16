import Std

namespace OneHole21

-- Literal set replacement, including an interior label that is already present.
def repl {α : Type} (S : α → Prop) (a b : α) : α → Prop :=
  fun x => (S x ∧ x ≠ a) ∨ x = b

theorem absent_chord {α : Type} (S : α → Prop) (a b c : α)
    (ha : S a) (hb : ¬ S b) (hc : ¬ S c)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    repl S a c c ∧ ¬ repl S a c b ∧
      repl (repl S a c) c b = repl S a b := by
  refine ⟨?_, ?_, ?_⟩
  · simp [repl]
  · simp [repl, hb, bc]
  · funext x
    apply propext
    by_cases hxa : x = a <;> by_cases hxb : x = b <;>
      by_cases hxc : x = c <;> simp_all [repl]

theorem present_chord {α : Type} (S : α → Prop) (a b c : α)
    (ha : S a) (hb : ¬ S b) (hc : S c)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    repl S c b a ∧ ¬ repl S c b c ∧
      repl (repl S c b) a c = repl S a b := by
  refine ⟨?_, ?_, ?_⟩
  · simp [repl, ha, ac]
  · simp [repl, Ne.symm bc]
  · funext x
    apply propext
    by_cases hxa : x = a <;> by_cases hxb : x = b <;>
      by_cases hxc : x = c <;> simp_all [repl]

-- A literal row with one fixed block element remains a set of the same size
-- under every exclusive outside-label replacement.
theorem outside_replace {α : Type} [BEq α] [LawfulBEq α]
    (P : α → Prop) (L : List α) (a b : α)
    (nd : L.Nodup) (ha : a ∈ L) (hb : b ∉ L) (bp : ¬ P b)
    (outside : ∀ x ∈ L, ¬ P x) :
    (b :: L.erase a).Nodup ∧ (b :: L.erase a).length = L.length ∧
    (∀ x ∈ b :: L.erase a, ¬ P x) := by
  refine ⟨?_, ?_, ?_⟩
  · apply List.nodup_cons.mpr
    exact ⟨fun h => hb (List.mem_of_mem_erase h), nd.erase a⟩
  · simp only [List.length_cons, List.length_erase_of_mem ha]
    have hp : 0 < L.length := List.length_pos_of_mem ha
    omega
  · intro x hx
    rcases List.mem_cons.mp hx with e | e
    · simpa [e] using bp
    · exact outside x (List.mem_of_mem_erase e)

-- Every proper chord split preserves the exchange budget.
theorem chord_budget (s t u : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (h : t+u=s+1) : t-1 + (u-1) = s-1 := by omega

theorem sum_cap (L : List Nat) (cap : Nat)
    (h : ∀ x ∈ L, x ≤ cap) : L.sum ≤ cap*L.length := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ t, x ≤ cap := fun x hx => h x (by simp [hx])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

-- Removing one uniform-row discrepancy from the cycle budget leaves exactly
-- the hole discrepancy plus at most k-2 uniform-row discrepancies.
theorem outside_budget (r k d m C W : Nat) (L : List Nat)
    (hk : 2 ≤ k) (hL : L.length=k-2)
    (hcap : ∀ x ∈ L, x ≤ r-1) (hC : m ≤ C)
    (hW : W=d+m+L.sum) : W-C ≤ d+(r-1)*(k-2) := by
  have h := sum_cap L (r-1) hcap
  rw [hL] at h
  omega

theorem product_split (r k : Nat) (hr : 1 ≤ r) (hk : 2 ≤ k) :
    r*(k-1) = (r-1)*(k-2)+r+(k-2) := by
  have h₁ : k-1=(k-2)+1 := by omega
  have h₂ : r=(r-1)+1 := by omega
  calc
    r*(k-1) = r*(k-2)+r := by rw [h₁, Nat.mul_add, Nat.mul_one]
    _ = ((r-1)+1)*(k-2)+r := by rw [← h₂]
    _ = (r-1)*(k-2)+r+(k-2) := by rw [Nat.add_mul, Nat.one_mul]; omega

-- At least two symbol cycles: align/sort in k-2 swaps; no hole agreement needed.
theorem multi_cycle_budget (r k p o : Nat) (hr : 1 ≤ r) (hk : 2 ≤ k)
    (hp : p ≤ k-2) (ho : o ≤ r+(r-1)*(k-2)) :
    p+o ≤ r*(k-1) := by
  rw [product_split r k hr hk]
  omega

-- One symbol cycle: the two-hop donor alignment preserves a target label in
-- the final hole, improving its discrepancy by one.
theorem single_cycle_budget (r k p o : Nat) (hr : 1 ≤ r) (hk : 2 ≤ k)
    (hp : p ≤ k-1) (ho : o ≤ (r-1)+(r-1)*(k-2)) :
    p+o ≤ r*(k-1) := by
  rw [product_split r k hr hk]
  omega

theorem zero_hole_budget (r k p o : Nat) (hr : 1 ≤ r) (hk : 1 ≤ k)
    (hp : p ≤ k-1) (ho : o ≤ (r-1)*(k-1)) :
    p+o ≤ r*(k-1) := by
  have h : r*(k-1)=(r-1)*(k-1)+(k-1) := by
    calc
      r*(k-1) = ((r-1)+1)*(k-1) := by congr 1 <;> omega
      _ = _ := by simp [Nat.add_mul]
  omega

#print axioms absent_chord
#print axioms present_chord
#print axioms outside_replace
#print axioms chord_budget
#print axioms sum_cap
#print axioms outside_budget
#print axioms product_split
#print axioms multi_cycle_budget
#print axioms single_cycle_budget
#print axioms zero_hole_budget

end OneHole21
