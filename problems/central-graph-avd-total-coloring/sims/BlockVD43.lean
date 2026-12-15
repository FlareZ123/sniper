import Std

/-! Universal block-gluing theorem for literal central-graph rows. A local
certificate on a vertex/color set P has proper rows, a missing-label
permutation, consistent direct edges, and proper distinct subdivision
palettes. The local certificate deliberately does not require distinct
degree-two and original palettes (a triangular piece has order three).
This theorem works for any two pieces meeting in at most one vertex. -/

namespace BlockVD

variable {V : Type}

def Inside (P : V → Prop) (u v : V) : Prop := P u ∧ P v ∧ u ≠ v

def Red (P : V → Prop) (D : V → V → Prop) (u v : V) : Prop :=
  Inside P u v ∧ ¬ D u v

def PairEq (a b c d : V) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem pair_mem {P : V → Prop} {a b c d : V}
    (h : PairEq a b c d) (hc : P c) (hd : P d) : P a ∧ P b := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact ⟨hc,hd⟩
  · exact ⟨hd,hc⟩

theorem pair_symm {a b c d : V} (h : PairEq a b c d) : PairEq c d a b := by
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · exact Or.inl ⟨h₁.symm,h₂.symm⟩
  · exact Or.inr ⟨h₂.symm,h₁.symm⟩

structure LocalVD (P : V → Prop) (D : V → V → Prop)
    (r : V → V → V) (m : V → V) : Prop where
  direct_inside : ∀ u v, D u v → Inside P u v
  direct_symm : ∀ u v, D u v → D v u
  miss_mem : ∀ u, P u → P (m u)
  miss_inj : ∀ u v, P u → P v → m u = m v → u = v
  row_mem : ∀ u v, Inside P u v → P (r u v)
  row_avoid : ∀ u v, Inside P u v → r u v ≠ m u
  row_inj : ∀ u v w, Inside P u v → Inside P u w →
    r u v = r u w → v = w
  row_cover : ∀ u c, P u → P c → c ≠ m u →
    ∃ v, Inside P u v ∧ r u v = c
  direct_ok : ∀ u v, D u v → r u v = r v u
  red_ok : ∀ u v, Red P D u v → r u v ≠ r v u
  red_unique : ∀ u v x y, Red P D u v → Red P D x y →
    PairEq (r u v) (r v u) (r x y) (r y x) → PairEq u v x y

def Union (A B : V → Prop) (u : V) : Prop := A u ∨ B u
def UnionD (D E : V → V → Prop) (u v : V) : Prop := D u v ∨ E u v

def MeetOne (A B : V → Prop) : Prop :=
  ∀ u v, A u → B u → A v → B v → u = v

noncomputable def glueRow (A B : V → Prop) (r s : V → V → V) (u v : V) : V :=
  by classical exact if A u ∧ A v then r u v else if B u ∧ B v then s u v else v

noncomputable def glueMiss (A : V → Prop) (m k : V → V) (u : V) : V :=
  by classical exact if A u then m u else k u

theorem glue_a {A B : V → Prop} {r s : V → V → V} {u v : V}
    (hu : A u) (hv : A v) : glueRow A B r s u v = r u v := by
  classical
  simp [glueRow, hu, hv]

theorem glue_b {A B : V → Prop} {r s : V → V → V} {u v : V}
    (h : ¬ (A u ∧ A v)) (hu : B u) (hv : B v) :
    glueRow A B r s u v = s u v := by
  classical
  simp [glueRow, h, hu, hv]

theorem glue_cross {A B : V → Prop} {r s : V → V → V} {u v : V}
    (ha : ¬ (A u ∧ A v)) (hb : ¬ (B u ∧ B v)) :
    glueRow A B r s u v = v := by
  classical
  simp [glueRow, ha, hb]

theorem not_both_inside {A B : V → Prop} (ho : MeetOne A B) {u v : V}
    (h : Inside B u v) : ¬ (A u ∧ A v) := by
  intro ⟨hu,hv⟩
  exact h.2.2 (ho u v hu h.1 hv h.2.1)

theorem inside_flip {P : V → Prop} {u v : V} (h : Inside P u v) :
    Inside P v u := ⟨h.2.1,h.1,Ne.symm h.2.2⟩

theorem miss_outside {A B : V → Prop} {E : V → V → Prop}
    {s : V → V → V} {k : V → V}
    (hb : LocalVD B E s k)
    (hf : ∀ u, A u → B u → k u = u)
    {u : V} (hu : B u) (hna : ¬ A u) : ¬ A (k u) := by
  intro h
  have hk := hb.miss_mem u hu
  have hfix := hf (k u) h hk
  have he := hb.miss_inj u (k u) hu hk hfix.symm
  exact hna (he ▸ h)

theorem b_row_outside {A B : V → Prop} {E : V → V → Prop}
    {s : V → V → V} {k : V → V}
    (hb : LocalVD B E s k) (ho : MeetOne A B)
    (hf : ∀ u, A u → B u → k u = u)
    {u v : V} (hu : A u) (h : Inside B u v) : ¬ A (s u v) := by
  intro hs
  have hsb := hb.row_mem u v h
  have he := ho u (s u v) hu h.1 hs hsb
  have hfix := hf u hu h.1
  exact hb.row_avoid u v h (he.symm.trans hfix.symm)

theorem glue_miss_mem {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    {u : V} (hu : Union A B u) : Union A B (glueMiss A m k u) := by
  classical
  by_cases h : A u
  · exact Or.inl (by simpa [glueMiss,h] using ha.miss_mem u h)
  · have hh : B u := hu.resolve_left h
    exact Or.inr (by simpa [glueMiss,h] using hb.miss_mem u hh)

theorem glue_miss_inj {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    (hf : ∀ u, A u → B u → k u = u)
    {u v : V} (hu : Union A B u) (hv : Union A B v)
    (he : glueMiss A m k u = glueMiss A m k v) : u = v := by
  classical
  by_cases h : A u <;> by_cases i : A v
  · exact ha.miss_inj u v h i (by simpa [glueMiss,h,i] using he)
  · have hvb := hv.resolve_left i
    have hh : m u = k v := by simpa [glueMiss,h,i] using he
    exact False.elim (miss_outside hb hf hvb i (hh ▸ ha.miss_mem u h))
  · have hub := hu.resolve_left h
    have hh : k u = m v := by simpa [glueMiss,h,i] using he
    exact False.elim (miss_outside hb hf hub h (hh.symm ▸ ha.miss_mem v i))
  · exact hb.miss_inj u v (hu.resolve_left h) (hv.resolve_left i)
      (by simpa [glueMiss,h,i] using he)

-- Each original row decomposes into disjoint color blocks. At an overlap
-- vertex the B-block avoids the shared label, since k fixes that vertex.
theorem glue_row_properties {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    (ho : MeetOne A B) (hf : ∀ u, A u → B u → k u = u)
    {u v : V} (h : Inside (Union A B) u v) :
    Union A B (glueRow A B r s u v) ∧
    glueRow A B r s u v ≠ glueMiss A m k u := by
  classical
  by_cases ua : A u
  · by_cases va : A v
    · have hA : Inside A u v := ⟨ua,va,h.2.2⟩
      rw [glue_a ua va]
      refine ⟨Or.inl (ha.row_mem u v hA),?_⟩
      simpa [glueMiss,ua] using ha.row_avoid u v hA
    · have vb := h.2.1.resolve_left va
      by_cases ub : B u
      · have hB : Inside B u v := ⟨ub,vb,h.2.2⟩
        rw [glue_b (fun z => va z.2) ub vb]
        refine ⟨Or.inr (hb.row_mem u v hB),?_⟩
        simp [glueMiss,ua]
        intro he
        exact b_row_outside hb ho hf ua hB (he.symm ▸ ha.miss_mem u ua)
      · rw [glue_cross (fun z => va z.2) (fun z => ub z.1)]
        refine ⟨Or.inr vb,?_⟩
        simp [glueMiss,ua]
        intro he
        exact va (he.symm ▸ ha.miss_mem u ua)
  · have ub := h.1.resolve_left ua
    by_cases vb : B v
    · have hB : Inside B u v := ⟨ub,vb,h.2.2⟩
      rw [glue_b (fun z => ua z.1) ub vb]
      exact ⟨Or.inr (hb.row_mem u v hB),by simpa [glueMiss,ua] using hb.row_avoid u v hB⟩
    · have va := h.2.1.resolve_right vb
      rw [glue_cross (fun z => ua z.1) (fun z => vb z.2)]
      refine ⟨Or.inl va,?_⟩
      simp [glueMiss,ua]
      intro he
      exact vb (he.symm ▸ hb.miss_mem u ub)

theorem glue_row_inj {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    (ho : MeetOne A B) (hf : ∀ u, A u → B u → k u = u)
    {u v w : V} (hv : Inside (Union A B) u v)
    (hw : Inside (Union A B) u w)
    (he : glueRow A B r s u v = glueRow A B r s u w) : v = w := by
  classical
  by_cases ua : A u
  · by_cases va : A v <;> by_cases wa : A w
    · rw [glue_a ua va,glue_a ua wa] at he
      exact ha.row_inj u v w ⟨ua,va,hv.2.2⟩ ⟨ua,wa,hw.2.2⟩ he
    · have wb := hw.2.1.resolve_left wa
      rw [glue_a ua va] at he
      have hmem := ha.row_mem u v ⟨ua,va,hv.2.2⟩
      by_cases ub : B u
      · rw [glue_b (fun z => wa z.2) ub wb] at he
        exact False.elim (b_row_outside hb ho hf ua ⟨ub,wb,hw.2.2⟩ (he ▸ hmem))
      · rw [glue_cross (fun z => wa z.2) (fun z => ub z.1)] at he
        exact False.elim (wa (he ▸ hmem))
    · have vb := hv.2.1.resolve_left va
      rw [glue_a ua wa] at he
      have hmem := ha.row_mem u w ⟨ua,wa,hw.2.2⟩
      by_cases ub : B u
      · rw [glue_b (fun z => va z.2) ub vb] at he
        exact False.elim (b_row_outside hb ho hf ua ⟨ub,vb,hv.2.2⟩ (he.symm ▸ hmem))
      · rw [glue_cross (fun z => va z.2) (fun z => ub z.1)] at he
        exact False.elim (va (he.symm ▸ hmem))
    · have vb := hv.2.1.resolve_left va
      have wb := hw.2.1.resolve_left wa
      by_cases ub : B u
      · rw [glue_b (fun z => va z.2) ub vb,glue_b (fun z => wa z.2) ub wb] at he
        exact hb.row_inj u v w ⟨ub,vb,hv.2.2⟩ ⟨ub,wb,hw.2.2⟩ he
      · rw [glue_cross (fun z => va z.2) (fun z => ub z.1),
            glue_cross (fun z => wa z.2) (fun z => ub z.1)] at he
        exact he
  · have ub := hv.1.resolve_left ua
    by_cases vb : B v <;> by_cases wb : B w
    · rw [glue_b (fun z => ua z.1) ub vb,glue_b (fun z => ua z.1) ub wb] at he
      exact hb.row_inj u v w ⟨ub,vb,hv.2.2⟩ ⟨ub,wb,hw.2.2⟩ he
    · rw [glue_b (fun z => ua z.1) ub vb,glue_cross (fun z => ua z.1) (fun z => wb z.2)] at he
      exact False.elim (wb (he ▸ hb.row_mem u v ⟨ub,vb,hv.2.2⟩))
    · rw [glue_cross (fun z => ua z.1) (fun z => vb z.2),glue_b (fun z => ua z.1) ub wb] at he
      exact False.elim (vb (he.symm ▸ hb.row_mem u w ⟨ub,wb,hw.2.2⟩))
    · rw [glue_cross (fun z => ua z.1) (fun z => vb z.2),
          glue_cross (fun z => ua z.1) (fun z => wb z.2)] at he
      exact he

theorem glue_row_cover {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    (ho : MeetOne A B) (hf : ∀ u, A u → B u → k u = u)
    {u c : V} (hu : Union A B u) (hc : Union A B c)
    (hn : c ≠ glueMiss A m k u) :
    ∃ v, Inside (Union A B) u v ∧ glueRow A B r s u v = c := by
  classical
  by_cases ua : A u
  · by_cases ca : A c
    · have hne : c ≠ m u := by simpa [glueMiss,ua] using hn
      rcases ha.row_cover u c ua ca hne with ⟨v,hv,he⟩
      exact ⟨v,⟨hu,Or.inl hv.2.1,hv.2.2⟩,(glue_a ua hv.2.1).trans he⟩
    · have cb := hc.resolve_left ca
      by_cases ub : B u
      · have hne : c ≠ k u := by
          rw [hf u ua ub]
          intro he; exact ca (he.symm ▸ ua)
        rcases hb.row_cover u c ub cb hne with ⟨v,hv,he⟩
        exact ⟨v,⟨hu,Or.inr hv.2.1,hv.2.2⟩,
          (glue_b (not_both_inside ho hv) ub hv.2.1).trans he⟩
      · have hne : u ≠ c := fun he => ca (he ▸ ua)
        exact ⟨c,⟨hu,hc,hne⟩,glue_cross (fun z => ca z.2) (fun z => ub z.1)⟩
  · have ub := hu.resolve_left ua
    by_cases cb : B c
    · have hne : c ≠ k u := by simpa [glueMiss,ua] using hn
      rcases hb.row_cover u c ub cb hne with ⟨v,hv,he⟩
      exact ⟨v,⟨hu,Or.inr hv.2.1,hv.2.2⟩,
        (glue_b (fun z => ua z.1) ub hv.2.1).trans he⟩
    · have hne : u ≠ c := fun he => cb (he ▸ ub)
      exact ⟨c,⟨hu,hc,hne⟩,glue_cross (fun z => ua z.1) (fun z => cb z.2)⟩

-- A red pair is wholly inside A, wholly inside B, or a cross pair.
theorem red_cases {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (_ha : LocalVD A D r m) (_hb : LocalVD B E s k)
    (_ho : MeetOne A B) {u v : V} (h : Red (Union A B) (UnionD D E) u v) :
    (Red A D u v ∧ glueRow A B r s u v = r u v ∧ glueRow A B r s v u = r v u) ∨
    (Red B E u v ∧ glueRow A B r s u v = s u v ∧ glueRow A B r s v u = s v u) ∨
    (¬ (A u ∧ A v) ∧ ¬ (B u ∧ B v) ∧
      glueRow A B r s u v = v ∧ glueRow A B r s v u = u) := by
  classical
  by_cases aa : A u ∧ A v
  · exact Or.inl ⟨⟨⟨aa.1,aa.2,h.1.2.2⟩,fun hd => h.2 (Or.inl hd)⟩,
       glue_a aa.1 aa.2,glue_a aa.2 aa.1⟩
  · by_cases bb : B u ∧ B v
    · exact Or.inr (Or.inl ⟨⟨⟨bb.1,bb.2,h.1.2.2⟩,fun hd => h.2 (Or.inr hd)⟩,
        glue_b aa bb.1 bb.2,glue_b (fun z => aa z.symm) bb.2 bb.1⟩)
    · exact Or.inr (Or.inr ⟨aa,bb,glue_cross aa bb,
        glue_cross (fun z => aa z.symm) (fun z => bb z.symm)⟩)

theorem glue_red_proper {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    (ho : MeetOne A B) {u v : V} (h : Red (Union A B) (UnionD D E) u v) :
    glueRow A B r s u v ≠ glueRow A B r s v u := by
  rcases red_cases ha hb ho h with ⟨hh,h₁,h₂⟩ | ⟨hh,h₁,h₂⟩ | ⟨_,_,h₁,h₂⟩
  · rw [h₁,h₂]; exact ha.red_ok u v hh
  · rw [h₁,h₂]; exact hb.red_ok u v hh
  · rw [h₁,h₂]; exact Ne.symm h.1.2.2

theorem cross_vs_piece {P : V → Prop} {a b c d : V}
    (hn : ¬ (P a ∧ P b)) (hc : P c) (hd : P d) :
    ¬ PairEq a b c d := fun he => hn (pair_mem he hc hd)

theorem pieces_distinct {A B : V → Prop} (ho : MeetOne A B)
    {a b c d : V} (haa : A a) (hab : A b) (hbc : B c) (hbd : B d)
    (hne : a ≠ b) : ¬ PairEq a b c d := by
  intro he
  have h := pair_mem he hbc hbd
  exact hne (ho a b haa h.1 hab h.2)

theorem glue_red_distinct {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    (ho : MeetOne A B) {u v x y : V}
    (h : Red (Union A B) (UnionD D E) u v)
    (j : Red (Union A B) (UnionD D E) x y)
    (eq : PairEq (glueRow A B r s u v) (glueRow A B r s v u)
                 (glueRow A B r s x y) (glueRow A B r s y x)) : PairEq u v x y := by
  rcases red_cases ha hb ho h with ⟨hA,h₁,h₂⟩ | ⟨hB,h₁,h₂⟩ | ⟨hA,hB,h₁,h₂⟩ <;>
    rcases red_cases ha hb ho j with ⟨jA,j₁,j₂⟩ | ⟨jB,j₁,j₂⟩ | ⟨jA,jB,j₁,j₂⟩ <;>
    rw [h₁,h₂,j₁,j₂] at eq
  · exact ha.red_unique u v x y hA jA eq
  · exact False.elim (pieces_distinct ho (ha.row_mem u v hA.1)
      (ha.row_mem v u (inside_flip hA.1)) (hb.row_mem x y jB.1)
      (hb.row_mem y x (inside_flip jB.1)) (ha.red_ok u v hA) eq)
  · exact False.elim (cross_vs_piece (fun z => jA z.symm) (ha.row_mem u v hA.1)
      (ha.row_mem v u (inside_flip hA.1)) (pair_symm eq))
  · exact False.elim (pieces_distinct ho (ha.row_mem x y jA.1)
      (ha.row_mem y x (inside_flip jA.1)) (hb.row_mem u v hB.1)
      (hb.row_mem v u (inside_flip hB.1)) (ha.red_ok x y jA) (pair_symm eq))
  · exact hb.red_unique u v x y hB jB eq
  · exact False.elim (cross_vs_piece (fun z => jB z.symm) (hb.row_mem u v hB.1)
      (hb.row_mem v u (inside_flip hB.1)) (pair_symm eq))
  · exact False.elim (cross_vs_piece (fun z => hA z.symm) (ha.row_mem x y jA.1)
      (ha.row_mem y x (inside_flip jA.1)) eq)
  · exact False.elim (cross_vs_piece (fun z => hB z.symm) (hb.row_mem x y jB.1)
      (hb.row_mem y x (inside_flip jB.1)) eq)
  · rcases eq with ⟨e₁,e₂⟩ | ⟨e₁,e₂⟩
    · exact Or.inl ⟨e₂,e₁⟩
    · exact Or.inr ⟨e₂,e₁⟩

theorem glue_localVD {A B : V → Prop} {D E : V → V → Prop}
    {r s : V → V → V} {m k : V → V}
    (ha : LocalVD A D r m) (hb : LocalVD B E s k)
    (ho : MeetOne A B) (hf : ∀ u, A u → B u → k u = u) :
    LocalVD (Union A B) (UnionD D E) (glueRow A B r s) (glueMiss A m k) := by
  constructor
  · intro u v h
    rcases h with h | h
    · have hh := ha.direct_inside u v h
      exact ⟨Or.inl hh.1,Or.inl hh.2.1,hh.2.2⟩
    · have hh := hb.direct_inside u v h
      exact ⟨Or.inr hh.1,Or.inr hh.2.1,hh.2.2⟩
  · intro u v h
    exact h.elim (fun h => Or.inl (ha.direct_symm u v h)) (fun h => Or.inr (hb.direct_symm u v h))
  · intro u h; exact glue_miss_mem ha hb h
  · intro u v hu hv he; exact glue_miss_inj ha hb hf hu hv he
  · intro u v h; exact (glue_row_properties ha hb ho hf h).1
  · intro u v h; exact (glue_row_properties ha hb ho hf h).2
  · intro u v w hv hw he; exact glue_row_inj ha hb ho hf hv hw he
  · intro u c hu hc hn; exact glue_row_cover ha hb ho hf hu hc hn
  · intro u v h
    rcases h with h | h
    · have hh := ha.direct_inside u v h
      rw [glue_a hh.1 hh.2.1,glue_a hh.2.1 hh.1]
      exact ha.direct_ok u v h
    · have hh := hb.direct_inside u v h
      rw [glue_b (not_both_inside ho hh) hh.1 hh.2.1,
          glue_b (not_both_inside ho (inside_flip hh)) hh.2.1 hh.1]
      exact hb.direct_ok u v h
  · intro u v h; exact glue_red_proper ha hb ho h
  · intro u v x y h j eq; exact glue_red_distinct ha hb ho h j eq

#print axioms glue_localVD

end BlockVD
