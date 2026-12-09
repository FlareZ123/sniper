import Std

namespace ProductTiles92

variable {α β : Type}

def Exact (R : α → β → Prop) (C : α → Prop) : Prop :=
  ∀ x, (∃ a, C a ∧ R a x) ∧
    ∀ a b, C a → C b → R a x → R b x → a = b

def Mask (R : α → β → Prop) (S : α → Prop) (x : β) : Prop :=
  ∃ a, S a ∧ R a x

def Subset (S C : α → Prop) : Prop := ∀ a, S a → C a

def Mix (C S D : α → Prop) (a : α) : Prop := (C a ∧ ¬ S a) ∨ D a

def Disjoint (C D : α → Prop) : Prop := ∀ a, C a → D a → False

def Rigid (R : α → β → Prop) : Prop :=
  ∀ C D, Exact R C → Exact R D → C ≠ D → Disjoint C D

/-- Partial exact-cover replacements preserve an exact cover. -/
theorem exact_mix {R : α → β → Prop} {C E S D : α → Prop}
    (hc : Exact R C) (he : Exact R E) (hs : Subset S C) (hd : Subset D E)
    (hm : ∀ x, Mask R S x ↔ Mask R D x) : Exact R (Mix C S D) := by
  classical
  intro x
  constructor
  · by_cases h : Mask R S x
    · obtain ⟨a, ha, hr⟩ := (hm x).mp h
      exact ⟨a, Or.inr ha, hr⟩
    · obtain ⟨a, ha, hr⟩ := (hc x).1
      exact ⟨a, Or.inl ⟨ha, fun hsa => h ⟨a, hsa, hr⟩⟩, hr⟩
  · intro a b ha hb hra hrb
    rcases ha with ⟨hca, hnsa⟩ | hda <;> rcases hb with ⟨hcb, hnsb⟩ | hdb
    · exact (hc x).2 a b hca hcb hra hrb
    · obtain ⟨c, hsc, hrc⟩ := (hm x).mpr ⟨b, hdb, hrb⟩
      have eq := (hc x).2 a c hca (hs c hsc) hra hrc
      exact False.elim (hnsa (eq ▸ hsc))
    · obtain ⟨c, hsc, hrc⟩ := (hm x).mpr ⟨a, hda, hra⟩
      have eq := (hc x).2 b c hcb (hs c hsc) hrb hrc
      exact False.elim (hnsb (eq ▸ hsc))
    · exact (he x).2 a b (hd a hda) (hd b hdb) hra hrb

/-- In a disjoint-complement system, two distinct partial covers with
    the same mask must cover the entire cell universe. The premise
    `active` is automatic for translates of a nonempty tile. -/
theorem rigid_equal_mask_full {R : α → β → Prop} {C E S D : α → Prop}
    (active : ∀ a, ∃ x, R a x) (rigid : Rigid R)
    (hc : Exact R C) (he : Exact R E) (hs : Subset S C) (hd : Subset D E)
    (hm : ∀ x, Mask R S x ↔ Mask R D x) (hne : S ≠ D) : ∀ x, Mask R S x := by
  classical
  have hce : C ≠ E := by
    intro eq
    apply hne
    funext a
    apply propext
    constructor
    · intro ha
      obtain ⟨x, hx⟩ := active a
      obtain ⟨b, hb, hxb⟩ := (hm x).mp ⟨a, ha, hx⟩
      have eqab := (hc x).2 a b (hs a ha) (eq.symm ▸ hd b hb) hx hxb
      exact eqab ▸ hb
    · intro ha
      obtain ⟨x, hx⟩ := active a
      obtain ⟨b, hb, hxb⟩ := (hm x).mpr ⟨a, ha, hx⟩
      have eqab := (hc x).2 a b (eq.symm ▸ hd a ha) (hs b hb) hx hxb
      exact eqab ▸ hb
  have hdis := rigid C E hc he hce
  have hD : ∃ a, D a := by
    apply Classical.byContradiction
    intro hn
    have noD : ∀ a, ¬ D a := by
      intro a ha; exact hn ⟨a, ha⟩
    apply hne
    funext a
    apply propext
    constructor
    · intro ha
      obtain ⟨x, hx⟩ := active a
      obtain ⟨b, hb, _⟩ := (hm x).mp ⟨a, ha, hx⟩
      exact False.elim (noD b hb)
    · intro ha; exact False.elim (noD a ha)
  obtain ⟨a, ha⟩ := hD
  let M := Mix C S D
  have hM : Exact R M := exact_mix hc he hs hd hm
  have hMC : M ≠ C := by
    intro eq
    have hmA : M a := Or.inr ha
    exact hdis a (eq ▸ hmA) (hd a ha)
  have disMC := rigid M C hM hc hMC
  intro x
  apply Classical.byContradiction
  intro noS
  obtain ⟨b, hb, hr⟩ := (hc x).1
  have hmb : M b := Or.inl ⟨hb, fun h => noS ⟨b, h, hr⟩⟩
  exact disMC b hmb hb

def ProdRel {γ δ : Type} (R : α → β → Prop) (Q : γ → δ → Prop)
    (a : α × γ) (x : β × δ) : Prop := R a.1 x.1 ∧ Q a.2 x.2

def HMask {γ : Type} (R : α → β → Prop) (F : α × γ → Prop)
    (x : β) (b : γ) : Prop := ∃ a, F (a,b) ∧ R a x

def VMask {γ δ : Type} (Q : γ → δ → Prop) (F : α × γ → Prop)
    (y : δ) (a : α) : Prop := ∃ b, F (a,b) ∧ Q b y

/-- The mask of each product column is a complement for the second factor. -/
theorem exact_hmask {γ δ : Type} {R : α → β → Prop} {Q : γ → δ → Prop}
    {F : α × γ → Prop} (ht : Exact (ProdRel R Q) F) (x : β) :
    Exact Q (HMask R F x) := by
  intro y
  constructor
  · obtain ⟨⟨a,b⟩, hf, hr, hq⟩ := (ht (x,y)).1
    exact ⟨b, ⟨a, hf, hr⟩, hq⟩
  · intro b c hb hc hqb hqc
    obtain ⟨a, ha, hr⟩ := hb
    obtain ⟨d, hd, hs⟩ := hc
    have he := (ht (x,y)).2 (a,b) (d,c) ha hd ⟨hr,hqb⟩ ⟨hs,hqc⟩
    exact congrArg Prod.snd he

theorem exact_vmask {γ δ : Type} {R : α → β → Prop} {Q : γ → δ → Prop}
    {F : α × γ → Prop} (ht : Exact (ProdRel R Q) F) (y : δ) :
    Exact R (VMask Q F y) := by
  intro x
  constructor
  · obtain ⟨⟨a,b⟩, hf, hr, hq⟩ := (ht (x,y)).1
    exact ⟨a, ⟨b, hf, hq⟩, hr⟩
  · intro a d ha hd hra hrd
    obtain ⟨b, hb, hq⟩ := ha
    obtain ⟨c, hc, hs⟩ := hd
    have he := (ht (x,y)).2 (a,b) (d,c) hb hc ⟨hra,hq⟩ ⟨hrd,hs⟩
    exact congrArg Prod.fst he

/-- General positive product dichotomy. A common invariance of all
    factor complements lifts to at least one of the two product axes. -/
theorem rigid_product {γ δ : Type} {R : α → β → Prop} {Q : γ → δ → Prop}
    {F : α × γ → Prop} (ht : Exact (ProdRel R Q) F)
    (ar : ∀ a, ∃ x, R a x) (aq : ∀ b, ∃ y, Q b y)
    (rr : Rigid R) (rq : Rigid Q)
    (u : α → α) (v : γ → γ)
    (hu : ∀ C, Exact R C → ∀ a, C a ↔ C (u a))
    (hv : ∀ C, Exact Q C → ∀ b, C b ↔ C (v b)) :
    (∀ a b, F (a,b) ↔ F (u a,b)) ∨ (∀ a b, F (a,b) ↔ F (a,v b)) := by
  classical
  by_cases h : ∀ a b, F (a,b) ↔ F (a,v b)
  · exact Or.inr h
  · apply Or.inl
    have hn : ∃ b : γ, (fun a : α => F (a,b)) ≠ (fun a : α => F (a,v b)) := by
      apply Classical.byContradiction
      intro no
      apply h
      intro a b
      have he : (fun a : α => F (a,b)) = (fun a : α => F (a,v b)) := by
        apply Classical.byContradiction
        intro he; exact no ⟨b, he⟩
      exact Iff.of_eq (congrFun he a)
    obtain ⟨b, hne⟩ := hn
    obtain ⟨y, hy⟩ := aq b
    obtain ⟨z, hz⟩ := aq (v b)
    have full : ∀ x, HMask R F x b := by
      apply rigid_equal_mask_full (C := VMask Q F y) (E := VMask Q F z)
        (S := fun a => F (a,b)) (D := fun a => F (a,v b))
        ar rr (exact_vmask ht y) (exact_vmask ht z)
      · intro a hf; exact ⟨b,hf,hy⟩
      · intro a hf; exact ⟨v b,hf,hz⟩
      · intro x
        exact hv _ (exact_hmask ht x) b
      · exact hne
    intro a c
    obtain ⟨x, hx⟩ := ar a
    obtain ⟨x', hx'⟩ := ar (u a)
    have uniform : ∀ x1 x2, HMask R F x1 = HMask R F x2 := by
      intro x1 x2
      apply Classical.byContradiction
      intro he
      exact rq _ _ (exact_hmask ht x1) (exact_hmask ht x2) he b (full x1) (full x2)
    by_cases hrow : HMask R F x c
    · have rowcover : Exact R (fun t => F (t,c)) := by
        intro w
        constructor
        · have hh : HMask R F w c := (uniform x w) ▸ hrow
          exact hh
        · intro a1 a2 ha1 ha2 hr1 hr2
          obtain ⟨y1, hy1⟩ := aq c
          have he := (ht (w,y1)).2 (a1,c) (a2,c) ha1 ha2 ⟨hr1,hy1⟩ ⟨hr2,hy1⟩
          exact congrArg Prod.fst he
      exact hu _ rowcover a
    · constructor
      · intro hf; exact False.elim (hrow ⟨a,hf,hx⟩)
      · intro hf
        have hh : HMask R F x' c := ⟨u a,hf,hx'⟩
        exact False.elim (hrow ((uniform x' x) ▸ hh))

#print axioms exact_hmask
#print axioms exact_vmask
#print axioms rigid_product
#print axioms exact_mix
#print axioms rigid_equal_mask_full
end ProductTiles92
