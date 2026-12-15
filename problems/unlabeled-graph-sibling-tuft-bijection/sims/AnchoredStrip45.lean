import Lean

namespace AnchoredStrip45
variable {V : Type} (E : V → V → Prop)

/-- `k = true` for a true copy and `false` for a false copy. -/
def Copy (live : V → Prop) (r v : V) (k : Bool) : Prop :=
  r ≠ v ∧ (E r v ↔ k = true) ∧
  ∀ w, live w → w ≠ r → w ≠ v → (E r w ↔ E v w)

def Leaf (live : V → Prop) (r v : V) : Prop :=
  r ≠ v ∧ E r v ∧ ∀ w, live w → w ≠ r → ¬ E v w

def Keep (live B : V → Prop) (w : V) : Prop := live w ∧ ¬ B w

variable {E}

/-- A root cannot have a distinct true and false copy at once. -/
theorem oppositeCopies {live : V → Prop} {r u v : V}
    (sym : ∀ a b, E a b → E b a) (hu : live u) (hv : live v)
    (ht : Copy E live r u true) (hf : Copy E live r v false) : False := by
  have eru : E r u := ht.2.1.mpr rfl
  have nrv : ¬ E r v := fun h => Bool.noConfusion (hf.2.1.mp h)
  have huv : u ≠ v := fun h => nrv (h ▸ eru)
  have evu := (hf.2.2 u hu (Ne.symm ht.1) huv).mp eru
  exact nrv ((ht.2.2 v hv (Ne.symm hf.1) (Ne.symm huv)).mpr (sym _ _ evu))

/-- A distinct leaf rules out every copy of its parent. -/
theorem leafCopyDistinct {live : V → Prop} {r u v : V} {k : Bool}
    (sym : ∀ a b, E a b → E b a) (hu : live u) (hv : live v)
    (hl : Leaf E live r u) (hc : Copy E live r v k) (hne : u ≠ v) : False := by
  have evu := (hc.2.2 u hu (Ne.symm hl.1) hne).mp hl.2.1
  exact hl.2.2 v hv (Ne.symm hc.1) (sym _ _ evu)

/-- An eligible leaf can itself be a copy only in the two-vertex exception. -/
theorem leafCopySame {live : V → Prop} {r v w : V} {k : Bool}
    (hl : Leaf E live r v) (hc : Copy E live r v k)
    (hw : live w) (wr : w ≠ r) (wv : w ≠ v) : ¬ E r w := by
  intro h
  exact hl.2.2 w hw wr ((hc.2.2 w hw wr wv).mp h)

/-- Every surviving same-kind copy was a copy before removing a copy block. -/
theorem sameCopyAfterDelete {live B : V → Prop} {r v : V} {k : Bool}
    (sym : ∀ a b, E a b → E b a) (hv : Keep live B v)
    (hB : ∀ b, B b → Copy E live r b k)
    (h : Copy E (Keep live B) r v k) : Copy E live r v k := by
  refine ⟨h.1, h.2.1, ?_⟩
  intro w hw wr wv
  by_cases hb : B w
  · have cw := hB w hb
    have vv : v ≠ w := fun eq => hv.2 (eq ▸ hb) -- orientation repaired below
    have a : E r w ↔ E r v := cw.2.1.trans h.2.1.symm
    have b : E r v ↔ E v w := (cw.2.2 v hv.1 (Ne.symm h.1) vv).trans
      ⟨sym _ _, sym _ _⟩
    exact a.trans b
  · exact h.2.2 w ⟨hw, hb⟩ wr wv

/-- At another protected root j, restricting a copy equality through deletion
    of copies of i loses no information: i is a surviving witness. -/
theorem otherCopyAfterDeleteCopies {live B : V → Prop} {i j v : V} {k l : Bool}
    (sym : ∀ a b, E a b → E b a)
    (hi : Keep live B i) (hj : Keep live B j) (hv : Keep live B v)
    (ij : i ≠ j) (iv : i ≠ v)
    (hB : ∀ b, B b → Copy E live i b k)
    (h : Copy E (Keep live B) j v l) : Copy E live j v l := by
  refine ⟨h.1, h.2.1, ?_⟩
  intro w hw wj wv
  by_cases hb : B w
  · have cw := hB w hb
    have jw : j ≠ w := fun eq => hj.2 (eq.symm ▸ hb)
    have vw : v ≠ w := fun eq => hv.2 (eq.symm ▸ hb)
    have a : E j w ↔ E j i := ⟨fun x => sym _ _ ((cw.2.2 j hj.1 (Ne.symm ij) jw).mpr (sym _ _ x)),
      fun x => sym _ _ ((cw.2.2 j hj.1 (Ne.symm ij) jw).mp (sym _ _ x))⟩
    have b : E v i ↔ E v w := ⟨fun x => sym _ _ ((cw.2.2 v hv.1 (Ne.symm iv) vw).mp (sym _ _ x)),
      fun x => sym _ _ ((cw.2.2 v hv.1 (Ne.symm iv) vw).mpr (sym _ _ x))⟩
    exact a.trans ((h.2.2 i hi ij iv).trans b)
  · exact h.2.2 w ⟨hw, hb⟩ wj wv

/-- Removing leaves of i cannot hide a distinction between j and v. -/
theorem otherCopyAfterDeleteLeaves {live B : V → Prop} {i j v : V} {l : Bool}
    (sym : ∀ a b, E a b → E b a)
    (hj : Keep live B j) (hv : Keep live B v) (ij : i ≠ j) (iv : i ≠ v)
    (hB : ∀ b, B b → Leaf E live i b)
    (h : Copy E (Keep live B) j v l) : Copy E live j v l := by
  refine ⟨h.1, h.2.1, ?_⟩
  intro w hw wj wv
  by_cases hb : B w
  · have lw := hB w hb
    have nj : ¬ E j w := fun x => lw.2.2 j hj.1 (Ne.symm ij) (sym _ _ x)
    have nv : ¬ E v w := fun x => lw.2.2 v hv.1 (Ne.symm iv) (sym _ _ x)
    exact ⟨fun x => False.elim (nj x), fun x => False.elim (nv x)⟩
  · exact h.2.2 w ⟨hw, hb⟩ wj wv

/-- Leaf predicates of other roots cannot gain false positives under copy removal. -/
theorem otherLeafAfterDeleteCopies {live B : V → Prop} {i j v : V} {k : Bool}
    (sym : ∀ a b, E a b → E b a)
    (hi : Keep live B i) (hv : Keep live B v) (ij : i ≠ j) (iv : i ≠ v)
    (hB : ∀ b, B b → Copy E live i b k)
    (h : Leaf E (Keep live B) j v) : Leaf E live j v := by
  refine ⟨h.1, h.2.1, ?_⟩
  intro w hw wj
  by_cases hb : B w
  · intro evw
    have vw : v ≠ w := fun eq => hv.2 (eq.symm ▸ hb)
    have eiv := ((hB w hb).2.2 v hv.1 (Ne.symm iv) vw).mpr (sym _ _ evw)
    exact h.2.2 i hi ij (sym _ _ eiv)
  · exact h.2.2 w ⟨hw, hb⟩ wj

/-- Removing leaves of i cannot create new leaves at a distinct protected j. -/
theorem otherLeafAfterDeleteLeaves {live B : V → Prop} {i j v : V}
    (sym : ∀ a b, E a b → E b a)
    (hv : Keep live B v) (iv : i ≠ v)
    (hB : ∀ b, B b → Leaf E live i b)
    (h : Leaf E (Keep live B) j v) : Leaf E live j v := by
  refine ⟨h.1, h.2.1, ?_⟩
  intro w hw wj
  by_cases hb : B w
  · intro evw
    exact (hB w hb).2.2 v hv.1 (Ne.symm iv) (sym _ _ evw)
  · exact h.2.2 w ⟨hw, hb⟩ wj

/-- Restriction cannot destroy existing leaf or copy predicates when endpoints survive. -/
theorem restrictCopy {live small : V → Prop} {r v : V} {k : Bool}
    (sub : ∀ w, small w → live w) (h : Copy E live r v k) : Copy E small r v k :=
  ⟨h.1, h.2.1, fun w hw wr wv => h.2.2 w (sub w hw) wr wv⟩

theorem restrictLeaf {live small : V → Prop} {r v : V}
    (sub : ∀ w, small w → live w) (h : Leaf E live r v) : Leaf E small r v :=
  ⟨h.1, h.2.1, fun w hw wr => h.2.2 w (sub w hw) wr⟩

#print axioms oppositeCopies
#print axioms leafCopyDistinct
#print axioms leafCopySame
#print axioms sameCopyAfterDelete
#print axioms otherCopyAfterDeleteCopies
#print axioms otherCopyAfterDeleteLeaves
#print axioms otherLeafAfterDeleteCopies
#print axioms otherLeafAfterDeleteLeaves
#print axioms restrictCopy
#print axioms restrictLeaf
end AnchoredStrip45
