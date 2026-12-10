import Std

/-! A finite incidence model of union-closed families with distinct rows.
    U lists the ground coordinates (repetitions do not affect any proposition).
    Fin n indexes the n distinct members; membership is Boolean. -/
namespace UnionClosedDifference

universe u

def Separates {α : Type u} {n : Nat} (U : List α) (M : Fin n → α → Bool) : Prop :=
  ∀ i j, (∀ a ∈ U, M i a = M j a) → i = j

def UnionClosed {α : Type u} {n : Nat} (U : List α) (M : Fin n → α → Bool) : Prop :=
  ∀ i j, ∃ k, ∀ a ∈ U, M k a = (M i a || M j a)

def Essential {α : Type u} {n : Nat} (S : List α) (M : Fin n → α → Bool) : Prop :=
  ∀ x ∈ S, ∃ i j, i ≠ j ∧ ∀ a ∈ S, a ≠ x → M i a = M j a

def Freq {α : Type u} {n : Nat} (M : Fin n → α → Bool) (x : α) : Nat :=
  (List.finRange n).countP (fun i => M i x)

def DiffContained {α : Type u} {n : Nat} (U : List α) (M : Fin n → α → Bool)
    (i j k : Fin n) : Bool :=
  U.all (fun a => !(M i a && !M j a) || M k a)

def DiffFreq {α : Type u} {n : Nat} (U : List α) (M : Fin n → α → Bool)
    (i j : Fin n) : Nat :=
  (List.finRange n).countP (DiffContained U M i j)

def Frankl : Prop :=
  ∀ (n : Nat) (α : Type u) (U : List α) (M : Fin n → α → Bool),
    1 < n → Separates U M → UnionClosed U M →
    ∃ x ∈ U, n ≤ 2 * Freq M x

def DifferenceConjecture : Prop :=
  ∀ (n : Nat) (α : Type u) (U : List α) (M : Fin n → α → Bool),
    1 < n → Separates U M → UnionClosed U M →
    ∃ i j, (∃ x ∈ U, M i x = true ∧ M j x = false) ∧ n ≤ 2 * DiffFreq U M i j

theorem essential_projection {α : Type u} {n : Nat} (M : Fin n → α → Bool)
    (U : List α) (hU : Separates U M) :
    ∃ S : List α, (∀ a ∈ S, a ∈ U) ∧ Separates S M ∧ Essential S M := by
  classical
  suffices h : ∀ l : Nat, ∀ U : List α, U.length = l → Separates U M →
      ∃ S : List α, (∀ a ∈ S, a ∈ U) ∧ Separates S M ∧ Essential S M by
    exact h U.length U rfl hU
  intro l
  induction l using Nat.strongRecOn with
  | ind l ih =>
    intro U hlen hsep
    by_cases he : Essential U M
    · exact ⟨U, fun _ ha => ha, hsep, he⟩
    · unfold Essential at he
      have hex : ∃ x ∈ U, ¬ (∃ i j, i ≠ j ∧ ∀ a ∈ U, a ≠ x → M i a = M j a) := by
        by_cases h : ∃ x ∈ U, ¬ (∃ i j, i ≠ j ∧ ∀ a ∈ U, a ≠ x → M i a = M j a)
        · exact h
        · exfalso
          apply he
          intro x hx
          by_cases h' : ∃ i j, i ≠ j ∧ ∀ a ∈ U, a ≠ x → M i a = M j a
          · exact h'
          · exact False.elim (h ⟨x, hx, h'⟩)
      obtain ⟨x, hx, hno⟩ := hex
      let V := U.filter (fun a => decide (a ≠ x))
      have hsub : ∀ a ∈ V, a ∈ U := by
        intro a ha
        exact (List.mem_filter.mp ha).1
      have hne : ∀ a ∈ U, a ≠ x → a ∈ V := by
        intro a ha hax
        exact List.mem_filter.mpr ⟨ha, by simp [hax]⟩
      have hlt : V.length < l := by
        have hle : V.length ≤ U.length := List.length_filter_le _ _
        have hneq : V.length ≠ U.length := by
          intro heq
          have hh := List.length_filter_eq_length_iff.mp heq x hx
          simp at hh
        omega
      have hv : Separates V M := by
        intro i j hij
        by_cases hn : i = j
        · exact hn
        · exact False.elim (hno ⟨i, j, hn, fun a ha hax => hij a (hne a ha hax)⟩)
      obtain ⟨S, hSV, hs, hes⟩ := ih V.length hlt V rfl hv
      exact ⟨S, fun a ha => hsub a (hSV a ha), hs, hes⟩

theorem essential_witness {α : Type u} {n : Nat} {U S : List α}
    {M : Fin n → α → Bool} (hsub : ∀ a ∈ S, a ∈ U)
    (hsep : Separates S M) (hc : UnionClosed U M) (he : Essential S M)
    {x : α} (hx : x ∈ S) :
    ∃ i j, M i x = true ∧ M j x = false ∧
      (∀ k, DiffContained U M i j k = M k x) := by
  classical
  obtain ⟨i, j, hneq, hagree⟩ := he x hx
  have hdiff : M i x ≠ M j x := by
    intro h
    apply hneq
    apply hsep
    intro a ha
    by_cases e : a = x
    · simpa [e] using h
    · exact hagree a ha e
  suffices h : ∀ (i j : Fin n), M i x = true → M j x = false →
      (∀ a ∈ S, a ≠ x → M i a = M j a) →
      ∀ k, DiffContained U M i j k = M k x by
    cases hi : M i x <;> cases hj : M j x
    · exact False.elim (hdiff (hi.trans hj.symm))
    · exact ⟨j, i, hj, hi, h j i hj hi (fun a ha hax => (hagree a ha hax).symm)⟩
    · exact ⟨i, j, hi, hj, h i j hi hj hagree⟩
    · exact False.elim (hdiff (hi.trans hj.symm))
  intro i j hi hj hab k
  cases hk : M k x
  · have hh : ¬ DiffContained U M i j k = true := by
      intro ht
      have hh := List.all_eq_true.mp ht x (hsub x hx)
      simp [hi, hj, hk] at hh
    cases hd : DiffContained U M i j k
    · rfl
    · contradiction
  · obtain ⟨p, hp⟩ := hc i k
    obtain ⟨q, hq⟩ := hc j k
    have hpq : p = q := by
      apply hsep
      intro a ha
      rw [hp a (hsub a ha), hq a (hsub a ha)]
      by_cases hax : a = x
      · simp [hax, hk]
      · rw [hab a ha hax]
    apply List.all_eq_true.mpr
    intro a ha
    have ht : (M i a || M k a) = (M j a || M k a) := by
      rw [← hp a ha, ← hq a ha, hpq]
    cases hia : M i a <;> cases hja : M j a <;> cases hka : M k a <;>
      simp_all

theorem witness_frequency {α : Type u} {n : Nat} {U S : List α}
    {M : Fin n → α → Bool} (hsub : ∀ a ∈ S, a ∈ U)
    (hsep : Separates S M) (hc : UnionClosed U M) (he : Essential S M)
    {x : α} (hx : x ∈ S) :
    ∃ i j, M i x = true ∧ M j x = false ∧ DiffFreq U M i j = Freq M x := by
  obtain ⟨i, j, hi, hj, h⟩ := essential_witness hsub hsep hc he hx
  refine ⟨i, j, hi, hj, ?_⟩
  unfold DiffFreq Freq
  apply List.countP_congr
  intro k _
  rw [h k]

theorem countP_monotone {α : Type u} (p q : α → Bool) (L : List α)
    (h : ∀ a, p a = true → q a = true) : L.countP p ≤ L.countP q := by
  induction L with
  | nil => simp
  | cons a L ih =>
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem difference_upper {α : Type u} {n : Nat} {U S : List α}
    {M : Fin n → α → Bool} (hsub : ∀ a ∈ S, a ∈ U)
    (hsep : Separates S M) (hc : UnionClosed U M)
    {i j : Fin n} (hd : ∃ a ∈ U, M i a = true ∧ M j a = false) :
    ∃ x ∈ S, M i x = true ∧ M j x = false ∧ DiffFreq U M i j ≤ Freq M x := by
  classical
  have hnonempty : ∃ x ∈ S, M i x = true ∧ M j x = false := by
    by_cases hn : ∃ x ∈ S, M i x = true ∧ M j x = false
    · exact hn
    · exfalso
      obtain ⟨k, hk⟩ := hc i j
      have hkj : k = j := by
        apply hsep
        intro a ha
        rw [hk a (hsub a ha)]
        cases hi : M i a <;> cases hj : M j a <;> try rfl
        exact False.elim (hn ⟨a, ha, hi, hj⟩)
      obtain ⟨a, ha, hi, hj⟩ := hd
      have h := hk a ha
      simp [hkj, hi, hj] at h
  obtain ⟨x, hx, hi, hj⟩ := hnonempty
  refine ⟨x, hx, hi, hj, ?_⟩
  unfold DiffFreq Freq
  apply countP_monotone
  intro k h
  have ht := List.all_eq_true.mp h x (hsub x hx)
  simpa [hi, hj] using ht

theorem frankl_implies_difference : Frankl.{u} → DifferenceConjecture.{u} := by
  intro h n α U M hn hs hc
  obtain ⟨S, hsub, hsep, he⟩ := essential_projection M U hs
  have hcs : UnionClosed S M := by
    intro i j
    obtain ⟨k, hk⟩ := hc i j
    exact ⟨k, fun a ha => hk a (hsub a ha)⟩
  obtain ⟨x, hx, hf⟩ := h n α S M hn hsep hcs
  obtain ⟨i, j, hi, hj, heq⟩ := witness_frequency hsub hsep hc he hx
  exact ⟨i, j, ⟨x, hsub x hx, hi, hj⟩, heq.symm ▸ hf⟩

theorem difference_implies_frankl : DifferenceConjecture.{u} → Frankl.{u} := by
  intro h n α U M hn hs hc
  obtain ⟨i, j, hd, hf⟩ := h n α U M hn hs hc
  obtain ⟨x, hx, _, _, hle⟩ := difference_upper (fun _ ha => ha) hs hc hd
  exact ⟨x, hx, by omega⟩

theorem equivalence : Frankl.{u} ↔ DifferenceConjecture.{u} :=
  ⟨frankl_implies_difference, difference_implies_frankl⟩

#print axioms essential_projection
#print axioms essential_witness
#print axioms witness_frequency
#print axioms difference_upper
#print axioms equivalence
end UnionClosedDifference
