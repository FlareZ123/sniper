import Std

namespace PQBlockDPAgent29

structure Job where
  l : Nat
  r : Nat
  w : Nat
  block : Nat

def Conflict (a b : Job) : Prop :=
  (a.r < b.r ∧ b.l < a.r ∧ b.w < a.w) ∨
  (b.r < a.r ∧ a.l < b.r ∧ a.w < b.w)

/-- Processing order: descending weight, then descending right endpoint. -/
def Earlier (a b : Job) : Prop :=
  b.w < a.w ∨ (a.w = b.w ∧ b.r ≤ a.r)

theorem conflict_with_processed (a b : Job) (h : Earlier a b) :
    Conflict a b ↔ b.l < a.r ∧ a.r < b.r := by
  unfold Earlier at h
  unfold Conflict
  omega

/-- All jobs in one block contain a common interior cut. -/
theorem same_block (a b : Job) (t : Nat)
    (ht : b.l < t ∧ t < a.r) (h : Earlier a b) :
    Conflict a b ↔ a.r < b.r := by
  rw [conflict_with_processed a b h]
  omega

theorem earlier_block (a b : Job) (h : Earlier a b)
    (hr : a.r < b.r) :
    Conflict a b ↔ b.l < a.r := by
  rw [conflict_with_processed a b h]
  omega

theorem later_block (a b : Job) (h : Earlier a b)
    (hr : b.r ≤ a.r) : ¬ Conflict a b := by
  rw [conflict_with_processed a b h]
  omega

/-- A nonempty finite collection represented by its attained maximum. -/
theorem max_test {α : Type} (r : α → Nat) (S : α → Prop) (hi t : Nat)
    (ub : ∀ a, S a → r a ≤ hi) (att : ∃ a, S a ∧ r a = hi) :
    (∀ a, S a → ¬ t < r a) ↔ hi ≤ t := by
  constructor
  · intro h
    obtain ⟨a, ha, hr⟩ := att
    have := h a ha
    omega
  · intro h a ha
    have := ub a ha
    omega

/-- A nonempty finite collection represented by its attained minimum. -/
theorem min_test {α : Type} (r : α → Nat) (S : α → Prop) (lo t : Nat)
    (lb : ∀ a, S a → lo ≤ r a) (att : ∃ a, S a ∧ r a = lo) :
    (∀ a, S a → ¬ r a < t) ↔ t ≤ lo := by
  constructor
  · intro h
    obtain ⟨a, ha, hr⟩ := att
    have := h a ha
    omega
  · intro h a ha
    have := lb a ha
    omega

/-- Exact per-color transition: the two extrema for each earlier/same
    block suffice. Empty blocks are handled by the existential guard. -/
theorem color_transition {α : Type} (a : α → Job) (S : α → Prop)
    (b : Job) (hi lo cut : Nat → Nat)
    (order : ∀ i, S i → Earlier (a i) b)
    (before : ∀ i, S i → (a i).block < b.block → (a i).r < b.r)
    (after : ∀ i, S i → b.block < (a i).block → b.r ≤ (a i).r)
    (common : ∀ i, S i → (a i).block = b.block →
      b.l < cut b.block ∧ cut b.block < (a i).r)
    (maxub : ∀ i, S i → (a i).r ≤ hi (a i).block)
    (minlb : ∀ i, S i → lo (a i).block ≤ (a i).r)
    (maxatt : ∀ d, (∃ i, S i ∧ (a i).block = d) →
      ∃ i, S i ∧ (a i).block = d ∧ (a i).r = hi d)
    (minatt : ∀ d, (∃ i, S i ∧ (a i).block = d) →
      ∃ i, S i ∧ (a i).block = d ∧ (a i).r = lo d) :
    (∀ i, S i → ¬ Conflict (a i) b) ↔
      (∀ d, d < b.block → (∃ i, S i ∧ (a i).block = d) → hi d ≤ b.l) ∧
      ((∃ i, S i ∧ (a i).block = b.block) → b.r ≤ lo b.block) := by
  constructor
  · intro safe
    constructor
    · intro d hd hn
      obtain ⟨i, si, bi, ri⟩ := maxatt d hn
      have h := safe i si
      have hh : (a i).block < b.block := by omega
      rw [earlier_block (a i) b (order i si) (before i si hh)] at h
      omega
    · intro hn
      obtain ⟨i, si, bi, ri⟩ := minatt b.block hn
      have h := safe i si
      rw [same_block (a i) b (cut b.block) (common i si bi) (order i si)] at h
      omega
  · intro safe i si
    rcases Nat.lt_trichotomy (a i).block b.block with hb | hb | hb
    · have h := safe.1 (a i).block hb ⟨i, si, rfl⟩
      have hu := maxub i si
      rw [earlier_block (a i) b (order i si) (before i si hb)]
      omega
    · have h := safe.2 ⟨i, si, hb⟩
      have hl := minlb i si
      rw [same_block (a i) b (cut b.block) (common i si hb) (order i si)]
      rw [hb] at hl
      omega
    · exact later_block (a i) b (order i si) (after i si hb)

#print axioms conflict_with_processed
#print axioms same_block
#print axioms earlier_block
#print axioms later_block
#print axioms max_test
#print axioms min_test
#print axioms color_transition

end PQBlockDPAgent29
