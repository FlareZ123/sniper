import PaletteDegreeCollision38
import Lean

namespace PaletteCut38
open PaletteGraphModel38 PaletteFinite38 PaletteObstructions38

-- Source restriction by actual vertex color, not by arbitrary roles.
abbrev ColorVertex {k : Kind} {U C : Type} (F : Graph k U C) (P : C→Prop) := {u : U // P (F.vertexColor u)}

def colorPart {k : Kind} {U C : Type} (F : Graph k U C) (P : C→Prop) : Graph k (ColorVertex F P) C where
  vertexColor u := F.vertexColor u.val
  edgeColor u v := F.edgeColor u.val v.val
  loopless u := F.loopless u.val
  symmetric hk u v := F.symmetric hk u.val v.val
  antiparallel hk u v := F.antiparallel hk u.val v.val

def ColorCut {k : Kind} {U C : Type} (F : Graph k U C) (P : C→Prop) : Prop :=
  ∀ u v, F.edgeColor u v≠none → (P (F.vertexColor u) ↔ P (F.vertexColor v))

def subgraphPart {k : Kind} {V C : Type} {G : Graph k V C}
    (S : Subgraph G) (P : C→Prop) : Subgraph G where
  verts v := S.verts v ∧ P (G.vertexColor v)
  edges u v := S.edges u v ∧ P (G.vertexColor u) ∧ P (G.vertexColor v)
  valid u v h := ⟨⟨(S.valid u v h.1).1,h.2.1⟩,⟨(S.valid u v h.1).2.1,h.2.2⟩,(S.valid u v h.1).2.2⟩
  symmetric hk u v := by constructor <;> rintro ⟨he,h1,h2⟩ <;> exact ⟨(S.symmetric hk _ _).mp he,h2,h1⟩

def combine {k : Kind} {V C : Type} {G : Graph k V C} (S T : Subgraph G) : Subgraph G where
  verts v := S.verts v ∨ T.verts v
  edges u v := S.edges u v ∨ T.edges u v
  valid u v h := by
    rcases h with h|h
    · obtain ⟨h1,h2,h3⟩ := S.valid u v h; exact ⟨Or.inl h1,Or.inl h2,h3⟩
    · obtain ⟨h1,h2,h3⟩ := T.valid u v h; exact ⟨Or.inr h1,Or.inr h2,h3⟩
  symmetric hk u v := by rw [S.symmetric hk u v,T.symmetric hk u v]

-- Restrict a copy isomorphism to a palette class.
def restrictWitness {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F G S) (P : C→Prop) :
    CopyWitness (colorPart F P) G (subgraphPart S P) where
  map u := w.map u.val
  inj u v he := Subtype.ext (w.inj u.val v.val he)
  image x := by
    constructor
    · rintro ⟨hx,hp⟩
      obtain ⟨u,hu⟩ := (w.image x).mp hx
      have hc := w.color u
      rw [hu] at hc
      exact ⟨⟨u,hc ▸ hp⟩,hu⟩
    · rintro ⟨u,hu⟩
      exact ⟨(w.image x).mpr ⟨u.val,hu⟩,by rw [←hu,w.color]; exact u.property⟩
  color u := w.color u.val
  edge u v c := by
    constructor
    · intro he
      obtain ⟨h1,h2⟩ := (w.edge u.val v.val c).mp he
      exact ⟨⟨h1,by rw [w.color]; exact u.property,by rw [w.color]; exact v.property⟩,h2⟩
    · rintro ⟨⟨h1,_,_⟩,h2⟩
      exact (w.edge u.val v.val c).mpr ⟨h1,h2⟩

theorem part_support {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} {P : C→Prop} (w : CopyWitness (colorPart F P) G S) (x : V) (hx : S.verts x) : P (G.vertexColor x) := by
  obtain ⟨u,hu⟩ := (w.image x).mp hx
  rw [←hu,w.color]
  exact u.property

theorem source_selected_cut {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F G S) {P : C→Prop} (h : ColorCut F P)
    {x y : V} (he : S.edges x y) : P (G.vertexColor x) ↔ P (G.vertexColor y) := by
  obtain ⟨hx,hy,hed⟩ := S.valid x y he
  obtain ⟨u,hu⟩ := (w.image x).mp hx
  obtain ⟨v,hv⟩ := (w.image y).mp hy
  obtain ⟨c,hc⟩ := some_of_ne_none _ hed
  rw [←hu,←hv] at he hc
  have hf := (w.edge u v c).mpr ⟨he,hc⟩
  rw [←hu,←hv,w.color,w.color]
  exact h u v (by rw [hf]; simp)

-- Copy factorization is literal: splitting and recombining yields the
-- identical selected vertex set AND selected edge set.
theorem split_recombine {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S : Subgraph G} (w : CopyWitness F G S) {P : C→Prop} (h : ColorCut F P) :
    combine (subgraphPart S P) (subgraphPart S (fun c => ¬P c))=S := by
  classical
  apply subgraph_ext
  · intro x
    change (S.verts x ∧ P (G.vertexColor x)) ∨ (S.verts x ∧ ¬P (G.vertexColor x)) ↔ S.verts x
    constructor
    · rintro (h|h) <;> exact h.1
    · intro hx; by_cases hp : P (G.vertexColor x)
      · exact Or.inl ⟨hx,hp⟩
      · exact Or.inr ⟨hx,hp⟩
  · intro x y
    change (S.edges x y ∧ P (G.vertexColor x) ∧ P (G.vertexColor y)) ∨
      (S.edges x y ∧ ¬P (G.vertexColor x) ∧ ¬P (G.vertexColor y)) ↔ S.edges x y
    constructor
    · rintro (h|h) <;> exact h.1
    · intro he
      have heq := source_selected_cut w h he
      by_cases hp : P (G.vertexColor x)
      · exact Or.inl ⟨he,hp,heq.mp hp⟩
      · exact Or.inr ⟨he,hp,fun hy => hp (heq.mpr hy)⟩

theorem combine_recovers {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} {P : C→Prop} (ws : CopyWitness (colorPart F P) G S)
    (wt : CopyWitness (colorPart F (fun c => ¬P c)) G T) :
    subgraphPart (combine S T) P=S ∧ subgraphPart (combine S T) (fun c => ¬P c)=T := by
  constructor
  · apply subgraph_ext
    · intro x
      change (S.verts x ∨ T.verts x) ∧ P (G.vertexColor x) ↔ S.verts x
      constructor
      · rintro ⟨h,hp⟩; rcases h with h|h
        · exact h
        · exact False.elim (part_support wt x h hp)
      · intro hx; exact ⟨Or.inl hx,part_support ws x hx⟩
    · intro x y
      change (S.edges x y ∨ T.edges x y) ∧ P (G.vertexColor x) ∧ P (G.vertexColor y) ↔ S.edges x y
      constructor
      · rintro ⟨h,hx,_⟩; rcases h with h|h
        · exact h
        · exact False.elim (part_support wt x (T.valid x y h).1 hx)
      · intro h; exact ⟨Or.inl h,part_support ws x (S.valid x y h).1,part_support ws y (S.valid x y h).2.1⟩
  · apply subgraph_ext
    · intro x
      change (S.verts x ∨ T.verts x) ∧ ¬P (G.vertexColor x) ↔ T.verts x
      constructor
      · rintro ⟨h,hp⟩; rcases h with h|h
        · exact False.elim (hp (part_support ws x h))
        · exact h
      · intro hx; exact ⟨Or.inr hx,part_support wt x hx⟩
    · intro x y
      change (S.edges x y ∨ T.edges x y) ∧ ¬P (G.vertexColor x) ∧ ¬P (G.vertexColor y) ↔ T.edges x y
      constructor
      · rintro ⟨h,hx,_⟩; rcases h with h|h
        · exact False.elim (hx (part_support ws x (S.valid x y h).1))
        · exact h
      · intro h; exact ⟨Or.inr h,part_support wt x (T.valid x y h).1,part_support wt y (T.valid x y h).2.1⟩

-- Conversely any two literal copies of the disjoint-palette parts combine
-- to a copy, because source crossing edges are absent.
theorem combine_isCopy {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} {P : C→Prop} (hcut : ColorCut F P)
    (ws : CopyWitness (colorPart F P) G S)
    (wt : CopyWitness (colorPart F (fun c => ¬P c)) G T) : IsCopy F G (combine S T) := by
  classical
  let f : U→V := fun u => if h : P (F.vertexColor u) then ws.map ⟨u,h⟩ else wt.map ⟨u,h⟩
  have hf1 : ∀ u (h : P (F.vertexColor u)), f u=ws.map ⟨u,h⟩ := by intro u h; simp [f,h]
  have hf2 : ∀ u (h : ¬P (F.vertexColor u)), f u=wt.map ⟨u,h⟩ := by intro u h; simp [f,h]
  have hc : ∀ u, G.vertexColor (f u)=F.vertexColor u := by
    intro u; by_cases h : P (F.vertexColor u)
    · rw [hf1 u h]; exact ws.color ⟨u,h⟩
    · rw [hf2 u h]; exact wt.color ⟨u,h⟩
  have hp : ∀ u, S.verts (f u) → P (F.vertexColor u) := by
    intro u hu; rw [←hc]; exact part_support ws _ hu
  have hn : ∀ u, T.verts (f u) → ¬P (F.vertexColor u) := by
    intro u hu; rw [←hc]; exact part_support wt _ hu
  refine ⟨{map:=f,inj:=?_,image:=?_,color:=hc,edge:=?_}⟩
  · intro u v he
    have hec : F.vertexColor u=F.vertexColor v := by rw [←hc u,←hc v,he]
    by_cases h : P (F.vertexColor u)
    · have h' : P (F.vertexColor v) := hec ▸ h
      rw [hf1 u h,hf1 v h'] at he
      exact congrArg Subtype.val (ws.inj _ _ he)
    · have h' : ¬P (F.vertexColor v) := hec ▸ h
      rw [hf2 u h,hf2 v h'] at he
      exact congrArg Subtype.val (wt.inj _ _ he)
  · intro x
    change S.verts x ∨ T.verts x ↔ ∃ u, f u=x
    constructor
    · rintro (hx|hx)
      · obtain ⟨u,hu⟩ := (ws.image x).mp hx
        exact ⟨u.val,(hf1 u.val u.property).trans hu⟩
      · obtain ⟨u,hu⟩ := (wt.image x).mp hx
        exact ⟨u.val,(hf2 u.val u.property).trans hu⟩
    · rintro ⟨u,hu⟩
      rw [←hu]
      by_cases h : P (F.vertexColor u)
      · rw [hf1 u h]; exact Or.inl ((ws.image _).mpr ⟨⟨u,h⟩,rfl⟩)
      · rw [hf2 u h]; exact Or.inr ((wt.image _).mpr ⟨⟨u,h⟩,rfl⟩)
  · intro u v c
    change F.edgeColor u v=some c ↔ (S.edges (f u) (f v) ∨ T.edges (f u) (f v)) ∧ G.edgeColor (f u) (f v)=some c
    constructor
    · intro he
      have h := hcut u v (by rw [he]; simp)
      by_cases h1 : P (F.vertexColor u)
      · have h2 := h.mp h1
        rw [hf1 u h1,hf1 v h2]
        obtain ⟨hS,hc⟩ := (ws.edge ⟨u,h1⟩ ⟨v,h2⟩ c).mp he
        exact ⟨Or.inl hS,hc⟩
      · have h2 : ¬P (F.vertexColor v) := fun hv => h1 (h.mpr hv)
        rw [hf2 u h1,hf2 v h2]
        obtain ⟨hT,hc⟩ := (wt.edge ⟨u,h1⟩ ⟨v,h2⟩ c).mp he
        exact ⟨Or.inr hT,hc⟩
    · rintro ⟨he,hc⟩
      rcases he with he|he
      · have hu := hp u (S.valid _ _ he).1
        have hv := hp v (S.valid _ _ he).2.1
        rw [hf1 u hu,hf1 v hv] at he hc
        exact (ws.edge ⟨u,hu⟩ ⟨v,hv⟩ c).mpr ⟨he,hc⟩
      · have hu := hn u (T.valid _ _ he).1
        have hv := hn v (T.valid _ _ he).2.1
        rw [hf2 u hu,hf2 v hv] at he hc
        exact (wt.edge ⟨u,hu⟩ ⟨v,hv⟩ c).mpr ⟨he,hc⟩

-- Generic Cartesian product enumeration, with literal pair uniqueness.
def pairs {α β : Type} (L : List α) (K : List β) : List (α×β) := L.flatMap (fun x => K.map (fun y => (x,y)))

theorem mem_pairs {α β : Type} (L : List α) (K : List β) (p : α×β) :
    p∈pairs L K ↔ p.1∈L ∧ p.2∈K := by
  rcases p with ⟨x,y⟩
  simp [pairs,List.mem_flatMap,List.mem_map]

theorem pairs_nodup {α β : Type} (L : List α) (K : List β) (hL : L.Nodup) (hK : K.Nodup) :
    (pairs L K).Nodup := by
  induction L with
  | nil => simp [pairs]
  | cons x L ih =>
    obtain ⟨hx,hl⟩ := List.nodup_cons.mp hL
    apply List.nodup_append.mpr
    refine ⟨nodup_map_on (fun y => (x,y)) K hK (by intro a _ b _ he; exact congrArg Prod.snd he),ih hl,?_⟩
    intro a ha b hb he
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp ha
    subst b
    exact hx ((mem_pairs L K (x,y)).mp hb).1

theorem count_pairs_left {α β : Type} (L : List α) (K : List β) (p : α→Bool) :
    (pairs L K).countP (fun xy => p xy.1)=L.countP p * K.length := by
  induction L with
  | nil => simp [pairs]
  | cons x L ih =>
    change ((K.map (fun y => (x,y)))++pairs L K).countP _ = _
    rw [List.countP_append,List.countP_map,ih,List.countP_cons,Nat.add_mul]
    cases h : p x <;> simp [Function.comp_def,h,Nat.add_comm]

theorem count_pairs_right {α β : Type} (L : List α) (K : List β) (p : β→Bool) :
    (pairs L K).countP (fun xy => p xy.2)=L.length * K.countP p := by
  induction L with
  | nil => simp [pairs]
  | cons x L ih =>
    change ((K.map (fun y => (x,y)))++pairs L K).countP _ = _
    rw [List.countP_append,List.countP_map,ih,List.length_cons,Nat.add_mul]
    simp [Function.comp_def,Nat.add_comm]

noncomputable def combinedCopies {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) (G : Graph k (Fin n) C) (P : C→Prop) : List (Subgraph G) :=
    (pairs (allCopies (colorPart F P) G) (allCopies (colorPart F (fun c => ¬P c)) G)).map
      (fun p => combine p.1 p.2)

theorem combinedCopies_complete {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} {P : C→Prop} (hcut : ColorCut F P) (S : Subgraph G) :
    S∈combinedCopies F G P ↔ IsCopy F G S := by
  constructor
  · intro h
    obtain ⟨⟨A,B⟩,hAB,he⟩ := List.mem_map.mp h
    obtain ⟨ha,hb⟩ := (mem_pairs _ _ _).mp hAB
    obtain ⟨wa⟩ := (mem_allCopies _).mp ha
    obtain ⟨wb⟩ := (mem_allCopies _).mp hb
    rw [←he]
    exact combine_isCopy hcut wa wb
  · rintro ⟨w⟩
    apply List.mem_map.mpr
    refine ⟨(subgraphPart S P,subgraphPart S (fun c => ¬P c)),?_,split_recombine w hcut⟩
    apply (mem_pairs _ _ _).mpr
    exact ⟨(mem_allCopies _).mpr ⟨restrictWitness w P⟩,(mem_allCopies _).mpr ⟨restrictWitness w (fun c => ¬P c)⟩⟩

theorem combinedCopies_nodup {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) (G : Graph k (Fin n) C) (P : C→Prop) : (combinedCopies F G P).Nodup := by
  apply nodup_map_on
  · exact pairs_nodup _ _ (allCopies_nodup _ _) (allCopies_nodup _ _)
  · intro a ha b hb he
    obtain ⟨ha1,ha2⟩ := (mem_pairs _ _ a).mp ha
    obtain ⟨hb1,hb2⟩ := (mem_pairs _ _ b).mp hb
    obtain ⟨wa1⟩ := (mem_allCopies _).mp ha1
    obtain ⟨wa2⟩ := (mem_allCopies _).mp ha2
    obtain ⟨wb1⟩ := (mem_allCopies _).mp hb1
    obtain ⟨wb2⟩ := (mem_allCopies _).mp hb2
    obtain ⟨h1,h2⟩ := combine_recovers wa1 wa2
    obtain ⟨h3,h4⟩ := combine_recovers wb1 wb2
    exact Prod.ext (h1.symm.trans (he ▸ h3)) (h2.symm.trans (he ▸ h4))

-- Exact local degree product for a vertex in one palette side.
theorem copyDegree_cut_left {k : Kind} {U C : Type} {n : Nat}
    {F : Graph k U C} {G : Graph k (Fin n) C} {P : C→Prop} (hcut : ColorCut F P)
    (x : Fin n) (hx : P (G.vertexColor x)) :
    copyDegree F G x=copyDegree (colorPart F P) G x * (allCopies (colorPart F (fun c => ¬P c)) G).length := by
  classical
  rw [copyDegree_of_enumeration F G x _ (combinedCopies_nodup F G P) (combinedCopies_complete hcut)]
  unfold combinedCopies
  rw [List.countP_map]
  let L := pairs (allCopies (colorPart F P) G) (allCopies (colorPart F (fun c => ¬P c)) G)
  have h : L.countP (fun xy => decide ((combine xy.1 xy.2).verts x))=L.countP (fun xy => decide (xy.1.verts x)) := by
    apply List.countP_congr
    intro xy hxy
    obtain ⟨_,hb⟩ := (mem_pairs _ _ xy).mp hxy
    obtain ⟨w⟩ := (mem_allCopies _).mp hb
    simp only [decide_eq_true_eq]
    change xy.1.verts x ∨ xy.2.verts x ↔ xy.1.verts x
    constructor
    · rintro (h|h)
      · exact h
      · exact False.elim (part_support w x h hx)
    · exact Or.inl
  change L.countP (fun xy => decide ((combine xy.1 xy.2).verts x)) = _
  rw [h]
  unfold L copyDegree
  exact count_pairs_left _ _ (fun S : Subgraph G => decide (S.verts x))

#print axioms split_recombine
#print axioms combine_isCopy
#print axioms combine_recovers
#print axioms combinedCopies_complete
#print axioms combinedCopies_nodup
#print axioms copyDegree_cut_left
end PaletteCut38
