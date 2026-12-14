import Lean

/- The exact identity-level injection behind the A29 endpoint-range bound. -/

def extras (S : Nat → List Nat) (pick : Nat → Nat) (b : Nat) : List Nat :=
  (S b).erase (pick b)

theorem not_mem_erase_of_nodup (xs : List Nat) (a : Nat)
    (hn : xs.Nodup) (ha : a ∈ xs) : a ∉ xs.erase a := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hcons := List.nodup_cons.mp hn
    by_cases hxa : x = a
    · subst x
      simp [List.erase_cons_head, hcons.1]
    · rw [List.erase_cons]
      have hax : a ≠ x := Ne.symm hxa
      have ha' : a ∈ xs := by simpa [hax] using ha
      have ih' := ih hcons.2 ha'
      simp [hxa, hax, ih']

/--
For pairwise-disjoint candidate token lists S b, a reference choice pick b
selects the one exterior token assigned to each endpoint. Every other token
in that range is internal. The disjoint union of these leftovers injects into
the internal token list, so the sum of the range excesses is at most its size.
Tokens are identities (e.g. word positions), not their numerical values.
-/
theorem endpoint_excess_le_internal
    (B : List Nat) (S : Nat → List Nat) (pick : Nat → Nat) (I : List Nat)
    (hB : B.Nodup)
    (hS : ∀ b ∈ B, (S b).Nodup)
    (hdisj : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' →
      ∀ t, t ∈ S b → t ∈ S b' → False)
    (hpick : ∀ b ∈ B, pick b ∈ S b)
    (hextra : ∀ b ∈ B, ∀ t ∈ S b, t ≠ pick b → t ∈ I) :
    (B.map fun b => (S b).length - 1).sum ≤ I.length := by
  let E : Nat → List Nat := fun b => extras S pick b
  have hflat : (B.flatMap E).Nodup := by
    induction B with
    | nil => simp
    | cons b bs ih =>
      have hbB : b ∉ bs := (List.nodup_cons.mp hB).1
      have hbs : bs.Nodup := (List.nodup_cons.mp hB).2
      have hSbs : ∀ b' ∈ bs, (S b').Nodup := by
        intro b' hb'
        exact hS b' (by simp [hb'])
      have hdisjbs : ∀ b' ∈ bs, ∀ b'' ∈ bs, b' ≠ b'' →
          ∀ t, t ∈ S b' → t ∈ S b'' → False := by
        intro b' hb' b'' hb'' hne t ht ht'
        exact hdisj b' (by simp [hb']) b'' (by simp [hb'']) hne t ht ht'
      have hpickbs : ∀ b' ∈ bs, pick b' ∈ S b' := by
        intro b' hb'
        exact hpick b' (by simp [hb'])
      have hextrabs : ∀ b' ∈ bs, ∀ t ∈ S b', t ≠ pick b' → t ∈ I := by
        intro b' hb' t ht hne
        exact hextra b' (by simp [hb']) t ht hne
      have hbsE : (bs.flatMap E).Nodup := ih hbs hSbs hdisjbs hpickbs hextrabs
      have hEb : (E b).Nodup := by
        exact List.Nodup.sublist List.erase_sublist (hS b (by simp))
      apply List.nodup_append.mpr
      refine ⟨hEb, hbsE, ?_⟩
      intro t ht u hu htu
      rcases List.mem_flatMap.mp hu with ⟨b', hb', huE⟩
      have hne : b ≠ b' := by
        intro hEq
        subst b'
        exact hbB hb'
      have htS : t ∈ S b := List.Sublist.subset List.erase_sublist ht
      have huS : u ∈ S b' := List.Sublist.subset List.erase_sublist huE
      subst u
      exact hdisj b (by simp) b' (by simp [hb']) hne t htS huS
  have hsub : B.flatMap E ⊆ I := by
    intro t ht
    rcases List.mem_flatMap.mp ht with ⟨b, hb, htE⟩
    have htS : t ∈ S b := List.Sublist.subset List.erase_sublist htE
    have hne : t ≠ pick b := by
      intro heq
      subst t
      exact not_mem_erase_of_nodup (S b) (pick b) (hS b hb) (hpick b hb) htE
    exact hextra b hb t htS hne
  have hlen : (B.flatMap E).length = (B.map fun b => (S b).length - 1).sum := by
    rw [List.length_flatMap]
    congr 1
    apply List.map_congr_left
    intro b hb
    simp [E, extras, List.length_erase_of_mem (hpick b hb)]
  calc
    (B.map fun b => (S b).length - 1).sum = (B.flatMap E).length := hlen.symm
    _ ≤ I.length := hflat.length_le_of_subset hsub
