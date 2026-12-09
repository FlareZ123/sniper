import Std

namespace LogSpeed50

-- All positions and values are zero based. A cut is a direct-sum cut,
-- not merely a descent or a gridding boundary.
def SumCut {n : Nat} (p : Fin n → Nat) (k : Nat) : Prop :=
  ∀ i : Fin n, i.val < k ↔ p i < k

def TwoRuns {n : Nat} (p : Fin n → Nat) (k : Nat) : Prop :=
  ∀ i j : Fin n, i.val < j.val →
    ((i.val < k ∧ j.val < k) ∨ (k ≤ i.val ∧ k ≤ j.val)) → p i < p j

def DescAt {n : Nat} (p : Fin n → Nat) (k : Nat) : Prop :=
  ∃ i j : Fin n, i.val + 1 = k ∧ j.val = k ∧ p j < p i

def NoDecTriple {n : Nat} (p : Fin n → Nat) : Prop :=
  ∀ i j l : Fin n, i.val < j.val → j.val < l.val →
    ¬ (p l < p j ∧ p j < p i)

-- If the maximum of a value interval precedes its minimum, no cut
-- strictly inside that direct-sum interval can be a sum cut.
theorem crossed_extrema_exclude_cut {n a b k : Nat} (p : Fin n → Nat)
    (i j : Fin n) (hij : i.val < j.val)
    (hmax : p i + 1 = b) (hmin : p j = a)
    (hak : a < k) (hkb : k < b) : ¬ SumCut p k := by
  intro h
  by_cases hi : i.val < k
  · have := (h i).mp hi
    omega
  · have hj : ¬ j.val < k := by omega
    have hj' : p j < k := by omega
    exact hj ((h j).mpr hj')

-- A two-run representation with an actual descent determines its split.
theorem descent_forces_boundary {n k c : Nat} (p : Fin n → Nat)
    (hr : TwoRuns p c) (hd : DescAt p k) : c = k := by
  obtain ⟨i,j,hik,hjk,hdesc⟩ := hd
  by_cases h : c = k
  · exact h
  · have hij : i.val < j.val := by omega
    have hs : (i.val < c ∧ j.val < c) ∨ (c ≤ i.val ∧ c ≤ j.val) := by omega
    have := hr i j hij hs
    omega

theorem unique_genuine_run_split {n k l : Nat} (p : Fin n → Nat)
    (hr : TwoRuns p l) (hd : DescAt p k) : k = l :=
  (descent_forces_boundary p hr hd).symm

-- Hence a binary value label is uniquely recovered from a given permutation
-- and a genuine two-run representation, once the inverse positions agree.
theorem labels_recovered {n k l : Nat} (p : Fin n → Nat)
    (pos : Nat → Fin n) (u v : Nat → Bool)
    (hr : TwoRuns p l) (hd : DescAt p k)
    (hu : ∀ a, u a = true ↔ (pos a).val < k)
    (hv : ∀ a, v a = true ↔ (pos a).val < l) : u = v := by
  have h := unique_genuine_run_split p hr hd
  subst l
  funext a
  exact Bool.eq_iff_iff.mpr ((hu a).trans (hv a).symm)

-- Two increasing runs cannot contain a decreasing triple.
theorem two_runs_avoid_321 {n k : Nat} (p : Fin n → Nat)
    (hr : TwoRuns p k) : NoDecTriple p := by
  intro i j l hij hjl hdec
  by_cases hj : j.val < k
  · have hi : i.val < k := by omega
    have := hr i j hij (Or.inl ⟨hi,hj⟩)
    omega
  · have hj' : k ≤ j.val := by omega
    have hl : k ≤ l.val := by omega
    have := hr j l hjl (Or.inr ⟨hj',hl⟩)
    omega

-- Any increasing sequence of direct-sum block IDs with increasing value
-- separation preserves 321 avoidance inside the blocks.
theorem sum_blocks_avoid_321 {n : Nat} (p : Fin n → Nat)
    (block : Fin n → Nat)
    (hmono : ∀ i j, i.val < j.val → block i ≤ block j)
    (hsep : ∀ i j, block i < block j → p i < p j)
    (hin : ∀ i j l, i.val < j.val → j.val < l.val →
      block i = block j → block j = block l → ¬ (p l < p j ∧ p j < p i)) :
    NoDecTriple p := by
  intro i j l hij hjl hd
  have hab := hmono i j hij
  have hbc := hmono j l hjl
  have heq : block i = block j := by
    by_cases h : block i = block j
    · exact h
    · have hh : block i < block j := by omega
      have := hsep i j hh
      omega
  have heq' : block j = block l := by
    by_cases h : block j = block l
    · exact h
    · have hh : block j < block l := by omega
      have := hsep j l hh
      omega
  exact hin i j l hij hjl heq heq' hd

-- A complete direct-sum decomposition whose nontrivial intervals contain
-- crossed extrema has no hidden internal cuts in those intervals.
theorem no_hidden_cut {n k : Nat} (p : Fin n → Nat)
    (h : ∃ a b : Nat, a < k ∧ k < b ∧
      ∃ i j : Fin n, i.val < j.val ∧ p i + 1 = b ∧ p j = a) :
    ¬ SumCut p k := by
  obtain ⟨a,b,ha,hb,i,j,hij,hi,hj⟩ := h
  exact crossed_extrema_exclude_cut p i j hij hi hj ha hb

-- An operational binary label encoder: the minimum is forced into the
-- second block, so the prefix before value zero recovers every first label.
def encode (n : Nat) (u : Nat → Bool) : List Nat :=
  ((List.range n).filter u) ++ ((List.range n).filter (fun a => !u a))

theorem recover_first_block (n : Nat) (u : Nat → Bool) (h0 : u 0 = false) :
    (encode (n+1) u).takeWhile (fun a => a != 0) = (List.range (n+1)).filter u := by
  unfold encode
  rw [List.takeWhile_append_of_pos]
  · rw [List.range_succ_eq_map]
    simp [h0]
  · intro a ha
    have h := (List.mem_filter.mp ha).2
    have hn : a ≠ 0 := by
      intro he
      subst a
      simp [h0] at h
    simp [hn]

theorem binary_encoder_injective_on_values (n : Nat) (u v : Nat → Bool)
    (hu : u 0 = false) (hv : v 0 = false)
    (he : encode (n+1) u = encode (n+1) v) :
    ∀ a < n+1, u a = v a := by
  have h := congrArg (List.takeWhile (fun a : Nat => a != 0)) he
  rw [recover_first_block n u hu, recover_first_block n v hv] at h
  intro a ha
  apply Bool.eq_iff_iff.mpr
  constructor
  · intro htrue
    have hm : a ∈ (List.range (n+1)).filter u :=
      List.mem_filter.mpr ⟨List.mem_range.mpr ha, htrue⟩
    rw [h] at hm
    exact (List.mem_filter.mp hm).2
  · intro htrue
    have hm : a ∈ (List.range (n+1)).filter v :=
      List.mem_filter.mpr ⟨List.mem_range.mpr ha, htrue⟩
    rw [← h] at hm
    exact (List.mem_filter.mp hm).2

-- The binary encoding gives exactly two choices per unconstrained middle
-- label; the two extremal labels are fixed.
def middleWords : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (middleWords n).map (false :: ·) ++ (middleWords n).map (true :: ·)

theorem middle_word_count (n : Nat) : (middleWords n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [middleWords, ih, Nat.pow_succ]; omega

-- Strict, nested LDP bounds cannot both hold if the two subsequential
-- rate costs are ordered in the wrong direction. The real/extended-real
-- asymptotic and topology bridges are analytic in the manuscript.
theorem nested_cost_impossible {α : Type} [LE α] [LT α]
    (le_trans' : ∀ a b c : α, a ≤ b → b ≤ c → a ≤ c)
    (not_reverse : ∀ a b : α, a < b → ¬ b ≤ a)
    (a b f g : α) (hab : a < b) (hf : f ≤ a) (hg : b ≤ g) (hgf : g ≤ f) : False :=
  not_reverse a b hab (le_trans' b f a (le_trans' b g f hg hgf) hf)

#print axioms crossed_extrema_exclude_cut
#print axioms descent_forces_boundary
#print axioms labels_recovered
#print axioms two_runs_avoid_321
#print axioms sum_blocks_avoid_321
#print axioms no_hidden_cut
#print axioms recover_first_block
#print axioms binary_encoder_injective_on_values
#print axioms middle_word_count
#print axioms nested_cost_impossible

end LogSpeed50
