import Std

namespace CubicLift48

abbrev Edge (α : Type) := α × α

def Adj (E : List (Edge α)) (a b : α) : Prop := (a,b) ∈ E ∨ (b,a) ∈ E

inductive Reach (E : List (Edge α)) : α → α → Prop where
  | refl (a : α) : Reach E a a
  | step {a b c : α} : Adj E a b → Reach E b c → Reach E a c

theorem adj_symm {E : List (Edge α)} {a b : α} (h : Adj E a b) : Adj E b a := h.symm

theorem edge_reach {E : List (Edge α)} {a b : α} (h : Adj E a b) : Reach E a b :=
  Reach.step h (.refl b)

theorem reach_trans {E : List (Edge α)} {a b c : α} (h : Reach E a b) (k : Reach E b c) : Reach E a c := by
  induction h with
  | refl _ => exact k
  | step e _ ih => exact Reach.step e (ih k)

theorem reach_symm {E : List (Edge α)} {a b : α} (h : Reach E a b) : Reach E b a := by
  induction h with
  | refl a => exact .refl a
  | step e _ ih => exact reach_trans ih (edge_reach (adj_symm e))

theorem reach_map {E : List (Edge α)} {F : List (Edge β)} (f : α → β)
    (hf : ∀ a b, Adj E a b → Reach F (f a) (f b)) {a b : α} (h : Reach E a b) :
    Reach F (f a) (f b) := by
  induction h with
  | refl a => exact .refl (f a)
  | @step a b c e _ ih => exact reach_trans (hf a b e) ih

def mapEdge (f : α → β) (e : Edge α) : Edge β := (f e.1, f e.2)

def Connected (V : List α) (E : List (Edge α)) : Prop :=
  ∀ a ∈ V, ∀ b ∈ V, Reach E a b

def Closed (V : List α) (E : List (Edge α)) : Prop :=
  ∀ e ∈ E, e.1 ∈ V ∧ e.2 ∈ V

-- Standard finite (undirected multigraph) tree criterion.  Each list edge
-- is one edge occurrence, so loops and multiplicities are counted.
def Tree (V : List α) (E : List (Edge α)) : Prop :=
  V.Nodup ∧ V ≠ [] ∧ Closed V E ∧ Connected V E ∧ E.length + 1 = V.length

theorem nodup_map_inj (f : α → β) (hf : ∀ a b, f a = f b → a = b)
    {V : List α} (h : V.Nodup) : (V.map f).Nodup := by
  induction V with
  | nil => simp
  | cons a V ih =>
    rcases List.nodup_cons.mp h with ⟨ha,hV⟩
    apply List.nodup_cons.mpr
    constructor
    · intro hm
      obtain ⟨b,hb,hfb⟩ := List.mem_map.mp hm
      exact ha (hf b a hfb ▸ hb)
    · exact ih hV

theorem tree_map (f : α → β) (hf : ∀ a b, f a = f b → a = b)
    {V : List α} {E : List (Edge α)} (h : Tree V E) :
    Tree (V.map f) (E.map (mapEdge f)) := by
  rcases h with ⟨hN,hne,hcl,hcon,hcount⟩
  refine ⟨nodup_map_inj f hf hN, ?_, ?_, ?_, by simpa using hcount⟩
  · intro hm
    exact hne (List.map_eq_nil_iff.mp hm)
  · intro e he
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp he
    exact ⟨List.mem_map_of_mem (hcl d hd).1,List.mem_map_of_mem (hcl d hd).2⟩
  · intro a ha b hb
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hb
    apply reach_map f _ (hcon x hx y hy)
    intro u v huv
    apply edge_reach
    rcases huv with he|he
    · exact Or.inl (List.mem_map_of_mem (f:=mapEdge f) he)
    · exact Or.inr (List.mem_map_of_mem (f:=mapEdge f) he)

def addLeafEdges (a : α) (E : List (Edge α)) : List (Edge (Option α)) :=
  (some a, none) :: E.map (mapEdge some)

def subdivEdges (a b : α) (P Q : List (Edge α)) : List (Edge (Option α)) :=
  (some a, none) :: (some b, none) :: (P ++ Q).map (mapEdge some)

theorem mapped_reach_with {E : List (Edge α)} {F : List (Edge β)} (f : α → β)
    (h : ∀ e ∈ E, Reach F (f e.1) (f e.2)) {a b : α} (r : Reach E a b) :
    Reach F (f a) (f b) := by
  apply reach_map f _ r
  intro x y he
  rcases he with he | he
  · exact h (x,y) he
  · exact reach_symm (h (y,x) he)

theorem liftConnected {V : List α} {E : List (Edge α)} {F : List (Edge (Option α))}
    {a : α} (ha : a ∈ V) (hc : Connected V E)
    (hm : ∀ e ∈ E, Reach F (some e.1) (some e.2))
    (haNone : Reach F (some a) none) : Connected (none :: V.map some) F := by
  have hOld (x y : α) (hx : x ∈ V) (hy : y ∈ V) : Reach F (some x) (some y) :=
    mapped_reach_with some hm (hc x hx y hy)
  intro x hx y hy
  simp only [List.mem_cons, List.mem_map] at hx hy
  rcases hx with rfl | ⟨x,hx,rfl⟩
  · rcases hy with rfl | ⟨y,hy,rfl⟩
    · exact .refl none
    · exact reach_trans (reach_symm haNone) (hOld a y ha hy)
  · rcases hy with rfl | ⟨y,hy,rfl⟩
    · exact reach_trans (hOld x a hx ha) haNone
    · exact hOld x y hx hy

theorem liftNodup {V : List α} (h : V.Nodup) : (none :: V.map some).Nodup := by
  apply List.nodup_cons.mpr
  refine ⟨?_, nodup_map_inj some (fun _ _ h => Option.some.inj h) h⟩
  simp

theorem addLeafTree {V : List α} {E : List (Edge α)} {a : α} (ha : a ∈ V)
    (h : Tree V E) : Tree (none :: V.map some) (addLeafEdges a E) := by
  rcases h with ⟨hn,_,hcl,hc,hcount⟩
  refine ⟨liftNodup hn, by simp, ?_, ?_, ?_⟩
  · intro e he
    simp only [addLeafEdges,List.mem_cons,List.mem_map] at he
    rcases he with rfl | ⟨d,hd,rfl⟩
    · simp [ha]
    · exact ⟨List.mem_cons_of_mem _ (List.mem_map_of_mem (hcl d hd).1),
              List.mem_cons_of_mem _ (List.mem_map_of_mem (hcl d hd).2)⟩
  · apply liftConnected ha hc
    · intro e he
      exact edge_reach (Or.inl (List.mem_cons_of_mem _ (List.mem_map_of_mem (f:=mapEdge some) he)))
    · exact edge_reach (Or.inl (List.mem_cons_self))
  · simp [addLeafEdges]; omega

theorem subdivTree {V : List α} {P Q : List (Edge α)} {a b : α}
    (h : Tree V (P ++ (a,b) :: Q)) : Tree (none :: V.map some) (subdivEdges a b P Q) := by
  rcases h with ⟨hn,_,hcl,hc,hcount⟩
  have heab : (a,b) ∈ P ++ (a,b) :: Q := List.mem_append.mpr (Or.inr List.mem_cons_self)
  obtain ⟨ha,hb⟩ := hcl (a,b) heab
  have hA : Reach (subdivEdges a b P Q) (some a) none := edge_reach (Or.inl List.mem_cons_self)
  have hB : Reach (subdivEdges a b P Q) none (some b) := edge_reach (Or.inr (List.mem_cons_of_mem _ List.mem_cons_self))
  have hIn (e : Edge α) (he : e ∈ P ++ Q) : e ∈ P ++ (a,b) :: Q := by
    rcases List.mem_append.mp he with he|he
    · exact List.mem_append.mpr (Or.inl he)
    · exact List.mem_append.mpr (Or.inr (List.mem_cons_of_mem _ he))
  refine ⟨liftNodup hn, by simp, ?_, ?_, ?_⟩
  · intro e he
    simp only [subdivEdges,List.mem_cons,List.mem_map] at he
    rcases he with rfl|rfl|⟨d,hd,rfl⟩
    · simp [ha]
    · simp [hb]
    · exact ⟨List.mem_cons_of_mem _ (List.mem_map_of_mem (hcl d (hIn d hd)).1),
              List.mem_cons_of_mem _ (List.mem_map_of_mem (hcl d (hIn d hd)).2)⟩
  · apply liftConnected ha hc _ hA
    intro e he
    rcases List.mem_append.mp he with he|he
    · have hM := List.mem_map_of_mem (f:=mapEdge some) (List.mem_append.mpr (Or.inl he) : e ∈ P ++ Q)
      exact edge_reach (Or.inl (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hM)))
    · rcases List.mem_cons.mp he with rfl|he
      · exact reach_trans hA hB
      · have hM := List.mem_map_of_mem (f:=mapEdge some) (List.mem_append.mpr (Or.inr he) : e ∈ P ++ Q)
        exact edge_reach (Or.inl (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hM)))
  · simp [subdivEdges] at hcount ⊢; omega

#print axioms addLeafTree
#print axioms subdivTree
#print axioms tree_map

def edgePred (p : α → Bool) (e : Edge α) : Bool := p e.1 && p e.2

def inside (p : α → Bool) (E : List (Edge α)) : List (Edge α) := E.filter (edgePred p)

def outside (p : α → Bool) (E : List (Edge α)) : List (Edge α) := inside (fun x => !p x) E

def extendPred (p : α → Bool) : Option α → Bool
  | none => true
  | some a => p a

theorem filter_map_some (p : α → Bool) (V : List α) :
    (V.map some).filter (extendPred p) = (V.filter p).map some := by
  rw [List.filter_map]
  rfl

theorem inside_map_some (p : α → Bool) (E : List (Edge α)) :
    inside (extendPred p) (E.map (mapEdge some)) = (inside p E).map (mapEdge some) := by
  unfold inside
  rw [List.filter_map]
  rfl

theorem outside_map_some (p : α → Bool) (E : List (Edge α)) :
    outside (extendPred p) (E.map (mapEdge some)) = (outside p E).map (mapEdge some) := by
  unfold outside inside
  rw [List.filter_map]
  rfl

theorem subdivClosed {V : List α} {P Q : List (Edge α)} {a b : α}
    (hcl : Closed V (P ++ (a,b) :: Q)) : Closed (none :: V.map some) (subdivEdges a b P Q) := by
  have heab : (a,b) ∈ P ++ (a,b) :: Q := List.mem_append.mpr (Or.inr List.mem_cons_self)
  obtain ⟨ha,hb⟩ := hcl (a,b) heab
  intro e he
  simp only [subdivEdges,List.mem_cons,List.mem_map] at he
  rcases he with rfl|rfl|⟨d,hd,rfl⟩
  · simp [ha]
  · simp [hb]
  · have hIn : d ∈ P ++ (a,b) :: Q := by
      rcases List.mem_append.mp hd with hd|hd
      · exact List.mem_append.mpr (Or.inl hd)
      · exact List.mem_append.mpr (Or.inr (List.mem_cons_of_mem _ hd))
    exact ⟨List.mem_cons_of_mem _ (List.mem_map_of_mem (hcl d hIn).1),
              List.mem_cons_of_mem _ (List.mem_map_of_mem (hcl d hIn).2)⟩

-- A partition certificate for the *entire* edge list and vertex list.
def IndependentTreePartition (p : α → Bool) (V : List α) (E : List (Edge α)) : Prop :=
  V.Nodup ∧ Closed V E ∧ Tree (V.filter p) (inside p E) ∧ outside p E = []

theorem subdivision_preserves_partition (p : α → Bool) {V : List α} {P Q : List (Edge α)} {a b : α}
    (h : IndependentTreePartition p V (P ++ (a,b) :: Q)) :
    IndependentTreePartition (extendPred p) (none :: V.map some) (subdivEdges a b P Q) := by
  rcases h with ⟨hn,hcl,ht,hi⟩
  have heab : (a,b) ∈ P ++ (a,b) :: Q := List.mem_append.mpr (Or.inr List.mem_cons_self)
  obtain ⟨ha,hb⟩ := hcl (a,b) heab
  have hrem : outside p (P ++ Q) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro e he
    apply List.filter_eq_nil_iff.mp hi e
    rcases List.mem_append.mp he with he | he
    · exact List.mem_append.mpr (Or.inl he)
    · exact List.mem_append.mpr (Or.inr (List.mem_cons_of_mem _ he))
  have hnf : ¬ (p a = false ∧ p b = false) := by
    intro hh
    have hc := List.filter_eq_nil_iff.mp hi (a,b) heab
    exact hc (by simp [edgePred,hh.1,hh.2])
  refine ⟨liftNodup hn, subdivClosed hcl, ?_, ?_⟩
  · have hV : (none :: V.map some).filter (extendPred p) = none :: (V.filter p).map some := by
      rw [List.filter_cons_of_pos (show extendPred p none = true from rfl), filter_map_some]
    rw [hV]
    have heNew : inside (extendPred p) (subdivEdges a b P Q) =
        ((if p a then [(some a,none)] else []) ++ (if p b then [(some b,none)] else [])) ++
        (inside p (P ++ Q)).map (mapEdge some) := by
      unfold subdivEdges
      change inside (extendPred p) ((some a,none)::(some b,none)::(P++Q).map (mapEdge some)) = _
      cases haP : p a <;> cases hbP : p b <;>
        simp [inside,edgePred,extendPred,haP,hbP,List.filter_map,Function.comp_def,mapEdge] <;> rfl
    rw [heNew]
    cases haP : p a <;> cases hbP : p b
    · exact False.elim (hnf ⟨haP,hbP⟩)
    · have hbt : b ∈ V.filter p := List.mem_filter.mpr ⟨hb,hbP⟩
      have ht' : Tree (V.filter p) (inside p (P ++ Q)) := by
        simpa [inside,edgePred,List.filter_append,haP,hbP] using ht
      simpa [haP,hbP,addLeafEdges] using addLeafTree hbt ht'
    · have hat : a ∈ V.filter p := List.mem_filter.mpr ⟨ha,haP⟩
      have ht' : Tree (V.filter p) (inside p (P ++ Q)) := by
        simpa [inside,edgePred,List.filter_append,haP,hbP] using ht
      simpa [haP,hbP,addLeafEdges] using addLeafTree hat ht'
    · have ht' : Tree (V.filter p) (inside p P ++ (a,b) :: inside p Q) := by
        simpa [inside,edgePred,List.filter_append,haP,hbP] using ht
      have hs := subdivTree ht'
      simpa [haP,hbP,subdivEdges,inside,List.filter_append] using hs
  · have heNew : outside (extendPred p) (subdivEdges a b P Q) =
        (outside p (P ++ Q)).map (mapEdge some) := by
      simp [outside,inside,subdivEdges,edgePred,extendPred,List.filter_map,Function.comp_def,mapEdge] <;> rfl
    simp [heNew,hrem]

#print axioms subdivision_preserves_partition

def pairPred (p : α → Bool) : Sum α Bool → Bool
  | .inl a => p a
  | .inr _ => false

def pairV (V : List α) : List (Sum α Bool) := .inr false :: .inr true :: V.map Sum.inl

def pairEdges (E : List (Edge α)) (a b c d : α) : List (Edge (Sum α Bool)) :=
  (.inr false,.inr true) :: (.inl a,.inr false) :: (.inl b,.inr false) ::
  (.inl c,.inr true) :: (.inl d,.inr true) :: E.map (mapEdge Sum.inl)

-- Adds the two marked vertices on the complement side, with all four
-- attachment vertices on the tree side.  The sole new complement edge
-- is literally the marked edge.
theorem adjoin_marked_edge (p : α → Bool) {V : List α} {E : List (Edge α)} {a b c d : α}
    (h : IndependentTreePartition p V E)
    (ha : a ∈ V.filter p) (hb : b ∈ V.filter p) (hc : c ∈ V.filter p) (hd : d ∈ V.filter p) :
    (pairV V).Nodup ∧ Closed (pairV V) (pairEdges E a b c d) ∧
    Tree ((pairV V).filter (pairPred p)) (inside (pairPred p) (pairEdges E a b c d)) ∧
    outside (pairPred p) (pairEdges E a b c d) = [(.inr false,.inr true)] := by
  rcases h with ⟨hn,hcl,ht,hi⟩
  obtain ⟨haV,haP⟩ := List.mem_filter.mp ha
  obtain ⟨hbV,hbP⟩ := List.mem_filter.mp hb
  obtain ⟨hcV,hcP⟩ := List.mem_filter.mp hc
  obtain ⟨hdV,hdP⟩ := List.mem_filter.mp hd
  refine ⟨?_,?_,?_,?_⟩
  · have hm : (V.map (Sum.inl : α → Sum α Bool)).Nodup :=
      nodup_map_inj Sum.inl (fun _ _ h => Sum.inl.inj h) hn
    simp only [pairV,List.nodup_cons]
    refine ⟨?_,?_,hm⟩ <;> simp [List.mem_map]
  · have memOld (x : α) (hx : x ∈ V) : Sum.inl x ∈ pairV V := by
      exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_map_of_mem hx))
    have hf : Sum.inr false ∈ pairV V := List.mem_cons_self
    have ht : Sum.inr true ∈ pairV V := List.mem_cons_of_mem _ List.mem_cons_self
    intro e he
    simp only [pairEdges,List.mem_cons,List.mem_map] at he
    rcases he with rfl|rfl|rfl|rfl|rfl|⟨f,hf',rfl⟩
    · exact ⟨hf,ht⟩
    · exact ⟨memOld a haV,hf⟩
    · exact ⟨memOld b hbV,hf⟩
    · exact ⟨memOld c hcV,ht⟩
    · exact ⟨memOld d hdV,ht⟩
    · exact ⟨memOld f.1 (hcl f hf').1,memOld f.2 (hcl f hf').2⟩
  · have hV : (pairV V).filter (pairPred p) = (V.filter p).map (Sum.inl : α → Sum α Bool) := by
      simp [pairV,pairPred,List.filter_map,Function.comp_def] <;> rfl
    have hE : inside (pairPred p) (pairEdges E a b c d) = (inside p E).map (mapEdge Sum.inl) := by
      simp [inside,pairEdges,edgePred,pairPred,List.filter_map,Function.comp_def,mapEdge] <;> rfl
    rw [hV,hE]
    exact tree_map Sum.inl (fun _ _ h => Sum.inl.inj h) ht
  · have hE : outside (pairPred p) (pairEdges E a b c d) =
        (.inr false,.inr true) :: (outside p E).map (mapEdge Sum.inl) := by
      simp [outside,inside,pairEdges,edgePred,pairPred,List.filter_map,
        Function.comp_def,mapEdge,haP,hbP,hcP,hdP] <;> rfl
    rw [hE,hi]
    rfl

-- Arithmetic after the four subdivisions and two new complement vertices.
-- The standard cubic cross-edge identity gives 4*j = m + 2*c + 2*t.
theorem odd_order_partition (m j c t k : Nat) (hm : m = 4*k+2)
    (hj : j = k+1) (hc : c ≥ 1) (h : 4*j = m+2*c+2*t) : c = 1 ∧ t = 0 := by omega

theorem marked_edge_partition (m j k : Nat) (hm : m=4*k)
    (h : 4*j=m+2*1+2*1) : j=k+1 := by omega

-- Each denominator in the local failure union bound is at least 2*n.
theorem local_first_denominator (n i : Nat) (hn : n ≥ 28) (hi : i < 4) :
    3*n-3-2*i ≥ 2*n := by omega

theorem local_second_denominator (n j : Nat) (hn : n ≥ 28) (hj : j < 8) :
    3*n-11-2*j ≥ 2*n := by omega

theorem local_error_numerator :
    2 + (List.range 4).foldl (fun s i => s + (3+i)) 0 +
      (List.range 8).foldl (fun s j => s + (7+j)) 0 + 16 = 120 := by decide

#print axioms adjoin_marked_edge
#print axioms odd_order_partition
#print axioms marked_edge_partition
#print axioms local_first_denominator
#print axioms local_second_denominator
#print axioms local_error_numerator
end CubicLift48
