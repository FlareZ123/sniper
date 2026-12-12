import Std

namespace CriticSymmetricRestricted

-- A finite-list counting lemma. R need only contain every restricted sum.
theorem reflection_count {α : Type} [BEq α] [LawfulBEq α]
    (op : α → α → α) (reflect : α → α) (A B R : List α) (x : α)
    (hA : A.Nodup) (hB : B.Nodup) (hxA : x ∈ A) (hxB : x ∈ B)
    (hleft : ∀ a a' b, op a b = op a' b → a = a')
    (hright : ∀ a b b', op a b = op a b' → b = b')
    (hsym : ∀ a ∈ A, reflect a ∈ A)
    (hbridge : ∀ a b, op a x = op (reflect x) b →
      op (reflect a) b = op x x)
    (hunique : ∀ a ∈ A, ∀ b ∈ B, op a b = op x x → b = x)
    (hcover : ∀ a ∈ A, ∀ b ∈ B, a ≠ b → op a b ∈ R) :
    A.length + B.length ≤ R.length + 3 := by
  let c := reflect x
  let A' := A.erase x
  let B' := (B.erase x).erase c
  let L := A'.map (fun a => op a x)
  let K := B'.map (fun b => op c b)
  have hAn : A'.Nodup := hA.erase x
  have hBn : B'.Nodup := (hB.erase x).erase c
  have hLn : L.Nodup := by
    change List.Pairwise (· ≠ ·) (A'.map (fun a => op a x))
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun h eq => h (hleft _ _ _ eq)) hAn
  have hKn : K.Nodup := by
    change List.Pairwise (· ≠ ·) (B'.map (fun b => op c b))
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun h eq => h (hright _ _ _ eq)) hBn
  have ha0 : x ∉ A' := hA.not_mem_erase
  have hb0 : x ∉ B' := fun h => hB.not_mem_erase (List.mem_of_mem_erase h)
  have hbc : c ∉ B' := (hB.erase x).not_mem_erase
  have haMem : ∀ a ∈ A', a ∈ A := fun _ h => List.mem_of_mem_erase h
  have hbMem : ∀ b ∈ B', b ∈ B := fun _ h =>
    List.mem_of_mem_erase (List.mem_of_mem_erase h)
  have hdisj : ∀ u ∈ L, ∀ v ∈ K, u ≠ v := by
    intro u hu v hv eq
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hu
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hv
    have hbEq : b = x := hunique (reflect a) (hsym a (haMem a ha)) b
      (hbMem b hb) (hbridge a b eq)
    exact hb0 (hbEq ▸ hb)
  have hN : (L ++ K).Nodup := List.nodup_append.mpr ⟨hLn, hKn, hdisj⟩
  have hSub : L ++ K ⊆ R := by
    intro u hu
    rcases List.mem_append.mp hu with hu | hu
    · obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hu
      apply hcover a (haMem a ha) x hxB
      intro eq
      exact ha0 (eq ▸ ha)
    · obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hu
      apply hcover c (hsym x hxA) b (hbMem b hb)
      intro eq
      exact hbc (eq.symm ▸ hb)
  have hlen := hN.length_le_of_subset hSub
  have hAL : A'.length = A.length - 1 := List.length_erase_of_mem hxA
  have hBL : (B.erase x).length = B.length - 1 := List.length_erase_of_mem hxB
  have hB2 : (B.erase x).length ≤ B'.length + 1 := by
    change (B.erase x).length ≤ ((B.erase x).erase c).length + 1
    rw [List.length_erase (a := c) (l := B.erase x)]
    split <;> omega
  change (A'.map (fun a => op a x) ++ B'.map (fun b => op c b)).length ≤ R.length at hlen
  simp only [List.length_append, List.length_map] at hlen
  omega

-- Instantiate the reflection bridge using only explicit abelian-group laws.
theorem centrally_symmetric_restricted_bound {α : Type} [BEq α] [LawfulBEq α]
    (op : α → α → α) [Std.Associative op] [Std.Commutative op]
    (zero : α) (neg : α → α) (A B R : List α) (t : α)
    (hzero : ∀ a, op a zero = a) (hneg : ∀ a, op a (neg a) = zero)
    (hdouble : ∀ a b, op a a = op b b → a = b)
    (hA : A.Nodup) (hB : B.Nodup)
    (hsym : ∀ a ∈ A, op t (neg a) ∈ A)
    (hcover : ∀ a ∈ A, ∀ b ∈ B, a ≠ b → op a b ∈ R)
    (hmissing : ∃ a ∈ A, ∃ b ∈ B, op a b ∉ R) :
    A.length + B.length ≤ R.length + 3 := by
  obtain ⟨x, hxA, y, hyB, hmiss⟩ := hmissing
  have hxy : x = y := by
    by_cases h : x = y
    · exact h
    · exact False.elim (hmiss (hcover x hxA y hyB h))
  subst y
  have hleft : ∀ a a' b, op a b = op a' b → a = a' := by
    intro a a' b eq
    calc
      a = op a (op b (neg b)) := by rw [hneg, hzero]
      _ = op (op a b) (neg b) := by ac_rfl
      _ = op (op a' b) (neg b) := by rw [eq]
      _ = op a' (op b (neg b)) := by ac_rfl
      _ = a' := by rw [hneg, hzero]
  have hright : ∀ a b b', op a b = op a b' → b = b' := by
    intro a b b' eq
    apply hleft b b' a
    calc
      op b a = op a b := by ac_rfl
      _ = op a b' := eq
      _ = op b' a := by ac_rfl
  have hbridge : ∀ a b, op a x = op (op t (neg x)) b →
      op (op t (neg a)) b = op x x := by
    intro a b eq
    calc
      op (op t (neg a)) b = op (op (op t (neg a)) b) (op x (neg x)) := by rw [hneg, hzero]
      _ = op (op (op t (neg x)) b) (op x (neg a)) := by ac_rfl
      _ = op (op a x) (op x (neg a)) := by rw [← eq]
      _ = op (op x x) (op a (neg a)) := by ac_rfl
      _ = op x x := by rw [hneg, hzero]
  have huniq : ∀ a ∈ A, ∀ b ∈ B, op a b = op x x → b = x := by
    intro a ha b hb eq
    have hab : a = b := by
      by_cases h : a = b
      · exact h
      · exact False.elim (hmiss (eq ▸ hcover a ha b hb h))
    subst a
    exact hdouble b x eq
  exact reflection_count op (fun a => op t (neg a)) A B R x hA hB hxA hyB
    hleft hright hsym hbridge huniq hcover

#print axioms reflection_count
#print axioms centrally_symmetric_restricted_bound

end CriticSymmetricRestricted
