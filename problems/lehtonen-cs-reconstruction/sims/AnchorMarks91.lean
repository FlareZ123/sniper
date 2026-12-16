import BlockMarks45

/-! Strengthening of marked-block coherence: intersecting coherence alone implies
    either all marks are good or they are governed by a unique common anchor.
    Uses the all-size block extension lemmas in BlockMarks45. -/
namespace AnchorMarks91
open BlockMarks45

def IntersectingCoherent {n b : Nat} (q : Block n b → Fin n) : Prop :=
  ∀ I J, Meets I J → ((q I ∈ I ∨ q I ∈ J) ↔ (q J ∈ I ∨ q J ∈ J))

private theorem outside_shorter {α : Type} {l f : List α}
    (hn : l.Nodup) (hl : f.length < l.length) : ∃ x, x ∈ l ∧ x ∉ f := by
  apply Classical.byContradiction
  intro h
  have hsub : l ⊆ f := by
    intro x hx
    apply Classical.byContradiction
    intro hxf
    exact h ⟨x,hx,hxf⟩
  have := hn.length_le_of_subset hsub
  omega

private theorem outside_one {n b : Nat} (hb : 2 ≤ b) (I : Block n b) (a : Fin n) :
    ∃ x, x ∈ I ∧ x ≠ a := by
  obtain ⟨x,hx,hf⟩ := outside_shorter (f:=[a]) I.nodup (by simp [I.length_eq]; omega)
  exact ⟨x,hx,fun h => hf (by simp [h])⟩

private theorem outside_two {n b : Nat} (hb : 3 ≤ b) (I : Block n b) (a d : Fin n) :
    ∃ x, x ∈ I ∧ x ≠ a ∧ x ≠ d := by
  obtain ⟨x,hx,hf⟩ := outside_shorter (f:=[a,d]) I.nodup (by simp [I.length_eq]; omega)
  exact ⟨x,hx,fun h => hf (by simp [h]),fun h => hf (by simp [h])⟩

private def replacePoint {n b : Nat} (I : Block n b) (a c : Fin n)
    (ha : a ∈ I) (hc : c ∉ I) : Block n b where
  elems := c :: I.elems.erase a
  nodup := by
    apply List.nodup_cons.mpr
    exact ⟨fun h => hc (I.nodup.mem_erase_iff.mp h).2, I.nodup.erase a⟩
  length_eq := by
    rw [List.length_cons, List.length_erase_of_mem ha, I.length_eq]
    have hb : 1 ≤ b := by
      have := List.length_pos_of_mem ha
      rw [I.length_eq] at this
      omega
    omega

private theorem mem_replace {n b : Nat} (I : Block n b) (a c : Fin n)
    (ha : a ∈ I) (hc : c ∉ I) (x : Fin n) :
    x ∈ replacePoint I a c ha hc ↔ x = c ∨ (x ≠ a ∧ x ∈ I) := by
  change x ∈ c :: I.elems.erase a ↔ _
  rw [List.mem_cons, I.nodup.mem_erase_iff]
  rfl

/-- A bad mark c under intersecting coherence forces every one-point
    replacement of the bad block by c to be good. -/
theorem replacement_good {n b : Nat} (hb : 3 ≤ b) (hn : b+2 ≤ n)
    (q : Block n b → Fin n) (hco : IntersectingCoherent q)
    (I : Block n b) (hbad : q I ∉ I) (a : Fin n) (ha : a ∈ I) :
    q (replacePoint I a (q I) ha hbad) ∈ replacePoint I a (q I) ha hbad := by
  let c := q I
  have hc : c ∉ I := hbad
  let O := fun (d : Fin n) (hd : d ∈ I) => replacePoint I d c hd hc
  have hm : ∀ (d : Fin n) (hd : d ∈ I) (x : Fin n),
      x ∈ O d hd ↔ x = c ∨ (x ≠ d ∧ x ∈ I) := by
    intro d hd x
    exact mem_replace I d c hd hc x
  have hclosed : ∀ (d : Fin n) (hd : d ∈ I), q (O d hd) ∈ I ∨ q (O d hd) ∈ O d hd := by
    intro d hd
    obtain ⟨y,hy,hyd⟩ := outside_one (by omega) I d
    have hyO : y ∈ O d hd := (hm d hd y).2 (Or.inr ⟨hyd,hy⟩)
    have hcO : c ∈ O d hd := (hm d hd c).2 (Or.inl rfl)
    exact (hco I (O d hd) ⟨y,hy,hyO⟩).mp (Or.inr hcO)
  change q (O a ha) ∈ O a ha
  apply Classical.byContradiction
  intro hbadO
  have hqaI : q (O a ha) ∈ I := (hclosed a ha).resolve_right hbadO
  have hqa : q (O a ha) = a := by
    apply Classical.byContradiction
    intro hne
    exact hbadO ((hm a ha _).2 (Or.inr ⟨hne,hqaI⟩))
  obtain ⟨x,_,hxU⟩ := outside_shorter (l:=List.finRange n) (f:=c::I.elems)
    (List.nodup_finRange n) (by simp [I.length_eq]; omega)
  have hxI : x ∉ I := fun h => hxU (List.mem_cons_of_mem _ h)
  have hxc : x ≠ c := fun h => hxU (by simp [h])
  let K := replacePoint I a x ha hxI
  have hKm : ∀ z, z ∈ K ↔ z = x ∨ (z ≠ a ∧ z ∈ I) := fun z => mem_replace I a x ha hxI z
  have hcK : c ∉ K := by
    intro h
    rcases (hKm c).1 h with h | h
    · exact hxc h.symm
    · exact hc h.2
  have haK : a ∉ K := by
    intro h
    rcases (hKm a).1 h with h | h
    · exact hxI (h ▸ ha)
    · exact h.1 rfl
  have haO : a ∉ O a ha := by
    intro h
    rcases (hm a ha a).1 h with h | h
    · exact hc (h ▸ ha)
    · exact h.1 rfl
  obtain ⟨y,hy,hya⟩ := outside_one (by omega) I a
  have hyK : y ∈ K := (hKm y).2 (Or.inr ⟨hya,hy⟩)
  have hyO : y ∈ O a ha := (hm a ha y).2 (Or.inr ⟨hya,hy⟩)
  have hnotIK : ¬ (q K ∈ I ∨ q K ∈ K) := by
    intro h
    exact ((hco I K ⟨y,hy,hyK⟩).mpr h).elim hc hcK
  have hnotOK : ¬ (q K ∈ O a ha ∨ q K ∈ K) := by
    intro h
    have h' := (hco (O a ha) K ⟨y,hyO,hyK⟩).mpr h
    rw [hqa] at h'
    exact h'.elim haO haK
  obtain ⟨z,hz,hza,hzy⟩ := outside_two hb I a y
  have hzK : z ∈ K := (hKm z).2 (Or.inr ⟨hza,hz⟩)
  have hzO : z ∈ O y hy := (hm y hy z).2 (Or.inr ⟨hzy,hz⟩)
  have hqOy : q (O y hy) ∈ O y hy ∨ q (O y hy) ∈ K := by
    rcases hclosed y hy with h | h
    · by_cases he : q (O y hy) = y
      · exact Or.inr (he.symm ▸ hyK)
      · exact Or.inl ((hm y hy _).2 (Or.inr ⟨he,h⟩))
    · exact Or.inl h
  rcases (hco (O y hy) K ⟨z,hzO,hzK⟩).mp hqOy with h | h
  · rcases (hm y hy _).1 h with h | h
    · exact hnotOK (Or.inl ((hm a ha _).2 (Or.inl h)))
    · exact hnotIK (Or.inl h.2)
  · exact hnotIK (Or.inr h)

/-- The literal all-size anchor classification. No disjoint-pair hypotheses. -/
theorem intersecting_anchor {n b : Nat} (hb : 3 ≤ b) (hn : b+2 ≤ n)
    (q : Block n b → Fin n) (hco : IntersectingCoherent q)
    (I : Block n b) (hbad : q I ∉ I) :
    ∀ J : Block n b, (q I ∈ J → q J ∈ J) ∧ (q I ∉ J → q J = q I) := by
  let c := q I
  have hc : c ∉ I := hbad
  let O := fun (a : Fin n) (ha : a ∈ I) => replacePoint I a c ha hc
  have hm : ∀ (a : Fin n) (ha : a ∈ I) (x : Fin n),
      x ∈ O a ha ↔ x = c ∨ (x ≠ a ∧ x ∈ I) := by
    intro a ha x
    exact mem_replace I a c ha hc x
  have hgoodO : ∀ (a : Fin n) (ha : a ∈ I), q (O a ha) ∈ O a ha := by
    intro a ha
    exact replacement_good hb hn q hco I hbad a ha
  have hgood : ∀ J : Block n b, c ∈ J → q J ∈ J := by
    intro J hcJ
    apply Classical.byContradiction
    intro hbadJ
    have hall : ∀ (a : Fin n) (ha : a ∈ I), q J ∈ O a ha := by
      intro a ha
      have hcO : c ∈ O a ha := (hm a ha c).2 (Or.inl rfl)
      exact ((hco (O a ha) J ⟨c,hcO,hcJ⟩).mp (Or.inl (hgoodO a ha))).resolve_right hbadJ
    obtain ⟨a,ha,_⟩ := outside_one (by omega) I c
    rcases (hm a ha _).1 (hall a ha) with h | h
    · exact hbadJ (h.symm ▸ hcJ)
    · have hqI : q J ∈ I := h.2
      have h' := (hm (q J) hqI (q J)).1 (hall (q J) hqI)
      rcases h' with h' | h'
      · exact hbadJ (h'.symm ▸ hcJ)
      · exact h'.1 rfl
  have hbadanchor : ∀ J : Block n b, q J ∉ J → q J = c := by
    intro J hbadJ
    apply Classical.byContradiction
    intro hne
    obtain ⟨x,hx,hxq⟩ := outside_one (by omega) J (q J)
    obtain ⟨K,hsub,hqK⟩ := extend_avoid_one (n:=n) (b:=b) (by omega)
      [c,x] (by simp; omega) (c:=q J) (by simp [hne, Ne.symm hxq])
    have hcK : c ∈ K := hsub (by simp)
    have hxK : x ∈ K := hsub (by simp)
    have h := (hco K J ⟨x,hxK,hx⟩).mp (Or.inl (hgood K hcK))
    exact h.elim hqK hbadJ
  intro J
  refine ⟨hgood J, ?_⟩
  intro hcJ
  obtain ⟨x,hx,hxc⟩ := outside_one (by omega) I c
  obtain ⟨y,hy,hyc⟩ := outside_one (by omega) J c
  obtain ⟨K,hsub,hcK⟩ := extend_avoid_one (n:=n) (b:=b) (by omega)
    [x,y] (by simp; omega) (c:=c) (by simp [Ne.symm hxc,Ne.symm hyc])
  have hxK : x ∈ K := hsub (by simp)
  have hyK : y ∈ K := hsub (by simp)
  have hbadK : q K ∉ K := by
    intro hk
    exact ((hco I K ⟨x,hx,hxK⟩).mpr (Or.inr hk)).elim hc hcK
  have hqK : q K = c := hbadanchor K hbadK
  have hbadJ : q J ∉ J := by
    intro hj
    have h := (hco K J ⟨y,hyK,hy⟩).mpr (Or.inr hj)
    rw [hqK] at h
    exact h.elim hcK hcJ
  exact hbadanchor J hbadJ

/-- Any bad mark yields a shared mismatch, either on an intersecting pair or
    on a disjoint pair whose other mark is good. This eliminates the need
    to classify distinct mismatches in order to obtain one shared mismatch. -/
theorem shared_mismatch {n b : Nat} (hb : 3 ≤ b) (hn : 2*b ≤ n)
    (q : Block n b → Fin n) (I : Block n b) (hbad : q I ∉ I) :
    (¬ IntersectingCoherent q) ∨ ∃ J : Block n b,
      Apart I J ∧ q I ∈ J ∧ q J ∈ J := by
  by_cases hco : IntersectingCoherent q
  · obtain ⟨J,hapart,hqJ⟩ := disjoint_block hn (by omega) I (q I) hbad
    exact Or.inr ⟨J,hapart,hqJ,(intersecting_anchor hb (by omega) q hco I hbad J).1 hqJ⟩
  · exact Or.inl hco

#print axioms replacement_good
#print axioms intersecting_anchor
#print axioms shared_mismatch
end AnchorMarks91
