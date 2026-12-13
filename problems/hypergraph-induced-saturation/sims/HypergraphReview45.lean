import Std

/-! Independent semantic core for Bonamy et al., Conjecture 8.5.
   No mathlib, no native_decide, no admitted theorems. -/
namespace HypergraphReview45
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- A countable bag has a member outside any finite forbidden list.
theorem choose_outside {V : Type} (e : Nat → V) (he : Function.Injective e) (l : List V) :
    ∃ k, e k ∉ l := by
  classical
  apply Classical.byContradiction
  intro h
  have hall : ∀ k, e k ∈ l := by
    intro k
    apply Classical.byContradiction
    intro hk
    exact h ⟨k,hk⟩
  let t := (List.range (l.length+1)).map e
  have hn : t.Nodup := by
    unfold t List.Nodup
    rw [List.pairwise_map]
    apply List.Pairwise.imp _ List.nodup_range
    intro x y hxy hEq
    exact hxy (he hEq)
  have hs : t ⊆ l := by
    intro v hv
    unfold t at hv
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp hv
    exact hall k
  have hlen := hn.length_le_of_subset hs
  simp [t] at hlen
  omega

-- The finite list bad(v) includes every other vertex sharing any
-- changed k-set with v.  This encoding follows from local finiteness.
def SafeTail {V : Type} (bad : V → List V) (chosen : List V) : List V → Prop
  | [] => True
  | x::xs => x ∉ chosen ∧ (∀ y ∈ chosen, x ∉ bad y) ∧ SafeTail bad (x::chosen) xs

-- An ordered family of representatives, one from each countably infinite bag.
def BagPicks {V : Type} : List (Nat → V) → List V → Prop
  | [], [] => True
  | e::es, x::xs => (∃ k, e k = x) ∧ BagPicks es xs
  | _, _ => False

theorem choose_tail {V : Type} (bad : V → List V) (bags : List (Nat → V))
    (hinj : ∀ e ∈ bags, Function.Injective e) (roots : List V) :
    ∃ xs, BagPicks bags xs ∧ SafeTail bad roots xs := by
  induction bags generalizing roots with
  | nil => exact ⟨[],trivial,trivial⟩
  | cons e es ih =>
    let forbidden := roots ++ roots.flatMap bad
    obtain ⟨k,hk⟩ := choose_outside e (hinj e (by simp)) forbidden
    let x := e k
    have hx : x ∉ roots := fun h => hk (List.mem_append_left _ h)
    have hb : ∀ y ∈ roots, x ∉ bad y := by
      intro y hy hxy
      exact hk (List.mem_append_right _ (List.mem_flatMap.mpr ⟨y,hy,hxy⟩))
    obtain ⟨xs,hp,hs⟩ := ih (fun f hf => hinj f (by simp [hf])) (x::roots)
    refine ⟨x::xs, ?_, ?_⟩
    · exact ⟨⟨k,rfl⟩,hp⟩
    · exact ⟨hx,hb,hs⟩

-- If a changed set has at least two vertices, is contained in the
-- chosen transversal, and contains a nonroot, the last nonroot cannot
-- share it with any earlier vertex.  We represent a k-set by a Nodup list.
def CoversChanged {V : Type} (bad : V → List V) (changed : List V → Prop) : Prop :=
    ∀ s, changed s → ∀ u ∈ s, ∀ v ∈ s, u ≠ v → v ∈ bad u

theorem safe_tail_nodup {V : Type} (bad : V → List V) (roots xs : List V)
    (hr : roots.Nodup) (hs : SafeTail bad roots xs) : (xs.reverse ++ roots).Nodup := by
  induction xs generalizing roots with
  | nil => simpa using hr
  | cons x xs ih =>
    have h := ih (x::roots) (List.nodup_cons.mpr ⟨hs.1,hr⟩) hs.2.2
    simpa [List.reverse_cons,List.append_assoc] using h

-- This is stronger than the "last selected" informal proof: every changed
-- list of at least two distinct vertices contained in the transversal lies
-- wholly in the roots.  There is no assumption that its first changed set
-- meets the roots, so changes entirely in the new bags are covered.
theorem no_other_change {V : Type} (bad : V → List V) (changed : List V → Prop)
    (hc : CoversChanged bad changed) (roots xs s : List V)
    (hs : SafeTail bad roots xs) (hsub : s ⊆ xs ++ roots)
    (hn : s.Nodup) (hlen : 2 ≤ s.length) (hchg : changed s) : s ⊆ roots := by
  induction xs generalizing roots with
  | nil => simpa using hsub
  | cons x xs ih =>
    have hsub' : s ⊆ xs ++ (x::roots) := by
      intro v hv
      have hm := hsub hv
      simp only [List.cons_append,List.mem_cons,List.mem_append] at hm ⊢
      rcases hm with he | hm
      · exact Or.inr (Or.inl he)
      · rcases hm with he | he
        · exact Or.inl he
        · exact Or.inr (Or.inr he)
    have hsr := ih (x::roots) hs.2.2 hsub'
    have hxn : x ∉ s := by
      intro hxm
      have hex : ∃ v, v ∈ s ∧ v ≠ x := by
        apply Classical.byContradiction
        intro hnone
        have hsx : s ⊆ [x] := by
          intro v hv
          have he : v = x := by
            apply Classical.byContradiction
            intro hn'
            exact hnone ⟨v,hv,hn'⟩
          simp [he]
        have hl := hn.length_le_of_subset hsx
        simp at hl
        omega
      obtain ⟨v,hv,hvx⟩ := hex
      have hvr : v ∈ roots := by
        have hm := hsr hv
        simp [hvx] at hm
        exact hm
      exact hs.2.1 v hvr (hc s hchg v hv x hxm hvx)
    intro v hv
    have hm := hsr hv
    rcases List.mem_cons.mp hm with he | hr
    · exact False.elim (hxn (he ▸ hv))
    · exact hr

-- A literal k-set can be represented by an unordered (Nodup) list of
-- length k.  If k roots are fixed and every changed k-set in a witness
-- lies inside them, then the only changed k-set is the root set itself.
theorem change_is_root {V : Type} (bad : V → List V) (changed : List V → Prop)
    (hc : CoversChanged bad changed) (roots xs s : List V)
    (hs : SafeTail bad roots xs) (hsub : s ⊆ xs ++ roots)
    (hn : s.Nodup) (hr : roots.Nodup) (hlen : 2 ≤ s.length)
    (heq : s.length = roots.length) (hchg : changed s) : s.Perm roots := by
  classical
  have hsr := no_other_change bad changed hc roots xs s hs hsub hn hlen hchg
  apply (List.perm_ext_iff_of_nodup hn hr).mpr
  intro v
  constructor
  · exact fun hx => hsr hx
  · intro hv
    apply Classical.byContradiction
    intro hnot
    have hse : s ⊆ roots.erase v := by
      intro u hu
      have hne : u ≠ v := fun h => hnot (h ▸ hu)
      exact (List.mem_erase_of_ne hne).mpr (hsr hu)
    have hle := hn.length_le_of_subset hse
    rw [List.length_erase] at hle
    simp [hv] at hle
    omega

-- Generic shadow condition for gluing, expressed on ordered triples of
-- distinct vertices.  A pair is c-monochromatic when all its extensions
-- have color c.  Such a pair cannot contain a universal-shadow vertex.
def MonoPair {V C : Type} (H : V → V → V → C) (c : C) (u v : V) : Prop :=
    ∀ w, w ≠ u → w ≠ v → H u v w = c

def Shadow {V C : Type} (H : V → V → V → C) (c : C) (u : V) : Prop :=
    ∀ v, v ≠ u → ¬ MonoPair H c u v

-- The three regions are encoded by 0 (root), 1 (old-exclusive),
-- and 2 (new-exclusive).  Every pair crossing exclusive regions has
-- all its triples in the background color, even with a root as third vertex.
theorem crossing_shadow_roots {V C : Type} (H : V → V → V → C) (c : C)
    (side : V → Fin 3) (old new : V) (ho : side old = 1) (hn : side new = 2)
    (hcross : ∀ u v, (side u = 1 ∧ side v = 2) ∨ (side u = 2 ∧ side v = 1) → MonoPair H c u v)
    (u : V) (hu : Shadow H c u) : side u = 0 := by
  have hne1 : side u ≠ 1 := by
    intro h
    have he : new ≠ u := by intro e; rw [e,h] at hn; contradiction
    exact hu new he (hcross u new (Or.inl ⟨h,hn⟩))
  have hne2 : side u ≠ 2 := by
    intro h
    have he : old ≠ u := by intro e; rw [e,h] at ho; contradiction
    exact hu old he (hcross u old (Or.inr ⟨h,ho⟩))
  have h : (side u).val < 3 := (side u).isLt
  apply Fin.ext
  have h1 : (side u).val ≠ 1 := fun e => hne1 (Fin.ext e)
  have h2 : (side u).val ≠ 2 := fun e => hne2 (Fin.ext e)
  omega

#print axioms choose_outside
#print axioms choose_tail
#print axioms safe_tail_nodup
#print axioms no_other_change
#print axioms change_is_root
#print axioms crossing_shadow_roots
end HypergraphReview45
