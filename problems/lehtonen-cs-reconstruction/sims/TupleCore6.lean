import Std

namespace TupleCore

def Tuple (j m : Nat) := {f : Fin j → Fin m // Function.Injective f}

def Essential {j m : Nat} {B : Type} (H : Tuple j m → B) (i : Fin j) : Prop :=
  ∃ x y : Tuple j m, (∀ a, a ≠ i → x.val a = y.val a) ∧ H x ≠ H y

-- A smaller injection cannot use every alphabet label.
theorem spareMap {j m : Nat} (hm : j < m) (x : Fin j → Fin m) :
    ∃ z : Fin m, ∀ i, x i ≠ z := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.finRange m ⊆ List.ofFn x := by
    intro a ha
    apply List.mem_ofFn.mpr
    apply Classical.byContradiction
    intro no
    exact hn ⟨a, fun i e => no ⟨i,e⟩⟩
  have cap := (List.nodup_finRange m).length_le_of_subset sub
  simp at cap
  omega

theorem spare {j m : Nat} (hm : j < m) (x : Tuple j m) :
    ∃ z : Fin m, ∀ i, x.val i ≠ z := spareMap hm x.val

-- Replacing one coordinate by a fresh value preserves injection.
def replace {j m : Nat} (x : Tuple j m) (i : Fin j) (z : Fin m)
    (fresh : ∀ a, a ≠ i → x.val a ≠ z) : Tuple j m :=
  ⟨fun a => if a = i then z else x.val a, by
    intro a b hab
    by_cases hai : a = i <;> by_cases hbi : b = i
    · exact hai.trans hbi.symm
    · simp [hai,hbi] at hab
      exact False.elim (fresh b hbi hab.symm)
    · simp [hai,hbi] at hab
      exact False.elim (fresh a hai hab)
    · simp [hai,hbi] at hab
      exact x.property hab⟩

@[simp] theorem replace_at {j m : Nat} (x : Tuple j m) (i : Fin j) (z : Fin m)
    (fresh : ∀ a, a ≠ i → x.val a ≠ z) : (replace x i z fresh).val i = z := by
  simp [replace]

@[simp] theorem replace_away {j m : Nat} (x : Tuple j m) (i a : Fin j) (z : Fin m)
    (fresh : ∀ a, a ≠ i → x.val a ≠ z) (hne : a ≠ i) :
    (replace x i z fresh).val a = x.val a := by
  simp [replace,hne]

-- If the changed rank is inessential, the value does not change.
theorem replace_inessential {j m : Nat} {B : Type} (H : Tuple j m → B)
    (x : Tuple j m) (i : Fin j) (z : Fin m)
    (fresh : ∀ a, a ≠ i → x.val a ≠ z) (hi : ¬ Essential H i) :
    H (replace x i z fresh) = H x := by
  classical
  apply Classical.byContradiction
  intro hn
  exact hi ⟨replace x i z fresh,x,fun a ha => replace_away x i a z fresh ha,hn⟩

-- Essential ranks jointly determine the value, not just individually.
-- At each step fix the next coordinate. If its desired label is occupied,
-- move the occupant to an unused label first. Neither changed rank is essential.
theorem essential_determines {j m : Nat} {B : Type} (H : Tuple j m → B)
    (hm : j < m) (x y : Tuple j m)
    (agree : ∀ i, Essential H i → x.val i = y.val i) : H x = H y := by
  classical
  have run : ∀ d : Nat, d ≤ j → ∃ w : Tuple j m,
      H w = H x ∧ (∀ i, Essential H i → w.val i = y.val i) ∧
      (∀ i : Fin j, i.val < d → w.val i = y.val i) := by
    intro d
    induction d with
    | zero =>
      intro _
      exact ⟨x,rfl,agree,fun i hi => by omega⟩
    | succ d ih =>
      intro hd
      obtain ⟨w,hw,he,hp⟩ := ih (by omega)
      let i : Fin j := ⟨d,by omega⟩
      by_cases hit : w.val i = y.val i
      · refine ⟨w,hw,he,?_⟩
        intro a ha
        by_cases hai : a = i
        · simpa [hai] using hit
        · apply hp
          have hv : a.val ≠ d := by
            intro e
            exact hai (Fin.eq_of_val_eq e)
          omega
      have ine : ¬ Essential H i := fun ei => hit (he i ei)
      have prep : ∃ v : Tuple j m, H v = H w ∧
          (∀ a, Essential H a → v.val a = y.val a) ∧
          (∀ a : Fin j, a.val < d → v.val a = y.val a) ∧
          (∀ a, a ≠ i → v.val a ≠ y.val i) := by
        by_cases occupied : ∃ a : Fin j, a ≠ i ∧ w.val a = y.val i
        · obtain ⟨a,hai,ha⟩ := occupied
          have ane : ¬ Essential H a := by
            intro ea
            exact hai (y.property ((he a ea).symm.trans ha))
          have notprior : ¬ a.val < d := by
            intro hprior
            exact hai (y.property ((hp a hprior).symm.trans ha))
          obtain ⟨z,hz⟩ := spare hm w
          have fresh : ∀ b, b ≠ a → w.val b ≠ z := fun b _ => hz b
          let v := replace w a z fresh
          refine ⟨v,replace_inessential H w a z fresh ane,?_,?_,?_⟩
          · intro b eb
            have hba : b ≠ a := fun e => ane (e ▸ eb)
            exact (replace_away w a b z fresh hba).trans (he b eb)
          · intro b hb
            have hba : b ≠ a := by intro e; exact notprior (e ▸ hb)
            exact (replace_away w a b z fresh hba).trans (hp b hb)
          · intro b _ hval
            by_cases hba : b = a
            · subst b
              have ez : z = y.val i := (replace_at w a z fresh).symm.trans hval
              exact hz a (ha.trans ez.symm)
            · have eq : w.val b = y.val i := (replace_away w a b z fresh hba).symm.trans hval
              exact hba (w.property (eq.trans ha.symm))
        · refine ⟨w,rfl,he,hp,?_⟩
          intro a hai eq
          exact occupied ⟨a,hai,eq⟩
      obtain ⟨v,hv,ve,vp,vfresh⟩ := prep
      let u := replace v i (y.val i) vfresh
      refine ⟨u,(replace_inessential H v i (y.val i) vfresh ine).trans (hv.trans hw),?_,?_⟩
      · intro a ea
        have hai : a ≠ i := fun e => ine (e ▸ ea)
        exact (replace_away v i a (y.val i) vfresh hai).trans (ve a ea)
      · intro a ha
        by_cases hai : a = i
        · subst a
          exact replace_at v i (y.val i) vfresh
        · rw [replace_away v i a (y.val i) vfresh hai]
          apply vp
          have hv : a.val ≠ d := by
            intro e
            exact hai (Fin.eq_of_val_eq e)
          omega
  obtain ⟨w,hw,_,hp⟩ := run j (Nat.le_refl j)
  have weq : w = y := Subtype.ext (funext fun i => hp i i.isLt)
  rw [weq] at hw
  exact hw.symm

-- Extend a partial injection while avoiding a specified label in new slots.
-- We assign that label to the next unfilled slot temporarily before invoking
-- the spare-label lemma. Thus j<m, not j+1<m, suffices.
theorem extend_partial {j m : Nat} (hm : j < m)
    (fixed : Fin j → Prop) (x : Fin j → Fin m) (avoid : Fin m)
    (inj : ∀ a b, fixed a → fixed b → x a = x b → a = b) :
    ∃ y : Tuple j m, (∀ a, fixed a → y.val a = x a) ∧
      (∀ a, ¬ fixed a → y.val a ≠ avoid) := by
  classical
  have run : ∀ d : Nat, d ≤ j → ∃ w : Fin j → Fin m,
      (∀ a, fixed a → w a = x a) ∧
      (∀ a b, (fixed a ∨ a.val < d) → (fixed b ∨ b.val < d) → w a = w b → a = b) ∧
      (∀ a, ¬ fixed a → a.val < d → w a ≠ avoid) := by
    intro d
    induction d with
    | zero =>
      intro _
      refine ⟨x,fun a _ => rfl,?_,?_⟩
      · intro a b ha hb eq
        exact inj a b (ha.resolve_right (by omega)) (hb.resolve_right (by omega)) eq
      · intro a _ ha
        omega
    | succ d ih =>
      intro hd
      obtain ⟨w,hfix,hinj,havoid⟩ := ih (by omega)
      let i : Fin j := ⟨d,by omega⟩
      have prefix_lt : ∀ a : Fin j, a ≠ i → a.val < d+1 → a.val < d := by
        intro a hne hlt
        have hv : a.val ≠ d := fun e => hne (Fin.eq_of_val_eq e)
        omega
      by_cases hfi : fixed i
      · refine ⟨w,hfix,?_,?_⟩
        · intro a b ha hb eq
          apply hinj a b _ _ eq
          · rcases ha with ha|ha
            · exact Or.inl ha
            · by_cases e : a = i
              · exact Or.inl (e ▸ hfi)
              · exact Or.inr (prefix_lt a e ha)
          · rcases hb with hb|hb
            · exact Or.inl hb
            · by_cases e : b = i
              · exact Or.inl (e ▸ hfi)
              · exact Or.inr (prefix_lt b e hb)
        · intro a hna ha
          have e : a ≠ i := fun e => hna (e ▸ hfi)
          exact havoid a hna (prefix_lt a e ha)
      · let tmp : Fin j → Fin m := fun a => if a = i then avoid else w a
        obtain ⟨z,hz⟩ := spareMap hm tmp
        have zavoid : z ≠ avoid := by
          intro he
          have hi := hz i
          exact hi (by simp [tmp,he])
        have fresh : ∀ a, a ≠ i → w a ≠ z := by
          intro a ha
          simpa [tmp,ha] using hz a
        let v : Fin j → Fin m := fun a => if a = i then z else w a
        refine ⟨v,?_,?_,?_⟩
        · intro a ha
          have hne : a ≠ i := fun e => hfi (e ▸ ha)
          simpa [v,hne] using hfix a ha
        · intro a b ha hb eq
          by_cases ai : a = i <;> by_cases bi : b = i
          · exact ai.trans bi.symm
          · have e : z = w b := by simpa [v,ai,bi] using eq
            exact False.elim (fresh b bi e.symm)
          · have e : w a = z := by simpa [v,ai,bi] using eq
            exact False.elim (fresh a ai e)
          · have ha0 : fixed a ∨ a.val < d := ha.elim Or.inl (fun h => Or.inr (prefix_lt a ai h))
            have hb0 : fixed b ∨ b.val < d := hb.elim Or.inl (fun h => Or.inr (prefix_lt b bi h))
            exact hinj a b ha0 hb0 (by simpa [v,ai,bi] using eq)
        · intro a ha hlt
          by_cases ai : a = i
          · simpa [v,ai] using zavoid
          · simpa [v,ai] using havoid a ha (prefix_lt a ai hlt)
  obtain ⟨w,hw,hi,ha⟩ := run j (Nat.le_refl j)
  exact ⟨⟨w,by intro a b e; exact hi a b (Or.inr a.isLt) (Or.inr b.isLt) e⟩,hw,
    fun a hna => ha a hna a.isLt⟩

-- Restriction to an arbitrary ordered subset of ranks.
def restrict {j l m : Nat} (e : Fin j → Fin l) (he : Function.Injective e)
    (x : Tuple l m) : Tuple j m := ⟨x.val ∘ e,by intro a b h; exact he (x.property h)⟩

-- Essential rank sets of projections are exactly the embedded essential ranks.
theorem essential_projection {j l m : Nat} {B : Type} (H : Tuple j m → B)
    (hm : l < m) (e : Fin j → Fin l) (he : Function.Injective e) (a : Fin l) :
    Essential (fun x => H (restrict e he x)) a ↔ ∃ i, e i = a ∧ Essential H i := by
  classical
  constructor
  · intro h
    obtain ⟨x,y,hxy,hn⟩ := h
    by_cases hs : ∃ i, e i = a
    · obtain ⟨i,hi⟩ := hs
      refine ⟨i,hi,restrict e he x,restrict e he y,?_,hn⟩
      intro b hb
      exact hxy (e b) (fun h => hb (he (h.trans hi.symm)))
    · have eq : restrict e he x = restrict e he y := by
        apply Subtype.ext
        funext i
        exact hxy (e i) (fun ei => hs ⟨i,ei⟩)
      exact False.elim (hn (congrArg H eq))
  · intro h
    obtain ⟨i,rfl,x,y,hxy,hn⟩ := h
    let fixed : Fin l → Prop := fun a => ∃ j, e j = a
    let base : Fin l → Fin m := fun a => if h : fixed a then x.val (Classical.choose h) else y.val i
    have base_at : ∀ j, base (e j) = x.val j := by
      intro b
      have h : fixed (e b) := ⟨b,rfl⟩
      have eq : Classical.choose h = b := he (Classical.choose_spec h)
      simp [base,h,eq]
    have base_inj : ∀ a b, fixed a → fixed b → base a = base b → a = b := by
      intro a b ha hb eq
      obtain ⟨a,rfl⟩ := ha
      obtain ⟨b,rfl⟩ := hb
      rw [base_at,base_at] at eq
      exact congrArg e (x.property eq)
    obtain ⟨u,hu,havoid⟩ := extend_partial hm fixed base (y.val i) base_inj
    have ue : ∀ b, u.val (e b) = x.val b := fun b => (hu _ ⟨b,rfl⟩).trans (base_at b)
    have fresh : ∀ a, a ≠ e i → u.val a ≠ y.val i := by
      intro a hne
      by_cases hfa : fixed a
      · obtain ⟨b,rfl⟩ := hfa
        have bne : b ≠ i := fun eq => hne (congrArg e eq)
        rw [ue,hxy b bne]
        exact fun eq => bne (y.property eq)
      · exact havoid a hfa
    let v := replace u (e i) (y.val i) fresh
    have ux : restrict e he u = x := Subtype.ext (funext ue)
    have vy : restrict e he v = y := by
      apply Subtype.ext
      funext b
      change v.val (e b) = y.val b
      by_cases bi : b = i
      · subst b
        exact replace_at u (e i) (y.val i) fresh
      · rw [replace_away u (e i) (e b) (y.val i) fresh (fun eq => bi (he eq)),ue,hxy b bi]
    refine ⟨u,v,?_,?_⟩
    · intro b hb
      exact (replace_away u (e i) b (y.val i) fresh hb).symm
    · change H (restrict e he u) ≠ H (restrict e he v)
      rw [ux,vy]
      exact hn

#print axioms spareMap
#print axioms spare
#print axioms replace_inessential
#print axioms essential_determines
#print axioms extend_partial
#print axioms essential_projection
end TupleCore
