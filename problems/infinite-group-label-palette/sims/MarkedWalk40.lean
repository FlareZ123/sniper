import Std

namespace MarkedWalk40

universe u
abbrev Rel (α : Type u) := α → α → Prop

def Sub {α : Type u} (A B : Rel α) : Prop := ∀ a b, A a b → B a b

def comp {α : Type u} (A B : Rel α) : Rel α := fun a c => ∃ b, A a b ∧ B b c

def covered {α : Type u} (F : Rel α → Prop) (A : Rel α) : Prop :=
  ∃ X, F X ∧ Sub X A

theorem sub_comp {α : Type u} {A A' B B' : Rel α}
    (hA : Sub A A') (hB : Sub B B') : Sub (comp A B) (comp A' B') := by
  intro a c h
  obtain ⟨b, ha, hb⟩ := h
  exact ⟨b, hA a b ha, hB b c hb⟩

theorem comp_cover {α : Type u} {F G H : Rel α → Prop} {A B : Rel α}
    (h : ∀ X Y, F X → G Y → covered H (comp X Y))
    (a : covered F A) (b : covered G B) : covered H (comp A B) := by
  obtain ⟨X,hX,sX⟩ := a
  obtain ⟨Y,hY,sY⟩ := b
  obtain ⟨Z,hZ,sZ⟩ := h X Y hX hY
  exact ⟨Z,hZ,fun p q hz => sub_comp sX sY p q (sZ p q hz)⟩

-- A long ordinary word is a sequence of at least two single transitions.
inductive Ordinary {α : Type u} (T : Rel α → Prop) : Rel α → Prop where
  | pair {A B} : T A → T B → Ordinary T (comp A B)
  | extend {A B} : Ordinary T A → T B → Ordinary T (comp A B)

-- A long exceptional word contains exactly one marked transition or one
-- exceptional-decoration transition, depending on the meaning of M.
inductive Exceptional {α : Type u} (T M : Rel α → Prop) : Rel α → Prop where
  | pairTM {A B} : T A → M B → Exceptional T M (comp A B)
  | pairMT {A B} : M A → T B → Exceptional T M (comp A B)
  | appendM {A B} : Ordinary T A → M B → Exceptional T M (comp A B)
  | extendT {A B} : Exceptional T M A → T B → Exceptional T M (comp A B)

structure WordCertificate {α : Type u} (T M W U : Rel α → Prop) : Prop where
  pair : ∀ A B, T A → T B → covered W (comp A B)
  extend : ∀ A B, W A → T B → covered W (comp A B)
  pairTM : ∀ A B, T A → M B → covered U (comp A B)
  pairMT : ∀ A B, M A → T B → covered U (comp A B)
  appendM : ∀ A B, W A → M B → covered U (comp A B)
  extendT : ∀ A B, U A → T B → covered U (comp A B)

theorem ordinary_covered {α : Type u} {T M W U Tactual : Rel α → Prop}
    (C : WordCertificate T M W U)
    (hT : ∀ A, Tactual A → covered T A)
    {A : Rel α} (word : Ordinary Tactual A) : covered W A := by
  induction word with
  | pair hA hB => exact comp_cover C.pair (hT _ hA) (hT _ hB)
  | extend _ hB ih => exact comp_cover C.extend ih (hT _ hB)

theorem exceptional_covered {α : Type u} {T M W U Tactual Mactual : Rel α → Prop}
    (C : WordCertificate T M W U)
    (hT : ∀ A, Tactual A → covered T A)
    (hM : ∀ A, Mactual A → covered M A)
    {A : Rel α} (word : Exceptional Tactual Mactual A) : covered U A := by
  induction word with
  | pairTM hA hB => exact comp_cover C.pairTM (hT _ hA) (hM _ hB)
  | pairMT hA hB => exact comp_cover C.pairMT (hM _ hA) (hT _ hB)
  | appendM hA hB => exact comp_cover C.appendM (ordinary_covered C hT hA) (hM _ hB)
  | extendT _ hB ih => exact comp_cover C.extendT ih (hT _ hB)

-- The root-table step: the unique exceptional attachment can occur at
-- any position among ordinary attachments, with no restriction on size.
abbrev Table (σ : Type u) := σ → Prop

def tableSub {σ : Type u} (A B : Table σ) : Prop := ∀ x, A x → B x

def tableCovered {σ : Type u} (F : Table σ → Prop) (A : Table σ) : Prop :=
  ∃ X, F X ∧ tableSub X A

structure RootCertificate {σ : Type u} (merge : Table σ → Table σ → Table σ)
    (R0 R1 B0 B1 : Table σ → Prop) : Prop where
  monotone : ∀ A A' B B', tableSub A A' → tableSub B B' → tableSub (merge A B) (merge A' B')
  merge00 : ∀ A B, R0 A → B0 B → tableCovered R0 (merge A B)
  merge01 : ∀ A B, R0 A → B1 B → tableCovered R1 (merge A B)
  merge10 : ∀ A B, R1 A → B0 B → tableCovered R1 (merge A B)

theorem merge_cover {σ : Type u} {merge : Table σ → Table σ → Table σ}
    {R0 R1 B0 B1 F G H : Table σ → Prop} (C : RootCertificate merge R0 R1 B0 B1)
    (h : ∀ A B, F A → G B → tableCovered H (merge A B))
    {A B} (a : tableCovered F A) (b : tableCovered G B) : tableCovered H (merge A B) := by
  obtain ⟨X,hX,sX⟩ := a
  obtain ⟨Y,hY,sY⟩ := b
  obtain ⟨Z,hZ,sZ⟩ := h X Y hX hY
  exact ⟨Z,hZ,fun z hz => C.monotone X A Y B sX sY z (sZ z hz)⟩

inductive Roots0 {σ : Type u} (merge : Table σ → Table σ → Table σ)
    (L B : Table σ → Prop) : Table σ → Prop where
  | leaf {A} : L A → Roots0 merge L B A
  | attach {A C} : Roots0 merge L B A → B C → Roots0 merge L B (merge A C)

inductive Roots1 {σ : Type u} (merge : Table σ → Table σ → Table σ)
    (L B0 B1 : Table σ → Prop) : Table σ → Prop where
  | first {A C} : Roots0 merge L B0 A → B1 C → Roots1 merge L B0 B1 (merge A C)
  | attach {A C} : Roots1 merge L B0 B1 A → B0 C → Roots1 merge L B0 B1 (merge A C)

theorem roots0_covered {σ : Type u} {merge : Table σ → Table σ → Table σ}
    {R0 R1 B0 B1 L BA : Table σ → Prop} (C : RootCertificate merge R0 R1 B0 B1)
    (hL : ∀ A, L A → tableCovered R0 A) (hB : ∀ A, BA A → tableCovered B0 A)
    {A} (r : Roots0 merge L BA A) : tableCovered R0 A := by
  induction r with
  | leaf h => exact hL _ h
  | attach _ hb ih => exact merge_cover C C.merge00 ih (hB _ hb)

theorem roots1_covered {σ : Type u} {merge : Table σ → Table σ → Table σ}
    {R0 R1 B0 B1 L BA0 BA1 : Table σ → Prop} (C : RootCertificate merge R0 R1 B0 B1)
    (hL : ∀ A, L A → tableCovered R0 A) (hB0 : ∀ A, BA0 A → tableCovered B0 A)
    (hB1 : ∀ A, BA1 A → tableCovered B1 A)
    {A} (r : Roots1 merge L BA0 BA1 A) : tableCovered R1 A := by
  induction r with
  | first r hb => exact merge_cover C C.merge01 (roots0_covered C hL hB0 r) (hB1 _ hb)
  | attach _ hb ih => exact merge_cover C C.merge10 ih (hB0 _ hb)

#print axioms ordinary_covered
#print axioms exceptional_covered
#print axioms roots0_covered
#print axioms roots1_covered

end MarkedWalk40
