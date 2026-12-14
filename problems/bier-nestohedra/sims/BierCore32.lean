import Std

namespace BierCore32

abbrev Set (α : Type) := α → Prop
abbrev Complex (α : Type) := Set α → Prop

def sub (A B : Set α) : Prop := ∀ x, A x → B x

def compl (A : Set α) : Set α := fun x => ¬ A x

def empty : Set α := fun _ => False

def univ : Set α := fun _ => True

def singleton (i : α) : Set α := fun x => x = i

def pair (i j : α) : Set α := fun x => x = i ∨ x = j

def dual (K : Complex α) : Complex α := fun A => ¬ K (compl A)

def lower (K : Complex α) : Prop := ∀ A B, sub A B → K B → K A

def proper (K : Complex α) : Prop := K empty ∧ ¬ K univ ∧ lower K

def isolated (K : Complex α) (i : α) : Prop :=
  K (singleton i) ∧ ∀ j, j ≠ i → ¬ K (pair i j)

def boundaryPlusSingleton (i : α) : Complex α := fun A =>
  (sub A (compl (singleton i)) ∧ A ≠ compl (singleton i)) ∨ A = singleton i

 theorem set_ext {A B : Set α} (h : ∀ x, A x ↔ B x) : A = B :=
  funext (fun x => propext (h x))

 theorem compl_compl (A : Set α) : compl (compl A) = A := by
  classical
  apply set_ext
  intro x
  simp [compl]

 theorem compl_empty : compl (empty : Set α) = univ := by
  apply set_ext
  intro x
  simp [compl, empty, univ]

 theorem compl_univ : compl (univ : Set α) = empty := by
  apply set_ext
  intro x
  simp [compl, empty, univ]

 theorem compl_sub {A B : Set α} (h : sub A B) : sub (compl B) (compl A) := by
  intro x hb ha
  exact hb (h x ha)

 theorem dual_proper {K : Complex α} (h : proper K) : proper (dual K) := by
  classical
  rcases h with ⟨he, hu, hl⟩
  refine ⟨?_, ?_, ?_⟩
  · simpa [dual, compl_empty] using hu
  · simpa [dual, compl_univ] using he
  · intro A B hab hb ha
    exact hb (hl _ _ (compl_sub hab) ha)

 theorem dual_dual (K : Complex α) : dual (dual K) = K := by
  classical
  funext A
  apply propext
  simp [dual, compl_compl]

 theorem isolated_forces_singleton {K : Complex α} (hL : lower K)
    {i : α} (hi : isolated K i) {A : Set α} (hA : K A) (hai : A i) :
    A = singleton i := by
  classical
  apply set_ext
  intro x
  constructor
  · intro hx
    apply Classical.byContradiction
    intro hn
    have hs : sub (pair i x) A := by
      intro y hy
      rcases hy with he | he
      · simpa [he] using hai
      · simpa [he] using hx
    exact hi.2 x hn (hL _ _ hs hA)
  · intro hx
    change x = i at hx
    subst x
    exact hai

/-- An isolated negative label j says exactly that its co-singleton is a
    minimal nonface of K. We use the elementary formulation below. -/
 theorem dual_isolated_compl_pair {K : Complex α} {i j : α}
    (hi : isolated (dual K) i) (hji : j ≠ i) : K (compl (pair i j)) := by
  classical
  exact Classical.byContradiction (hi.2 j hji)

/-- There are at least four labels: any three omit a label. -/
def four (α : Type) : Prop := ∀ i j k : α, ∃ l, l ≠ i ∧ l ≠ j ∧ l ≠ k

/-- Distinct positive and negative isolated labels cannot coexist. -/
theorem isolated_both_same {K : Complex α} (hL : lower K)
    (hFour : four α) {i j : α} (hi : isolated K i) (hj : isolated (dual K) j) : i = j := by
  classical
  apply Classical.byContradiction
  intro hij
  obtain ⟨k, hki, hkj, _⟩ := hFour i j j
  obtain ⟨l, hli, hlj, hlk⟩ := hFour i j k
  have hK := dual_isolated_compl_pair hj hlj
  have hs : sub (pair i k) (compl (pair j l)) := by
    intro x hx hy
    rcases hx with rfl | rfl <;> rcases hy with he | he
    · exact hij he
    · exact hli he.symm
    · exact hkj he
    · exact hlk he.symm
  exact hi.2 k hki (hL _ _ hs hK)

/-- When both copies of a label are isolated in the defining complexes,
    the entire defining complex is the self-dual boundary-plus-singleton. -/
theorem isolated_both_classification {K : Complex α} (hL : lower K)
    {i : α} (hi : isolated K i) (hd : isolated (dual K) i) :
    K = boundaryPlusSingleton i := by
  classical
  funext A
  apply propext
  constructor
  · intro hA
    by_cases hai : A i
    · exact Or.inr (isolated_forces_singleton hL hi hA hai)
    · apply Or.inl
      refine ⟨?_, ?_⟩
      · intro x hx he
        exact hai (he ▸ hx)
      · intro he
        exact hd.1 (he ▸ hA)
  · intro hA
    rcases hA with ⟨hsub, hne⟩ | he
    · have hEx : ∃ k, k ≠ i ∧ ¬ A k := by
        apply Classical.byContradiction
        intro hn
        apply hne
        apply set_ext
        intro x
        refine ⟨hsub x, ?_⟩
        intro hx
        apply Classical.byContradiction
        intro ha
        exact hn ⟨x, hx, ha⟩
      obtain ⟨k, hki, hka⟩ := hEx
      have hs : sub A (compl (pair i k)) := by
        intro x hx he
        rcases he with hi' | hk'
        · exact hsub x hx hi'
        · exact hka (hk' ▸ hx)
      exact hL _ _ hs (dual_isolated_compl_pair hd hki)
    · exact he ▸ hi.1

/-- Simultaneously remove every isolated positive singleton. -/
def strip (K : Complex α) : Complex α := fun A =>
  K A ∧ ∀ i, isolated K i → ¬ A i

theorem strip_proper {K : Complex α} (h : proper K) : proper (strip K) := by
  rcases h with ⟨he, hu, hl⟩
  refine ⟨⟨he, ?_⟩, ?_, ?_⟩
  · intro i _ hfalse
    exact hfalse
  · intro h
    exact hu h.1
  · intro A B hs hB
    refine ⟨hl _ _ hs hB.1, ?_⟩
    intro i hi ha
    exact hB.2 i hi (hs _ ha)

theorem strip_no_isolated {K : Complex α} (hL : lower K) (j : α) :
    ¬ isolated (strip K) j := by
  classical
  intro hj
  have hKj := hj.1.1
  have hnj : ¬ isolated K j := fun h => hj.1.2 j h rfl
  have hex : ∃ k, k ≠ j ∧ K (pair j k) := by
    apply Classical.byContradiction
    intro hn
    apply hnj
    refine ⟨hKj, ?_⟩
    intro k hk hK
    exact hn ⟨k, hk, hK⟩
  obtain ⟨k, hkj, hK⟩ := hex
  apply hj.2 k hkj
  refine ⟨hK, ?_⟩
  intro i hi hp
  have hpEq := isolated_forces_singleton hL hi hK hp
  have hjEq : j = i := by
    have : pair j k j := Or.inl rfl
    rw [hpEq] at this
    exact this
  have hkEq : k = i := by
    have : pair j k k := Or.inr rfl
    rw [hpEq] at this
    exact this
  exact hkj (hkEq.trans hjEq.symm)

/-- If stripping nonempty isolated positives creates an isolated negative
    label, the original ideal was precisely the opposite-cut exception. -/
theorem strip_dual_isolated_exception {K : Complex α} (hL : lower K)
    (hFour : four α) {i j : α} (hi : isolated K i)
    (hj : isolated (dual (strip K)) j) :
    i = j ∧ K = boundaryPlusSingleton i := by
  classical
  have hij : i = j := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨k, hki, hkj, _⟩ := hFour i j j
    have hC := dual_isolated_compl_pair hj hkj
    have hmem : compl (pair j k) i := by
      intro he
      rcases he with he | he
      · exact hn he
      · exact hki he.symm
    exact hC.2 i hi hmem
  subst j
  refine ⟨rfl, ?_⟩
  have hdual : isolated (dual K) i := by
    refine ⟨?_, ?_⟩
    · intro hKM
      apply hj.1
      refine ⟨hKM, ?_⟩
      intro k hk hmem
      have he := isolated_forces_singleton hL hk hKM hmem
      obtain ⟨l, hli, hlk, _⟩ := hFour i k k
      have hm : compl (singleton i) l := hli
      rw [he] at hm
      exact hlk hm
    · intro k hki hdu
      have h := dual_isolated_compl_pair hj hki
      exact hdu h.1
  exact isolated_both_classification hL hi hdual

end BierCore32

#print axioms BierCore32.dual_proper
#print axioms BierCore32.dual_dual
#print axioms BierCore32.isolated_both_same
#print axioms BierCore32.isolated_both_classification
#print axioms BierCore32.strip_proper
#print axioms BierCore32.strip_no_isolated
#print axioms BierCore32.strip_dual_isolated_exception
