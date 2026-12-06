import Std

/-! A finite packing lemma for complementary-orbit exclusion searches.
The input and output labels are kept in distinct summands, even when their
numeric indices agree. No assumptions about the underlying graph are used.
-/
namespace MultiInputChargeAgent9

structure Block where
  inputs : List Nat
  outputs : List Nat

def Disjoint (a b : Block) : Prop :=
  (∀ i, i ∈ a.inputs → i ∉ b.inputs) ∧
  (∀ j, j ∈ a.outputs → j ∉ b.outputs)

def Valid (selected killed : Nat → Bool) (b : Block) : Prop :=
  (∀ i, i ∈ b.inputs → selected i = true) →
  ∃ j, j ∈ b.outputs ∧ killed j = true

def Pays (selected killed : Nat → Bool) (b : Block) : Sum Nat Nat → Prop
  | .inl i => i ∈ b.inputs ∧ selected i = false
  | .inr j => j ∈ b.outputs ∧ killed j = true

theorem exists_payment {selected killed : Nat → Bool} {b : Block}
    (hv : Valid selected killed b) : ∃ p, Pays selected killed b p := by
  classical
  by_cases h : ∀ i, i ∈ b.inputs → selected i = true
  · obtain ⟨j, hj, hk⟩ := hv h
    exact ⟨.inr j, hj, hk⟩
  · have hh : ∃ i, i ∈ b.inputs ∧ selected i = false := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro i hi
      cases e : selected i with
      | false => exact False.elim (hn ⟨i, hi, e⟩)
      | true => rfl
    obtain ⟨i, hi, hs⟩ := hh
    exact ⟨.inl i, hi, hs⟩

noncomputable def payment (selected killed : Nat → Bool) (b : Block) : Sum Nat Nat := by
  classical
  exact if h : ∃ p, Pays selected killed b p then Classical.choose h else .inl 0

theorem payment_pays {selected killed : Nat → Bool} {b : Block}
    (hv : Valid selected killed b) : Pays selected killed b (payment selected killed b) := by
  classical
  unfold payment
  rw [dif_pos (exists_payment hv)]
  exact Classical.choose_spec (exists_payment hv)

theorem payments_ne {selected killed : Nat → Bool} {a b : Block}
    (hd : Disjoint a b) (ha : Valid selected killed a) (hb : Valid selected killed b) :
    payment selected killed a ≠ payment selected killed b := by
  intro h
  have p := payment_pays ha
  have q := payment_pays hb
  rw [← h] at q
  cases e : payment selected killed a with
  | inl i =>
    rw [e] at p q
    exact hd.1 i p.1 q.1
  | inr j =>
    rw [e] at p q
    exact hd.2 j p.1 q.1

theorem payments_nodup (selected killed : Nat → Bool) (bs : List Block)
    (hd : bs.Pairwise Disjoint) (hv : ∀ b, b ∈ bs → Valid selected killed b) :
    (bs.map (payment selected killed)).Nodup := by
  induction bs with
  | nil => simp
  | cons a bs ih =>
    rw [List.pairwise_cons] at hd
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
      exact payments_ne (hd.1 b hb) (hv a (by simp)) (hv b (by simp [hb])) he.symm
    · exact ih hd.2 (fun b hb => hv b (by simp [hb]))

def resources (selected killed : Nat → Bool) (inputs outputs : List Nat) : List (Sum Nat Nat) :=
  (inputs.filter (fun i => !selected i)).map Sum.inl ++
  (outputs.filter killed).map Sum.inr

theorem payments_subset (selected killed : Nat → Bool) (inputs outputs : List Nat)
    (bs : List Block) (hv : ∀ b, b ∈ bs → Valid selected killed b)
    (hi : ∀ b, b ∈ bs → b.inputs ⊆ inputs)
    (ho : ∀ b, b ∈ bs → b.outputs ⊆ outputs) :
    bs.map (payment selected killed) ⊆ resources selected killed inputs outputs := by
  intro p hp
  obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hp
  have h := payment_pays (hv b hb)
  cases e : payment selected killed b with
  | inl i =>
    rw [e] at h
    apply List.mem_append.mpr
    left
    apply List.mem_map.mpr
    refine ⟨i, List.mem_filter.mpr ⟨hi b hb h.1, ?_⟩, rfl⟩
    simp [h.2]
  | inr j =>
    rw [e] at h
    apply List.mem_append.mpr
    right
    exact List.mem_map.mpr ⟨j, List.mem_filter.mpr ⟨ho b hb h.1, h.2⟩, rfl⟩

/-- The number of reserved disjoint blocks is at most the number of omitted
input labels plus the number of newly killed output labels. -/
theorem packing_bound (selected killed : Nat → Bool) (inputs outputs : List Nat)
    (bs : List Block) (hd : bs.Pairwise Disjoint)
    (hv : ∀ b, b ∈ bs → Valid selected killed b)
    (hi : ∀ b, b ∈ bs → b.inputs ⊆ inputs)
    (ho : ∀ b, b ∈ bs → b.outputs ⊆ outputs) :
    bs.length ≤ (inputs.filter (fun i => !selected i)).length + (outputs.filter killed).length := by
  have h := (payments_nodup selected killed bs hd hv).length_le_of_subset
    (payments_subset selected killed inputs outputs bs hv hi ho)
  simpa [resources] using h

theorem filter_partition (selected : Nat → Bool) (inputs : List Nat) :
    (inputs.filter selected).length + (inputs.filter (fun i => !selected i)).length = inputs.length := by
  induction inputs with
  | nil => simp
  | cons i inputs ih =>
    cases e : selected i <;> simp [e] <;> omega

/-- The actual branch-and-bound inequality. `s,k` are fixed input count and
already killed output count. Lists enumerate undecided input labels and
not-already-killed output labels. Distinctness of their elements is needed
when interpreting their lengths as set cardinalities, not for the lemma. -/
theorem prune (selected killed : Nat → Bool) (inputs outputs : List Nat)
    (bs : List Block) (s k : Nat) (hd : bs.Pairwise Disjoint)
    (hv : ∀ b, b ∈ bs → Valid selected killed b)
    (hi : ∀ b, b ∈ bs → b.inputs ⊆ inputs)
    (ho : ∀ b, b ∈ bs → b.outputs ⊆ outputs)
    (threshold : s + inputs.length ≤ k + bs.length) :
    s + (inputs.filter selected).length ≤ k + (outputs.filter killed).length := by
  have h := packing_bound selected killed inputs outputs bs hd hv hi ho
  have p := filter_partition selected inputs
  omega

/-- An orientation-complete local certificate implies validity.  `forced`
asserts a property of the joint choices, not just of each choice separately. -/
theorem orientation_certificate (selected killed : Nat → Bool) (b : Block)
    (orientation : Nat → Nat) (allowed : Nat → Nat → Prop)
    (forced : (Nat → Nat) → Nat → Prop)
    (chosen : ∀ i, selected i = true → allowed i (orientation i))
    (sound : (∀ i, i ∈ b.inputs → selected i = true) →
       ∀ j, forced orientation j → killed j = true)
    (cert : ∀ a : Nat → Nat, (∀ i, i ∈ b.inputs → allowed i (a i)) →
       ∃ j, j ∈ b.outputs ∧ forced a j) : Valid selected killed b := by
  intro hall
  obtain ⟨j, hj, hf⟩ := cert orientation (fun i hi => chosen i (hall i hi))
  exact ⟨j, hj, sound hall j hf⟩

end MultiInputChargeAgent9

#print axioms MultiInputChargeAgent9.packing_bound
#print axioms MultiInputChargeAgent9.prune
#print axioms MultiInputChargeAgent9.orientation_certificate
