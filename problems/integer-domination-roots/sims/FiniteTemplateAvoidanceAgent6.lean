import Std

/-! Finite selection step used in the shifted-cyclotomic construction.
The roots need not be distinct in the list. Each root forbids at most one
candidate; a list of strictly more distinct candidates has a good member. -/
theorem finiteTemplateAvoidance {α β : Type} [DecidableEq α]
    (candidates : List α) (roots : List β) (bad : β → α → Prop)
    (hn : candidates.Nodup) (hs : roots.length < candidates.length)
    (hu : ∀ r ∈ roots, ∀ a b, bad r a → bad r b → a = b) :
    ∃ a ∈ candidates, ∀ r ∈ roots, ¬ bad r a := by
  classical
  induction roots generalizing candidates with
  | nil =>
    cases candidates with
    | nil => simp at hs
    | cons a rest => exact ⟨a, by simp, by simp⟩
  | cons r rs ih =>
    have htail : ∀ s ∈ rs, ∀ a b, bad s a → bad s b → a = b := by
      intro s h a b ha hb
      exact hu s (List.mem_cons.mpr (Or.inr h)) a b ha hb
    by_cases hex : ∃ a ∈ candidates, bad r a
    · obtain ⟨a, ha, hbad⟩ := hex
      have hn' : (candidates.erase a).Nodup :=
        List.Nodup.sublist List.erase_sublist hn
      have hs' : rs.length < (candidates.erase a).length := by
        rw [List.length_erase_of_mem ha]
        simp only [List.length_cons] at hs
        omega
      obtain ⟨b, hb, hgood⟩ := ih (candidates.erase a) hn' hs' htail
      refine ⟨b, List.mem_of_mem_erase hb, ?_⟩
      intro s hsx hbs
      rcases List.mem_cons.mp hsx with heq | hmem
      · subst s
        have hab : a = b := hu r (by simp) a b hbad hbs
        subst b
        exact hn.not_mem_erase hb
      · exact hgood s hmem hbs
    · have hs' : rs.length < candidates.length := by
        simp only [List.length_cons] at hs
        omega
      obtain ⟨b, hb, hgood⟩ := ih candidates hn hs' htail
      refine ⟨b, hb, ?_⟩
      intro s hsx hbs
      rcases List.mem_cons.mp hsx with heq | hmem
      · subst s
        exact hex ⟨b, hb, hbs⟩
      · exact hgood s hmem hbs

-- The numerical minimization step in Section 9, independent of graph algebra.
theorem exactDominationMinimum (C t u : Nat) (h : 1 ≤ t + u) :
    min (C + 2 * (t + u)) (C + t + u + 1) = C + t + u + 1 := by
  omega

#print axioms finiteTemplateAvoidance
#print axioms exactDominationMinimum
