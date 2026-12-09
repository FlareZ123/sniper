import Std

namespace FortHubAgent11

-- A second distinct neighbor exists whenever an outside vertex has one.
def Fort {V : Type} (E : V → V → Prop) (F : V → Prop) : Prop :=
  (∃ x, F x) ∧ ∀ x y, ¬ F x → F y → E x y → ∃ z, z ≠ y ∧ F z ∧ E x z

def Disjoint {V : Type} (F R : V → Prop) : Prop := ∀ v, F v → ¬ R v

theorem disjoint_symm {V : Type} {F R : V → Prop} (d : Disjoint F R) : Disjoint R F := by
  intro v hr hf
  exact d v hf hr

-- If all other neighbors of x are absent, absence of x forces absence of y.
theorem stepAbsent {V : Type} {E : V → V → Prop} {F : V → Prop}
    (h : Fort E F) {x y : V} (hx : ¬ F x) (exy : E x y)
    (hother : ∀ z, E x z → z ≠ y → ¬ F z) : ¬ F y := by
  intro hy
  obtain ⟨z, hne, hz, he⟩ := h.2 x y hx hy exy
  exact hother z he hne hz

-- The literal eleven-vertex graph, with all original edges.
inductive B where
  | a | b | c | x | y | u1 | u2 | u3 | v1 | v2 | v3
  deriving DecidableEq, Repr
open B

def nbr : B → List B
  | a => [b,c,x,u1]
  | b => [a,c,y,v1]
  | c => [a,b,u3,v3]
  | x => [a]
  | y => [b]
  | u1 => [a,u2]
  | u2 => [u1,u3]
  | u3 => [u2,c]
  | v1 => [b,v2]
  | v2 => [v1,v3]
  | v3 => [v2,c]

def baseAdj (v w : B) : Prop := w ∈ nbr v
instance (v w : B) : Decidable (baseAdj v w) := inferInstanceAs (Decidable (w ∈ nbr v))

theorem base_simple (v w : B) : ¬ baseAdj v v ∧ (baseAdj v w ↔ baseAdj w v) := by
  cases v <;> cases w <;> decide

-- Each of the two literal forcing pairs hits every nonempty fort. The nine
-- steps are the forcing sequence, read as backward exclusion of a fort.
theorem base_hit_xu {F : B → Prop} (h : Fort baseAdj F) : F x ∨ F u1 := by
  classical
  apply Classical.byContradiction
  intro hn
  have hx : ¬ F x := fun q => hn (Or.inl q)
  have hu1 : ¬ F u1 := fun q => hn (Or.inr q)
  have ha : ¬ F a := stepAbsent h hx (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hu2 : ¬ F u2 := stepAbsent h hu1 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hu3 : ¬ F u3 := stepAbsent h hu2 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hc : ¬ F c := stepAbsent h hu3 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hb : ¬ F b := stepAbsent h ha (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hv3 : ¬ F v3 := stepAbsent h hc (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hv2 : ¬ F v2 := stepAbsent h hv3 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hv1 : ¬ F v1 := stepAbsent h hv2 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hy : ¬ F y := stepAbsent h hb (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  obtain ⟨v,hv⟩ := h.1
  cases v <;> contradiction

theorem base_hit_yv {F : B → Prop} (h : Fort baseAdj F) : F y ∨ F v1 := by
  classical
  apply Classical.byContradiction
  intro hn
  have hy : ¬ F y := fun q => hn (Or.inl q)
  have hv1 : ¬ F v1 := fun q => hn (Or.inr q)
  have hb : ¬ F b := stepAbsent h hy (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hv2 : ¬ F v2 := stepAbsent h hv1 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hv3 : ¬ F v3 := stepAbsent h hv2 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hc : ¬ F c := stepAbsent h hv3 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have ha : ¬ F a := stepAbsent h hb (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hu3 : ¬ F u3 := stepAbsent h hc (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hu2 : ¬ F u2 := stepAbsent h hu3 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hu1 : ¬ F u1 := stepAbsent h hu2 (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  have hx : ¬ F x := stepAbsent h ha (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj, nbr])
  obtain ⟨v,hv⟩ := h.1
  cases v <;> contradiction

-- A convenient form of the fort condition for concrete vertices.
theorem forceMember {F : B → Prop} (h : Fort baseAdj F) {v w z : B}
    (hv : ¬ F v) (hw : F w) (hvw : baseAdj v w)
    (only : ∀ t, baseAdj v t → t ≠ w → F t → t = z) : F z := by
  obtain ⟨t, hne, ht, het⟩ := h.2 v w hv hw hvw
  simpa [only t het hne ht] using ht

-- If two disjoint forts color a branch, alternation reaches c with its color.
theorem a_color {F R : B → Prop} (hF : Fort baseAdj F) (hR : Fort baseAdj R)
    (d : Disjoint F R) (ha : F a) : F x ∧ R u1 ∧ F c := by
  classical
  have hx : F x := by
    apply Classical.byContradiction
    intro hnx
    exact (stepAbsent hF hnx (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj,nbr])) ha
  have hru1 : R u1 := (base_hit_xu hR).resolve_left (d x hx)
  have hfu2 : F u2 := forceMember hF (fun q => d u1 q hru1) ha (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  have hru3 : R u3 := forceMember hR (d u2 hfu2) hru1 (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  have hfc : F c := forceMember hF (fun q => d u3 q hru3) hfu2 (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  exact ⟨hx,hru1,hfc⟩

theorem b_color {F R : B → Prop} (hF : Fort baseAdj F) (hR : Fort baseAdj R)
    (d : Disjoint F R) (hb : F b) : F y ∧ R v1 ∧ F c := by
  classical
  have hy : F y := by
    apply Classical.byContradiction
    intro hny
    exact (stepAbsent hF hny (by decide) (by intro z hz hne; cases z <;> simp_all [baseAdj,nbr])) hb
  have hrv1 : R v1 := (base_hit_yv hR).resolve_left (d y hy)
  have hfv2 : F v2 := forceMember hF (fun q => d v1 q hrv1) hb (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  have hrv3 : R v3 := forceMember hR (d v2 hfv2) hrv1 (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  have hfc : F c := forceMember hF (fun q => d v3 q hrv3) hfv2 (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  exact ⟨hy,hrv1,hfc⟩

theorem no_a {F R : B → Prop} (hF : Fort baseAdj F) (hR : Fort baseAdj R)
    (d : Disjoint F R) : ¬ F a := by
  intro ha
  obtain ⟨hx,hu,hc⟩ := a_color hF hR d ha
  have hnx := d x hx
  have hnc := d c hc
  have hrb : R b := forceMember hR (d a ha) hu (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  exact hnc (b_color hR hF (disjoint_symm d) hrb).2.2

theorem no_b {F R : B → Prop} (hF : Fort baseAdj F) (hR : Fort baseAdj R)
    (d : Disjoint F R) : ¬ F b := by
  intro hb
  obtain ⟨hy,hv,hc⟩ := b_color hF hR d hb
  have hny := d y hy
  have hnc := d c hc
  have hra : R a := forceMember hR (d b hb) hv (by decide)
    (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
  exact hnc (a_color hR hF (disjoint_symm d) hra).2.2

theorem base_overlap {F R : B → Prop} (hF : Fort baseAdj F) (hR : Fort baseAdj R) :
    ∃ v, F v ∧ R v := by
  classical
  apply Classical.byContradiction
  intro h
  have d : Disjoint F R := fun v hf hr => h ⟨v,hf,hr⟩
  have hfa := no_a hF hR d
  have hfb := no_b hF hR d
  have hra := no_a hR hF (disjoint_symm d)
  have hrb := no_b hR hF (disjoint_symm d)
  rcases base_hit_xu hF with hx | hu
  · have hru := (base_hit_xu hR).resolve_left (d x hx)
    have hfu : ¬ F u1 := fun q => d u1 q hru
    have hrx := d x hx
    have hfc : F c := forceMember hF hfa hx (by decide)
      (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
    have hrc : R c := forceMember hR hra hru (by decide)
      (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
    exact d c hfc hrc
  · have hrx := (base_hit_xu hR).resolve_right (d u1 hu)
    have hfx : ¬ F x := fun q => d x q hrx
    have hru := d u1 hu
    have hfc : F c := forceMember hF hfa hu (by decide)
      (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
    have hrc : R c := forceMember hR hra hrx (by decide)
      (by intro t ht hn hf; cases t <;> simp_all [baseAdj,nbr])
    exact d c hfc hrc


inductive Slot where
  | f1 | f2 | f3 | f4
  deriving DecidableEq, Repr
open Slot

def witnesses : Slot → List B
  | f1 => [c,u1,u3,v1,v2]
  | f2 => [c,u1,u2,v1,v3]
  | f3 => [a,u2,u3,x,y]
  | f4 => [b,v2,v3,x,y]

def baseWitness (j : Slot) (v : B) : Prop := v ∈ witnesses j
instance (j : Slot) (v : B) : Decidable (baseWitness j v) := inferInstanceAs (Decidable (v ∈ witnesses j))

theorem base_witness_fort (j : Slot) : Fort baseAdj (baseWitness j) := by
  constructor
  · cases j
    · exact ⟨c, by decide⟩
    · exact ⟨c, by decide⟩
    · exact ⟨a, by decide⟩
    · exact ⟨b, by decide⟩
  · intro v w hv hw he
    cases j <;> cases v <;> cases w <;>
      simp_all [baseWitness,witnesses,baseAdj,nbr] <;> first | exact ⟨a, by decide, by decide, by decide⟩ | exact ⟨b, by decide, by decide, by decide⟩ | exact ⟨c, by decide, by decide, by decide⟩ | exact ⟨x, by decide, by decide, by decide⟩ | exact ⟨y, by decide, by decide, by decide⟩ | exact ⟨u1, by decide, by decide, by decide⟩ | exact ⟨u2, by decide, by decide, by decide⟩ | exact ⟨u3, by decide, by decide, by decide⟩ | exact ⟨v1, by decide, by decide, by decide⟩ | exact ⟨v2, by decide, by decide, by decide⟩ | exact ⟨v3, by decide, by decide, by decide⟩

theorem base_attachment (j : Slot) : baseWitness j x ↔ baseWitness j y := by
  cases j <;> decide

def slots : List Slot := [f1,f2,f3,f4]

theorem base_load (v : B) : (slots.filter (fun j => decide (baseWitness j v))).length ≤ 2 := by
  cases v <;> decide

-- The actual graph G_k. There are k independent copies of B, and a hub
-- adjacent to their two original leaves, and to two new degree-one vertices.
inductive Vertex (k : Nat) where
  | hub
  | leaf (side : Bool)
  | block (i : Fin k) (v : B)
  deriving DecidableEq, Repr
open Vertex

def attach (v : B) : Prop := v = x ∨ v = y

def adj {k : Nat} : Vertex k → Vertex k → Prop
  | hub, leaf _ => True
  | leaf _, hub => True
  | hub, block _ v => attach v
  | block _ v, hub => attach v
  | block i v, block j w => i = j ∧ baseAdj v w
  | _, _ => False

theorem global_simple {k : Nat} (v w : Vertex k) : ¬ adj v v ∧ (adj v w ↔ adj w v) := by
  constructor
  · cases v <;> simp [adj]
    exact (base_simple _ a).1
  · cases v <;> cases w <;> simp [adj]
    exact ⟨fun h => ⟨h.1.symm, (base_simple _ _).2.mp h.2⟩, fun h => ⟨h.1.symm, (base_simple _ _).2.mpr h.2⟩⟩

def inBlock {k : Nat} (i : Fin k) (F : B → Prop) : Vertex k → Prop
  | block j v => j = i ∧ F v
  | _ => False

def bothLeaves {k : Nat} : Vertex k → Prop
  | leaf _ => True
  | _ => False

def restrict {k : Nat} (F : Vertex k → Prop) (i : Fin k) : B → Prop := fun v => F (block i v)

-- Local forts lift iff their attachment intersection is not a singleton.
theorem lift_fort {k : Nat} (i : Fin k) {F : B → Prop} (h : Fort baseAdj F)
    (ha : F x ↔ F y) : Fort (@adj k) (inBlock i F) := by
  constructor
  · obtain ⟨v,hv⟩ := h.1
    exact ⟨block i v, rfl, hv⟩
  · intro v w hv hw he
    cases w with
    | hub => simp [inBlock] at hw
    | leaf _ => simp [inBlock] at hw
    | block j w =>
      obtain ⟨rfl,hw⟩ := hw
      cases v with
      | hub =>
        rcases he with rfl | rfl
        · exact ⟨block j y, by simp, ⟨rfl,ha.mp hw⟩, Or.inr rfl⟩
        · exact ⟨block j x, by simp, ⟨rfl,ha.mpr hw⟩, Or.inl rfl⟩
      | leaf _ => simp [adj] at he
      | block l v =>
        obtain ⟨rfl,he⟩ := he
        have hv' : ¬ F v := fun q => hv ⟨rfl,q⟩
        obtain ⟨z,hn,hz,hvz⟩ := h.2 v w hv' hw he
        exact ⟨block l z, by simp [hn], ⟨rfl,hz⟩, ⟨rfl,hvz⟩⟩

theorem leaf_fort (k : Nat) : Fort (@adj k) bothLeaves := by
  constructor
  · exact ⟨leaf false, trivial⟩
  · intro v w hv hw he
    cases w with
    | hub => simp [bothLeaves] at hw
    | block _ _ => simp [bothLeaves] at hw
    | leaf b =>
      cases v with
      | hub => exact ⟨leaf (!b), by cases b <;> simp, trivial,trivial⟩
      | block _ _ => simp [adj] at he
      | leaf _ => exact False.elim (hv trivial)

theorem restriction_fort {k : Nat} {F : Vertex k → Prop} (h : Fort (@adj k) F)
    (hn : ¬ F hub) (i : Fin k) (hne : ∃ v, F (block i v)) : Fort baseAdj (restrict F i) := by
  constructor
  · exact hne
  · intro v w hv hw he
    obtain ⟨z,hzNe,hz,hvz⟩ := h.2 (block i v) (block i w) hv hw ⟨rfl,he⟩
    cases z with
    | hub => exact False.elim (hn hz)
    | leaf _ => simp [adj] at hvz
    | block j z =>
      obtain ⟨rfl,hvz⟩ := hvz
      exact ⟨z,fun h => hzNe (by rw [h]),hz,hvz⟩

theorem hub_implies_leaf {k : Nat} {F : Vertex k → Prop} (h : Fort (@adj k) F)
    (hh : F hub) (b : Bool) : F (leaf b) := by
  classical
  apply Classical.byContradiction
  intro hn
  exact (stepAbsent h hn (y := hub) trivial (by intro z hz hne; cases z <;> simp_all [adj])) hh

theorem no_block_implies_leaves {k : Nat} {F : Vertex k → Prop} (h : Fort (@adj k) F)
    (hn : ¬ F hub) (hb : ∀ i v, ¬ F (block i v)) (b : Bool) : F (leaf b) := by
  classical
  obtain ⟨v,hv⟩ := h.1
  cases v with
  | hub => exact False.elim (hn hv)
  | block i v => exact False.elim (hb i v hv)
  | leaf c =>
    by_cases hbc : b = c
    · simpa [hbc] using hv
    · obtain ⟨z,hzNe,hz,he⟩ := h.2 hub (leaf c) hn hv trivial
      cases z with
      | hub => exact False.elim (hn hz)
      | block i v => exact False.elim (hb i v hz)
      | leaf d =>
        have hdc : d ≠ c := fun eq => hzNe (by rw [eq])
        have hbd : b = d := by cases b <;> cases c <;> cases d <;> simp_all
        simpa [hbd] using hz

-- The (2k+1)-vertex transversal: one new leaf and x,u1 in every block.
def seed {k : Nat} : Vertex k → Prop
  | leaf false => True
  | block _ v => v = x ∨ v = u1
  | _ => False

theorem seed_hits {k : Nat} {F : Vertex k → Prop} (h : Fort (@adj k) F) : ∃ v, seed v ∧ F v := by
  classical
  by_cases hh : F hub
  · exact ⟨leaf false,trivial,hub_implies_leaf h hh false⟩
  by_cases hb : ∃ i v, F (block i v)
  · obtain ⟨i,v,hv⟩ := hb
    rcases base_hit_xu (restriction_fort h hh i ⟨v,hv⟩) with hx | hu
    · exact ⟨block i x,Or.inl rfl,hx⟩
    · exact ⟨block i u1,Or.inr rfl,hu⟩
  · have hb' : ∀ i v, ¬ F (block i v) := fun i v hv => hb ⟨i,v,hv⟩
    exact ⟨leaf false,trivial,no_block_implies_leaves h hh hb' false⟩

-- A disjoint fort family has an injective tag in Option (Fin k).
-- none tags the two new leaves; some i tags a nonempty local restriction.
noncomputable def tag {k : Nat} (F : Vertex k → Prop) : Option (Fin k) := by
  classical
  exact if F hub then none else if h : ∃ i, ∃ v, F (block i v) then some (Classical.choose h) else none

theorem tag_none_leaf {k : Nat} {F : Vertex k → Prop} (h : Fort (@adj k) F)
    (ht : tag F = none) : F (leaf false) := by
  classical
  by_cases hh : F hub
  · exact hub_implies_leaf h hh false
  by_cases hb : ∃ i, ∃ v, F (block i v)
  · simp [tag,hh,hb] at ht
  · exact no_block_implies_leaves h hh (fun i v hv => hb ⟨i,v,hv⟩) false

theorem tag_some_restrict {k : Nat} {F : Vertex k → Prop} (h : Fort (@adj k) F)
    {i : Fin k} (ht : tag F = some i) : Fort baseAdj (restrict F i) := by
  classical
  by_cases hh : F hub
  · simp [tag,hh] at ht
  by_cases hb : ∃ i, ∃ v, F (block i v)
  · have hi : Classical.choose hb = i := by simpa [tag,hh,hb] using ht
    have hv := Classical.choose_spec hb
    rw [hi] at hv
    exact restriction_fort h hh i hv
  · simp [tag,hh,hb] at ht

theorem disjoint_distinct_tags {k : Nat} {F R : Vertex k → Prop} (hF : Fort (@adj k) F)
    (hR : Fort (@adj k) R) (d : Disjoint F R) : tag F ≠ tag R := by
  intro heq
  cases htf : tag F with
  | none =>
    have htr : tag R = none := heq.symm.trans htf
    exact d (leaf false) (tag_none_leaf hF htf) (tag_none_leaf hR htr)
  | some i =>
    have htr : tag R = some i := heq.symm.trans htf
    obtain ⟨v,hvF,hvR⟩ := base_overlap (tag_some_restrict hF htf) (tag_some_restrict hR htr)
    exact d (block i v) hvF hvR

-- Cardinal upper bound, not a finite-instance search.
theorem fort_family_bound {k : Nat} (fs : List (Vertex k → Prop))
    (hf : ∀ F ∈ fs, Fort (@adj k) F)
    (hd : fs.Pairwise Disjoint) : fs.length ≤ k+1 := by
  classical
  let tags := fs.map tag
  have hnodup : tags.Nodup := by
    change List.Pairwise (fun a b => a ≠ b) (fs.map tag)
    rw [List.pairwise_map]
    induction fs with
    | nil => exact List.Pairwise.nil
    | cons F rest ih =>
      rw [List.pairwise_cons] at hd ⊢
      exact ⟨fun R hr => disjoint_distinct_tags (hf F (by simp)) (hf R (by simp [hr])) (hd.1 R hr),
        ih (fun R hr => hf R (by simp [hr])) hd.2⟩
  let allTags : List (Option (Fin k)) := none :: (List.finRange k).map some
  have hsub : tags ⊆ allTags := by
    intro a ha
    cases a with
    | none => simp [allTags]
    | some i => simp [allTags,List.mem_finRange]
  have hlen := hnodup.length_le_of_subset hsub
  simpa [tags,allTags,Nat.add_comm] using hlen


-- A matching lower certificate of k+1 pairwise disjoint forts.
def disjointWitnesses (k : Nat) : List (Vertex k → Prop) :=
  bothLeaves :: (List.finRange k).map (fun i => inBlock i (baseWitness f1))

theorem fort_family_exact (k : Nat) :
    ∃ fs : List (Vertex k → Prop), fs.length = k+1 ∧
      (∀ F ∈ fs, Fort (@adj k) F) ∧ fs.Pairwise Disjoint := by
  refine ⟨disjointWitnesses k, by simp [disjointWitnesses], ?_, ?_⟩
  · intro F hF
    simp only [disjointWitnesses,List.mem_cons,List.mem_map] at hF
    rcases hF with rfl | ⟨i,hi,rfl⟩
    · exact leaf_fort k
    · exact lift_fort i (base_witness_fort f1) (base_attachment f1)
  · unfold disjointWitnesses
    rw [List.pairwise_cons,List.pairwise_map]
    constructor
    · intro F hF v hv
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hF
      cases v <;> simp_all [bothLeaves,inBlock]
    · have h := List.nodup_finRange k
      exact h.imp (by
        intro i j hij v hv hrv
        cases v with
        | hub => exact hv
        | leaf _ => exact hv
        | block l v => exact hij (hv.1.symm.trans hrv.1))

-- Scaled nonnegative rational covers are represented by natural weights,
-- with common positive denominator d. The same inequalities also cover d=0.
def allB : List B := [a,b,c,x,y,u1,u2,u3,v1,v2,v3]
noncomputable def localMass (w : B → Nat) (F : B → Prop) : Nat := by
  classical
  exact (allB.map (fun v => if F v then w v else 0)).sum
noncomputable def mass {k : Nat} (w : Vertex k → Nat) (F : Vertex k → Prop) : Nat := by
  classical
  exact (if F hub then w hub else 0) + (if F (leaf false) then w (leaf false) else 0) +
    (if F (leaf true) then w (leaf true) else 0) +
    ((List.finRange k).map (fun i => localMass (fun v => w (block i v)) (restrict F i))).sum

theorem sum_zero {A : Type} (l : List A) : (l.map (fun _ => (0 : Nat))).sum = 0 := by
  induction l <;> simp_all

theorem sum_single {A : Type} [DecidableEq A] (l : List A) (i : A) (n : Nat)
    (hn : l.Nodup) (hi : i ∈ l) : (l.map (fun j => if j=i then n else 0)).sum = n := by
  induction l with
  | nil => simp at hi
  | cons a t ih =>
    rw [List.nodup_cons] at hn
    simp only [List.mem_cons] at hi
    by_cases h : a = i
    · subst a
      have hz : (t.map (fun j => if j=i then n else 0)).sum = 0 := by
        have hm : t.map (fun j => if j=i then n else 0) = t.map (fun _ => (0 : Nat)) := by
          apply List.map_congr_left
          intro j hj
          have hji : j ≠ i := fun e => hn.1 (e ▸ hj)
          simp [hji]
        rw [hm,sum_zero]
      simp [hz]
    · have hit : i ∈ t := hi.resolve_left (Ne.symm h)
      simp [h,ih hn.2 hit]

theorem localMass_empty (w : B → Nat) : localMass w (fun _ => False) = 0 := by
  simp [localMass,allB]

theorem mass_lift {k : Nat} (w : Vertex k → Nat) (i : Fin k) (F : B → Prop) :
    mass w (inBlock i F) = localMass (fun v => w (block i v)) F := by
  classical
  let n := localMass (fun v => w (block i v)) F
  have hm : ((List.finRange k).map (fun j => localMass (fun v => w (block j v)) (restrict (inBlock i F) j))) =
      (List.finRange k).map (fun j => if j=i then n else 0) := by
    apply List.map_congr_left
    intro j hj
    by_cases h : j=i
    · subst j
      simp [restrict,inBlock,n,localMass]
    · simp [restrict,inBlock,h,localMass,allB]
  simp only [mass,inBlock]
  rw [hm,sum_single _ i n (List.nodup_finRange k) (List.mem_finRange i)]
  simp [n]

theorem mass_leaves {k : Nat} (w : Vertex k → Nat) : mass w bothLeaves = w (leaf false) + w (leaf true) := by
  classical
  simp [mass,bothLeaves,restrict,localMass,allB,sum_zero]

theorem local_lower (w : B → Nat) (d : Nat) (h : ∀ j, d ≤ localMass w (baseWitness j)) :
    2*d ≤ localMass w (fun _ => True) := by
  have h1 := h f1
  have h2 := h f2
  have h3 := h f3
  have h4 := h f4
  simp [localMass,allB,baseWitness,witnesses] at h1 h2 h3 h4 ⊢
  omega

theorem sum_lower {A : Type} (l : List A) (f : A → Nat) (d : Nat)
    (h : ∀ a ∈ l, d ≤ f a) : l.length*d ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp [Nat.succ_mul]
    omega

theorem scaled_cover_lower {k : Nat} (w : Vertex k → Nat) (d : Nat)
    (h : ∀ F, Fort (@adj k) F → d ≤ mass w F) :
    (2*k+1)*d ≤ mass w (fun _ => True) := by
  have hl := h bothLeaves (leaf_fort k)
  rw [mass_leaves] at hl
  have hb : ∀ i : Fin k, 2*d ≤ localMass (fun v => w (block i v)) (fun _ => True) := by
    intro i
    apply local_lower _ d
    intro j
    have hj := h (inBlock i (baseWitness j)) (lift_fort i (base_witness_fort j) (base_attachment j))
    rwa [mass_lift] at hj
  have hs := sum_lower (List.finRange k) (fun i => localMass (fun v => w (block i v)) (fun _ => True)) (2*d) (fun i _ => hb i)
  rw [List.length_finRange] at hs
  have he : (2*k+1)*d = k*(2*d)+d := by rw [Nat.add_mul,Nat.mul_comm 2 k,Nat.mul_assoc,Nat.one_mul]
  rw [he]
  simp only [mass,ite_true]
  change k*(2*d)+d ≤ w hub + w (leaf false) + w (leaf true) + ((List.finRange k).map (fun i => localMass (fun v => w (block i v)) (fun _ => True))).sum
  omega

theorem sum_member {A : Type} (l : List A) (f : A → Nat) (a : A) (ha : a ∈ l) : f a ≤ (l.map f).sum := by
  induction l with
  | nil => simp at ha
  | cons b t ih =>
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ht
    · simp
    · have h := ih ht
      simp
      omega

theorem vertex_mass {k : Nat} (w : Vertex k → Nat) (F : Vertex k → Prop) (v : Vertex k) (hv : F v) : w v ≤ mass w F := by
  classical
  cases v with
  | hub => simp [mass,hv] <;> omega
  | leaf b => cases b <;> simp [mass,hv] <;> omega
  | block i v =>
    have hv' : v ∈ allB := by cases v <;> simp [allB]
    have hb := sum_member allB (fun u => if F (block i u) then w (block i u) else 0) v hv'
    change (if F (block i v) then w (block i v) else 0) ≤ localMass (fun u => w (block i u)) (restrict F i) at hb
    rw [if_pos hv] at hb
    have hi := sum_member (List.finRange k) (fun j => localMass (fun u => w (block j u)) (restrict F j)) i (List.mem_finRange i)
    have hloc : w (block i v) ≤ localMass (fun u => w (block i u)) (restrict F i) := hb
    have hsum : ((List.finRange k).map (fun j => localMass (fun u => w (block j u)) (restrict F j))).sum ≤ mass w F := by
      unfold mass
      omega
    exact Nat.le_trans hloc (Nat.le_trans hi hsum)

noncomputable def seedWeight {k : Nat} (d : Nat) (v : Vertex k) : Nat := by
  classical
  exact if seed v then d else 0

theorem scaled_cover_upper (k d : Nat) : ∃ w : Vertex k → Nat,
    (∀ F, Fort (@adj k) F → d ≤ mass w F) ∧ mass w (fun _ => True) = (2*k+1)*d := by
  classical
  refine ⟨seedWeight d, ?_, ?_⟩
  · intro F hF
    obtain ⟨v,hv,hFv⟩ := seed_hits hF
    have h := vertex_mass (seedWeight d) F v hFv
    simpa [seedWeight,hv] using h
  · have h : ((List.finRange k).map (fun i => localMass (fun v => seedWeight d (block i v)) (fun _ => True))) =
        (List.finRange k).map (fun _ => d+d) := by
      apply List.map_congr_left
      intro i hi
      simp [localMass,allB,seedWeight,seed]
    have hsum : ∀ (l : List (Fin k)), (l.map (fun _ => d+d)).sum = l.length*(d+d) := by
      intro l
      induction l with
      | nil => simp
      | cons a t ih => simp [ih,Nat.succ_mul,Nat.add_comm]
    have h0 : seedWeight (k:=k) d hub = 0 := by simp [seedWeight,seed]
    have h1 : seedWeight (k:=k) d (leaf false) = d := by simp [seedWeight,seed]
    have h2 : seedWeight (k:=k) d (leaf true) = 0 := by simp [seedWeight,seed]
    simp only [mass,ite_true,h0,h1,h2,Nat.zero_add,Nat.add_zero]
    change d + ((List.finRange k).map (fun i => localMass (fun v => seedWeight d (block i v)) (fun _ => True))).sum = _
    rw [h,hsum,List.length_finRange]
    rw [Nat.add_mul,Nat.mul_comm 2 k,Nat.mul_assoc,Nat.one_mul,Nat.two_mul]
    omega

#print axioms base_overlap
#print axioms global_simple
#print axioms seed_hits
#print axioms fort_family_bound
#print axioms fort_family_exact
#print axioms scaled_cover_lower
#print axioms scaled_cover_upper

end FortHubAgent11
