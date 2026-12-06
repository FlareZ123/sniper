import Std

/-! Independent graph-local formalization of A37's original stopping-set
realization. The graph has two checkers per indexed check and two private
leaves per checker, with no extra edges. The guards between copies and
real-valued LP identities are proved in the independent review. -/
namespace FortTwinAgent9

inductive Vertex (X C : Type) where
  | var (x : X)
  | chk (c : C) (j : Bool)
  | leaf (c : C) (j b : Bool)
  deriving DecidableEq

open Vertex

def adj {X C : Type} (mem : C → X → Prop) : Vertex X C → Vertex X C → Prop
  | var x, chk c _ => mem c x
  | chk c _, var x => mem c x
  | chk c j, leaf d k _ => c = d ∧ j = k
  | leaf d k _, chk c j => c = d ∧ j = k
  | _, _ => False

def FortRule {V : Type} (A : V → V → Prop) (s : V → Bool) : Prop :=
  ∀ v, s v = false → ∀ u, A v u → s u = true →
    ∃ w, w ≠ u ∧ A v w ∧ s w = true

def Fort {V : Type} (A : V → V → Prop) (s : V → Bool) : Prop :=
  (∃ v, s v = true) ∧ FortRule A s

def Stopping {X C : Type} (mem : C → X → Prop) (S : X → Bool) : Prop :=
  (∃ x, S x = true) ∧
  ∀ c x, mem c x → S x = true → ∃ y, y ≠ x ∧ mem c y ∧ S y = true

def lift {X C : Type} (S : X → Bool) : Vertex X C → Bool
  | var x => S x
  | _ => false

theorem adj_symm {X C : Type} (mem : C → X → Prop) (v w : Vertex X C) :
    adj mem v w ↔ adj mem w v := by
  cases v <;> cases w <;> simp [adj, eq_comm]

theorem adj_irrefl {X C : Type} (mem : C → X → Prop) (v : Vertex X C) :
    ¬ adj mem v v := by cases v <;> simp [adj]

/-- The lift has exactly the intended fort condition, in both directions. -/
theorem lift_iff {X C : Type} (mem : C → X → Prop) (S : X → Bool) :
    Fort (adj mem) (lift S) ↔ Stopping mem S := by
  constructor
  · intro h
    obtain ⟨⟨v,hv⟩,hr⟩ := h
    refine ⟨?_,?_⟩
    · cases v with
      | var x => exact ⟨x,hv⟩
      | chk c j => simp [lift] at hv
      | leaf c j b => simp [lift] at hv
    · intro c x hcx hx
      obtain ⟨w,hw,hwa,hws⟩ := hr (chk c false) rfl (var x) hcx hx
      cases w with
      | var y =>
        exact ⟨y,fun e => hw (congrArg var e),hwa,hws⟩
      | chk d j => simp [adj] at hwa
      | leaf d j b => simp [lift] at hws
  · rintro ⟨⟨x,hx⟩,hr⟩
    refine ⟨⟨var x,hx⟩,?_⟩
    intro v hv u hA hs
    cases u with
    | var y =>
      cases v with
      | var x => simp [adj] at hA
      | chk c j =>
        obtain ⟨z,hz,hzc,hzs⟩ := hr c y hA hs
        exact ⟨var z,fun e => hz (Vertex.var.inj e),hzc,hzs⟩
      | leaf c j b => simp [adj] at hA
    | chk c j => simp [lift] at hs
    | leaf c j b => simp [lift] at hs

/-- Private leaves form one fort, and distinct checker pairs are disjoint. -/
def leafPair {X C : Type} [DecidableEq C] (c : C) (j : Bool) : Vertex X C → Bool
  | leaf d k _ => decide (c = d ∧ j = k)
  | _ => false

theorem leaf_pair_fort {X C : Type} [DecidableEq C] (mem : C → X → Prop)
    (c : C) (j : Bool) : Fort (adj mem) (leafPair c j) := by
  refine ⟨⟨leaf c j false,by simp [leafPair]⟩,?_⟩
  intro v hv u hA hs
  cases u with
  | var x => simp [leafPair] at hs
  | chk d k => simp [leafPair] at hs
  | leaf d k b =>
    have he : c = d ∧ j = k := of_decide_eq_true hs
    obtain ⟨rfl,rfl⟩ := he
    cases v with
    | var x => simp [adj] at hA
    | chk e l =>
      refine ⟨leaf c j (!b),?_,hA,by simp [leafPair]⟩
      intro eq
      have he := (Vertex.leaf.inj eq).2.2
      cases b <;> simp_all
    | leaf e l a => simp [adj] at hA

theorem leaf_pairs_disjoint {X C : Type} [DecidableEq C]
    (c d : C) (j k : Bool) (different : c ≠ d ∨ j ≠ k) (v : Vertex X C) :
    leafPair c j v = true → leafPair d k v = false := by
  intro h
  cases v with
  | var x => simp [leafPair] at h
  | chk c j => simp [leafPair] at h
  | leaf e l b =>
    simp [leafPair] at h ⊢
    obtain ⟨rfl,rfl⟩ := h
    rcases different with h | h <;> simp_all [eq_comm]

/-- A single leaf with a selected checker cannot lie outside a fort. -/
theorem checker_forces_leaves {X C : Type} (mem : C → X → Prop)
    (s : Vertex X C → Bool) (hr : FortRule (adj mem) s) (c : C) (j b : Bool)
    (hc : s (chk c j) = true) : s (leaf c j b) = true := by
  cases e : s (leaf c j b)
  · obtain ⟨w,hw,hwa,hws⟩ := hr (leaf c j b) e (chk c j) (by simp [adj]) hc
    cases w with
    | var x => simp [adj] at hwa
    | chk d k =>
      simp [adj] at hwa
      obtain ⟨rfl,rfl⟩ := hwa
      exact False.elim (hw rfl)
    | leaf d k a => simp [adj] at hwa
  · rfl

/-- The half-leaf cost <1 means at most one leaf vertex is selected. -/
def OneLeaf {X C : Type} (s : Vertex X C → Bool) : Prop :=
  ∀ c d j k a b, s (leaf c j a) = true → s (leaf d k b) = true →
    (leaf c j a : Vertex X C) = leaf d k b

theorem no_checker {X C : Type} (mem : C → X → Prop) (s : Vertex X C → Bool)
    (hr : FortRule (adj mem) s) (small : OneLeaf s) (c : C) (j : Bool) :
    s (chk c j) = false := by
  cases e : s (chk c j)
  · rfl
  · have hf := checker_forces_leaves mem s hr c j false e
    have ht := checker_forces_leaves mem s hr c j true e
    have h := small c c j j false true hf ht
    simp at h

/-- A fort with at most one selected leaf projects to a nonempty variable
selection, and every check meeting it has another selected variable. -/
theorem small_fort_projection {X C : Type} (mem : C → X → Prop)
    (s : Vertex X C → Bool) (hfort : Fort (adj mem) s) (small : OneLeaf s) :
    Stopping mem (fun x => s (var x)) := by
  obtain ⟨⟨v,hv⟩,hr⟩ := hfort
  have hn := no_checker mem s hr small
  refine ⟨?_,?_⟩
  · cases v with
    | var x => exact ⟨x,hv⟩
    | chk c j => exact False.elim (Bool.noConfusion ((hn c j).symm.trans hv))
    | leaf c j b =>
      obtain ⟨w,hw,hwa,hws⟩ := hr (chk c j) (hn c j) (leaf c j b) (by simp [adj]) hv
      cases w with
      | var x => exact ⟨x,hws⟩
      | chk d k => simp [adj] at hwa
      | leaf d k a => exact False.elim (hw (small d c k j a b hws hv))
  · intro c x hcx hx
    by_cases h : ∃ y, y ≠ x ∧ mem c y ∧ s (var y) = true
    · exact h
    · have needLeaf : ∀ j, ∃ b, s (leaf c j b) = true := by
        intro j
        obtain ⟨w,hw,hwa,hws⟩ := hr (chk c j) (hn c j) (var x) hcx hx
        cases w with
        | var y => exact False.elim (h ⟨y,fun e => hw (congrArg var e),hwa,hws⟩)
        | chk d k => simp [adj] at hwa
        | leaf d k b =>
          simp [adj] at hwa
          obtain ⟨rfl,rfl⟩ := hwa
          exact ⟨b,hws⟩
      obtain ⟨a,ha⟩ := needLeaf false
      obtain ⟨b,hb⟩ := needLeaf true
      have he := small c c false true a b ha hb
      simp at he

end FortTwinAgent9

#print axioms FortTwinAgent9.adj_symm
#print axioms FortTwinAgent9.lift_iff
#print axioms FortTwinAgent9.leaf_pair_fort
#print axioms FortTwinAgent9.leaf_pairs_disjoint
#print axioms FortTwinAgent9.small_fort_projection
