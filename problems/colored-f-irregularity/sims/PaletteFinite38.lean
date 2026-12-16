import PaletteGraphModel38
import Lean

namespace PaletteFinite38
open PaletteGraphModel38

-- All ordered subsets of a fixed finite carrier. Every predicate on the
-- carrier has a representative in this list, even if it is undecidable.
def allSubsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x::xs => allSubsets xs ++ (allSubsets xs).map (x::·)

theorem filter_in_allSubsets {α : Type} (p : α→Bool) (xs : List α) :
    xs.filter p ∈ allSubsets xs := by
  induction xs with
  | nil => simp [allSubsets]
  | cons x xs ih =>
    cases h : p x with
    | false => simp [allSubsets,h,ih]
    | true => simp [allSubsets,h,ih,List.mem_map]

noncomputable def uniqueList {α : Type} : List α → List α
  | [] => []
  | x::xs => by
    classical
    exact if x∈uniqueList xs then uniqueList xs else x::uniqueList xs

theorem uniqueList_mem {α : Type} (x : α) (xs : List α) :
    x∈uniqueList xs ↔ x∈xs := by
  classical
  induction xs generalizing x with
  | nil => simp [uniqueList]
  | cons y ys ih =>
    rw [uniqueList]
    split
    · rename_i h
      rw [ih y] at h
      simp only [List.mem_cons,ih x]
      constructor
      · exact Or.inr
      · intro hh; exact hh.elim (fun e => e.symm ▸ h) id
    · simp [ih x]

theorem uniqueList_nodup {α : Type} (xs : List α) : (uniqueList xs).Nodup := by
  classical
  induction xs with
  | nil => simp [uniqueList]
  | cons x xs ih =>
    rw [uniqueList]
    split
    · exact ih
    · rename_i h
      exact List.nodup_cons.mpr ⟨h,ih⟩

-- All ordered pairs, including loops. The validity predicate excludes loops.
def allPairs (n : Nat) : List (Fin n × Fin n) :=
  (List.finRange n).flatMap (fun x => (List.finRange n).map (fun y => (x,y)))

theorem mem_allPairs {n : Nat} (p : Fin n×Fin n) : p∈allPairs n := by
  rcases p with ⟨x,y⟩
  exact List.mem_flatMap.mpr ⟨x,List.mem_finRange x,List.mem_map.mpr ⟨y,List.mem_finRange y,rfl⟩⟩

def validSelection {k : Kind} {n : Nat} {C : Type} (G : Graph k (Fin n) C)
    (vs : List (Fin n)) (es : List (Fin n×Fin n)) : Prop :=
  (∀ u v, (u,v)∈es → u∈vs ∧ v∈vs ∧ G.edgeColor u v ≠ none) ∧
  (k=.undirected → ∀ u v, (u,v)∈es ↔ (v,u)∈es)

noncomputable def mkSelection {k : Kind} {n : Nat} {C : Type} (G : Graph k (Fin n) C)
    (p : List (Fin n) × List (Fin n×Fin n)) : Option (Subgraph G) := by
  classical
  exact if h : validSelection G p.1 p.2 then
    some ⟨fun v => v∈p.1,fun u v => (u,v)∈p.2,h.1,h.2⟩ else none

noncomputable def selectionRecords (n : Nat) : List (List (Fin n) × List (Fin n×Fin n)) :=
  (allSubsets (List.finRange n)).flatMap (fun vs => (allSubsets (allPairs n)).map (fun es => (vs,es)))

noncomputable def allSubgraphs {k : Kind} {n : Nat} {C : Type} (G : Graph k (Fin n) C) : List (Subgraph G) :=
  uniqueList ((selectionRecords n).filterMap (mkSelection G))

-- The enumeration includes all actual subgraphs, not just induced ones.
theorem allSubgraphs_complete {k : Kind} {n : Nat} {C : Type} {G : Graph k (Fin n) C}
    (S : Subgraph G) : S∈allSubgraphs G := by
  classical
  let vs := (List.finRange n).filter (fun v => decide (S.verts v))
  let es := (allPairs n).filter (fun uv => decide (S.edges uv.1 uv.2))
  have hv : ∀ v, v∈vs ↔ S.verts v := by
    intro v; simp [vs,List.mem_finRange]
  have he : ∀ u v, (u,v)∈es ↔ S.edges u v := by
    intro u v; simp [es,mem_allPairs]
  have hvalid : validSelection G vs es := by
    constructor
    · intro u v h
      obtain ⟨h1,h2,h3⟩ := S.valid u v ((he u v).mp h)
      exact ⟨(hv u).mpr h1,(hv v).mpr h2,h3⟩
    · intro hk u v; rw [he,he]; exact S.symmetric hk u v
  have hrec : (vs,es)∈selectionRecords n := by
    exact List.mem_flatMap.mpr ⟨vs,filter_in_allSubsets _ _,List.mem_map.mpr ⟨es,filter_in_allSubsets _ _,rfl⟩⟩
  have hh : mkSelection G (vs,es)=some S := by
    unfold mkSelection
    split
    · rename_i h
      congr 1
      exact subgraph_ext _ _ hv he
    · rename_i h; exact False.elim (h hvalid)
  rw [allSubgraphs,uniqueList_mem]
  exact List.mem_filterMap.mpr ⟨(vs,es),hrec,hh⟩

theorem allSubgraphs_nodup {k : Kind} {n : Nat} {C : Type} (G : Graph k (Fin n) C) :
    (allSubgraphs G).Nodup := uniqueList_nodup _

-- A duplicate-free list of all literal colored F-copies; isomorphism
-- witnesses are used ONLY in the predicate, not counted as copies.
noncomputable def allCopies {k : Kind} {U C : Type} {n : Nat}
    (F : Graph k U C) (G : Graph k (Fin n) C) : List (Subgraph G) := by
  classical
  exact uniqueList ((allSubgraphs G).filter (fun S => decide (IsCopy F G S)))

theorem mem_allCopies {k : Kind} {U C : Type} {n : Nat} {F : Graph k U C}
    {G : Graph k (Fin n) C} (S : Subgraph G) :
    S∈allCopies F G ↔ IsCopy F G S := by
  classical
  rw [allCopies,uniqueList_mem,List.mem_filter]
  simp [allSubgraphs_complete S]

theorem allCopies_nodup {k : Kind} {U C : Type} {n : Nat} (F : Graph k U C) (G : Graph k (Fin n) C) :
    (allCopies F G).Nodup := uniqueList_nodup _

noncomputable def copyDegree {k : Kind} {U C : Type} {n : Nat} (F : Graph k U C)
    (G : Graph k (Fin n) C) (v : Fin n) : Nat := by
  classical
  exact (allCopies F G).countP (fun S => decide (S.verts v))

-- Counts are independent of any duplicate-free complete enumeration.
theorem copyDegree_of_enumeration {k : Kind} {U C : Type} {n : Nat} (F : Graph k U C)
    (G : Graph k (Fin n) C) (v : Fin n) (L : List (Subgraph G)) (hd : L.Nodup)
    (hm : ∀ S, S∈L ↔ IsCopy F G S) :
    copyDegree F G v = (by classical exact L.countP (fun S => decide (S.verts v))) := by
  classical
  have hp : (allCopies F G).Perm L := (List.perm_ext_iff_of_nodup (allCopies_nodup F G) hd).mpr
    (fun S => (mem_allCopies S).trans (hm S).symm)
  exact hp.countP_eq _

def Irregular {k : Kind} {U C : Type} {n : Nat} (F : Graph k U C)
    (G : Graph k (Fin n) C) : Prop :=
  ∀ x y, copyDegree F G x=copyDegree F G y → x=y

def Positive {k : Kind} {U C : Type} {n : Nat} (F : Graph k U C)
    (G : Graph k (Fin n) C) : Prop := ∀ v, 0<copyDegree F G v

def Graph.usesColor {k : Kind} {U C : Type} (F : Graph k U C) (c : C) : Prop :=
  (∃ u, F.vertexColor u=c) ∨ ∃ u v, F.edgeColor u v=some c

def StrictPalette {k : Kind} {U V C : Type} (F : Graph k U C) (G : Graph k V C) : Prop :=
  ∀ c, Graph.usesColor G c → Graph.usesColor F c

-- This is equivalence in the edge-containing core generated by underlying
-- adjacency and equality of actual vertex colors. It is the same relation
-- as grouping weak components into connected palette-overlap clusters.
inductive PaletteReach {k : Kind} {U C : Type} (F : Graph k U C) :
    CoreVertex F → CoreVertex F → Prop where
  | refl (u) : PaletteReach F u u
  | adj {u v} : F.edgeColor u.val v.val≠none ∨ F.edgeColor v.val u.val≠none → PaletteReach F u v
  | color {u v} : F.vertexColor u.val=F.vertexColor v.val → PaletteReach F u v
  | trans {u v w} : PaletteReach F u v → PaletteReach F v w → PaletteReach F u w

theorem paletteReach_symm {k : Kind} {U C : Type} {F : Graph k U C} {u v : CoreVertex F}
    (h : PaletteReach F u v) : PaletteReach F v u := by
  induction h with
  | refl u => exact .refl u
  | adj h => exact .adj (h.elim Or.inr Or.inl)
  | color h => exact .color h.symm
  | trans _ _ h1 h2 => exact .trans h2 h1

-- In a simple graph/orientation a connected two-vertex core cluster
-- is exactly one edge or arc, never two antiparallel arcs.
def SingleEdgeCluster {k : Kind} {U C : Type} (F : Graph k U C) (u v : CoreVertex F) : Prop :=
  u≠v ∧ (F.edgeColor u.val v.val≠none ∨ F.edgeColor v.val u.val≠none) ∧
    ∀ w, PaletteReach F u w ↔ w=u ∨ w=v

def Exclusive {k : Kind} {U C : Type} (F : Graph k U C) (x : IsolateVertex F) : Prop :=
  ∀ u : CoreVertex F, F.vertexColor x.val≠F.vertexColor u.val

def GoodPattern {k : Kind} {U C : Type} (F : Graph k U C) : Prop :=
  Nonempty (CoreVertex F) ∧
  (∀ x y : IsolateVertex F, Exclusive F x → Exclusive F y → x=y) ∧
  (∀ u v : CoreVertex F, SingleEdgeCluster F u v → F.vertexColor u.val≠F.vertexColor v.val) ∧
  (∀ u v : CoreVertex F, SingleEdgeCluster F u v →
    ∃ x : IsolateVertex F, F.vertexColor x.val=F.vertexColor u.val ∨ F.vertexColor x.val=F.vertexColor v.val)

-- Unbounded order is the literal assertion needed; if the host palette is
-- fixed and finite it also implies and is implied by infinitely many
-- pairwise nonisomorphic finite hosts. C need not itself be finite here.
def UnboundedStrict {k : Kind} {U C : Type} (F : Graph k U C) : Prop :=
  ∀ M : Nat, ∃ n : Nat, M<n ∧ ∃ G : Graph k (Fin n) C,
    StrictPalette F G ∧ Irregular F G ∧ Positive F G

def UnboundedIrregular {k : Kind} {U C : Type} (F : Graph k U C) : Prop :=
  ∀ M : Nat, ∃ n : Nat, M<n ∧ ∃ G : Graph k (Fin n) C, Irregular F G

-- Exact formal targets for the candidate, NOT asserted as Lean theorems.
-- The analytic manuscript proves this stronger pair of implications.
def FullClassification : Prop :=
  ∀ (k : Kind) (m : Nat) (C : Type) (F : Graph k (Fin m) C),
    (UnboundedIrregular F → GoodPattern F) ∧ (GoodPattern F → UnboundedStrict F)

#print axioms allSubgraphs_complete
#print axioms allSubgraphs_nodup
#print axioms mem_allCopies
#print axioms allCopies_nodup
#print axioms copyDegree_of_enumeration
#print axioms paletteReach_symm
end PaletteFinite38
