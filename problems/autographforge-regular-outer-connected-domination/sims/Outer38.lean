import Std

-- Structural proof adapted from Outer30TwoCore.lean (Agent30, blob 5c3931b3c7200441614a3023cba4cf1716c8ec9f).
-- New graph, finite covering checks, and exact 38-vertex instance: Agent64.

set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Outer38
abbrev V := Fin 38
abbrev I := Fin 2
abbrev Hub := Fin 3

def hub (h : Hub) : V := ⟨35+h.val, by have := h.isLt; omega⟩
def x : V := hub 0
def y : V := hub 1
def z : V := hub 2

def coreB (i : I) (v : V) : Bool :=
  if i.val = 0 then decide (v.val < 19) else decide (19 ≤ v.val ∧ v.val < 35)
def Core (i : I) (v : V) : Prop := coreB i v = true
instance (i : I) (v : V) : Decidable (Core i v) := inferInstanceAs (Decidable (coreB i v = true))
def hubB (v : V) : Bool := decide (35 ≤ v.val)

-- New 6-regular complement on 19 labels, found by degree-preserving edge switches.
-- The local proof checks the literal masks, not the search.
def compA : Array (BitVec 19) := #[67460,396312,91169,364610,139490,21652,108568,262961,402049,168321,67623,312386,180776,196948,301092,23112,9293,13074,18826]

def attach (u : V) : V :=
  if u.val < 19 then
    if u.val < 4 then x else if u.val < 8 then z else y
  else if (u.val-19)%4 < 2 then x else z

def adjB (u v : V) : Bool :=
  if coreB 0 u && coreB 0 v then
    u != v && !((compA[u.val]!).getLsbD v.val)
  else if coreB 1 u && coreB 1 v then
    decide ((u.val-19)/4 ≠ (v.val-19)/4)
  else if hubB u && hubB v then
    decide ((u = y ∧ v ≠ y) ∨ (v = y ∧ u ≠ y))
  else if hubB u then decide (u = attach v)
  else if hubB v then decide (v = attach u)
  else false

def Adj (u v : V) : Prop := adjB u v = true
instance (u v : V) : Decidable (Adj u v) := inferInstanceAs (Decidable (adjB u v = true))

theorem graph_sym : ∀ u v : V, Adj u v ↔ Adj v u := by decide
theorem graph_simple : ∀ u : V, ¬ Adj u u := by decide
theorem graph_regular : ∀ u : V, ((List.finRange 38).filter (adjB u)).length = 13 := by decide

def Layer (i : I) (h : Hub) (v : V) : Prop := Core i v ∧ attach v = hub h
instance (i : I) (h : Hub) (v : V) : Decidable (Layer i h v) := inferInstanceAs (Decidable (Core i v ∧ attach v = hub h))

def HasLayer (i : I) (h : Hub) : Prop := ∃ v : V, Layer i h v
instance (i : I) (h : Hub) : Decidable (HasLayer i h) := inferInstanceAs (Decidable (∃ v : V, Layer i h v))

theorem cross : ∀ (i : I) (a b : V), Core i a → ¬ Core i b → Adj a b →
  ∃ h : Hub, b = hub h ∧ HasLayer i h := by decide

theorem only_attachment : ∀ (i : I) (a w : V) (h : Hub),
  ¬ Core i a → Layer i h w → Adj a w → a = hub h := by decide

theorem layer_escape : ∀ (i : I) (h : Hub) (a : V), HasLayer i h → Core i a →
  ∃ w : V, Layer i h w ∧ w ≠ a ∧ ¬ Adj a w := by decide

theorem core0_pair_escape : ∀ a b : V, Core 0 a → Core 0 b →
  ∃ w : V, Core 0 w ∧ w ≠ a ∧ w ≠ b ∧ ¬ Adj a w ∧ ¬ Adj b w := by decide

theorem core_disjoint : ∀ v : V, Core 0 v → ¬ Core 1 v := by decide
theorem core_disjoint' : ∀ v : V, Core 1 v → ¬ Core 0 v := by decide
theorem any_hub : ∀ v : V, hubB v = true → ∃ h : Hub, v = hub h := by decide
theorem no_hubs_in_cores : ∀ (i : I) (h : Hub), ¬ Core i (hub h) := by decide
theorem via_hubs : ∀ v : V, v = y ∨ Adj v y ∨ Adj v x ∨ Adj v z := by decide

inductive Reach (D : List V) : V → V → Prop where
  | refl {u : V} : u ∉ D → Reach D u u
  | cons {u v w : V} : u ∉ D → Adj u v → Reach D v w → Reach D u w

def ConnectedOutside (D : List V) : Prop := ∀ u v : V, u ∉ D → v ∉ D → Reach D u v

def DomAt (D : List V) (v : V) : Prop := v ∈ D ∨ ∃ u : V, u ∈ D ∧ Adj u v
def Dominating (D : List V) : Prop := ∀ v : V, DomAt D v
def TotalDom (D : List V) : Prop := ∀ v : V, ∃ u : V, u ∈ D ∧ Adj u v

theorem reach_start {D : List V} {u v : V} (r : Reach D u v) : u ∉ D := by
  cases r with
  | refl h => exact h
  | cons h _ _ => exact h

theorem reach_trans {D : List V} {u v w : V} (a : Reach D u v) (b : Reach D v w) : Reach D u w := by
  induction a with
  | refl _ => exact b
  | cons h e _ ih => exact Reach.cons h e (ih b)

theorem reach_rev {D : List V} {u v : V} (r : Reach D u v) : Reach D v u := by
  induction r with
  | refl h => exact Reach.refl h
  | @cons u k v hu e t ih =>
    exact reach_trans ih (Reach.cons (reach_start t) ((graph_sym u k).mp e) (Reach.refl hu))

theorem connected_hubs (D : List V) (hx : x ∉ D) (hy : y ∉ D) (hz : z ∉ D) : ConnectedOutside D := by
  have toY (u : V) (hu : u ∉ D) : Reach D u y := by
    rcases via_hubs u with h|h|h|h
    · rw [h]; exact Reach.refl hy
    · exact Reach.cons hu h (Reach.refl hy)
    · exact Reach.cons hu h (Reach.cons hx (by decide) (Reach.refl hy))
    · exact Reach.cons hu h (Reach.cons hz (by decide) (Reach.refl hy))
  intro u v hu hv
  exact reach_trans (toY u hu) (reach_rev (toY v hv))

theorem layer_survives_path {D : List V} {u v : V} (i : I) (r : Reach D u v)
    (hu : Core i u) (hv : ¬ Core i v) : ∃ h : Hub, hub h ∉ D ∧ HasLayer i h := by
  induction r with
  | refl _ => exact False.elim (hv hu)
  | @cons a b c _ e t ih =>
    by_cases hb : Core i b
    · exact ih hb hv
    · obtain ⟨h,hh,hl⟩ := cross i a b hu hb e
      exact ⟨h,hh ▸ reach_start t,hl⟩

def part (i : I) (D : List V) : List V := D.filter (coreB i)
def hubPart (D : List V) : List V := D.filter hubB

theorem mem_part {i : I} {D : List V} {u : V} : u ∈ part i D ↔ u ∈ D ∧ Core i u := by
  simp [part, Core]

theorem mem_hubPart {D : List V} {u : V} : u ∈ hubPart D ↔ u ∈ D ∧ hubB u = true := by
  simp [hubPart]

theorem partition_length (D : List V) : (part 0 D).length + (part 1 D).length + (hubPart D).length = D.length := by
  induction D with
  | nil => rfl
  | cons a t ih =>
    unfold part hubPart at *
    have hp : (coreB 0 a = true ∧ coreB 1 a = false ∧ hubB a = false) ∨
        (coreB 0 a = false ∧ coreB 1 a = true ∧ hubB a = false) ∨
        (coreB 0 a = false ∧ coreB 1 a = false ∧ hubB a = true) := by
      have hh : ∀ v : V, (coreB 0 v = true ∧ coreB 1 v = false ∧ hubB v = false) ∨
        (coreB 0 v = false ∧ coreB 1 v = true ∧ hubB v = false) ∨
        (coreB 0 v = false ∧ coreB 1 v = false ∧ hubB v = true) := by decide
      exact hh a
    rcases hp with ⟨h0,h1,hh⟩|⟨h0,h1,hh⟩|⟨h0,h1,hh⟩ <;> simp [h0,h1,hh] <;> omega

theorem small_survivor (D S : List V) (hd : D.length ≤ 4) (hs : S.length = 5) (hn : S.Nodup) :
  ∃ v : V, v ∈ S ∧ v ∉ D := by
  apply Classical.byContradiction
  intro h
  have sub : S ⊆ D := by
    intro v hv
    by_cases hm : v ∈ D
    · exact hm
    · exact False.elim (h ⟨v,hv,hm⟩)
  have le := hn.length_le_of_subset sub
  omega

def samp0 : List V := [0,1,2,3,4]
def samp1 : List V := [19,20,21,22,23]
theorem samp0_core : ∀ v : V, v ∈ samp0 → Core 0 v := by decide
theorem samp1_core : ∀ v : V, v ∈ samp1 → Core 1 v := by decide

theorem two_surviving_layers (D : List V) (hd : D.length ≤ 4) (conn : ConnectedOutside D) :
  (∃ h : Hub, hub h ∉ D ∧ HasLayer 0 h) ∧ (∃ h : Hub, hub h ∉ D ∧ HasLayer 1 h) := by
  obtain ⟨a,ha,han⟩ := small_survivor D samp0 hd (by decide) (by decide)
  obtain ⟨b,hb,hbn⟩ := small_survivor D samp1 hd (by decide) (by decide)
  have hca := samp0_core a ha
  have hcb := samp1_core b hb
  exact ⟨layer_survives_path 0 (conn a b han hbn) hca (core_disjoint' b hcb),
    layer_survives_path 1 (conn b a hbn han) hcb (core_disjoint a hca)⟩

def sample (i : I) : V := if i.val = 0 then 0 else 19
theorem sample_core : ∀ i : I, Core i (sample i) := by decide

theorem pad_one (i : I) (A : List V) (hlen : A.length ≤ 1) (hh : ∀ u ∈ A, Core i u) :
    ∃ a : V, Core i a ∧ ∀ u ∈ A, u = a := by
  cases A with
  | nil => exact ⟨sample i,sample_core i,by simp⟩
  | cons a t =>
    have ha := hh a (by simp)
    cases t with
    | nil => exact ⟨a,ha,by simp⟩
    | cons b r => simp at hlen

theorem pad_two (i : I) (A : List V) (hlen : A.length ≤ 2) (hh : ∀ u ∈ A, Core i u) :
    ∃ a b : V, Core i a ∧ Core i b ∧ ∀ u ∈ A, u = a ∨ u = b := by
  cases A with
  | nil => exact ⟨sample i,sample i,sample_core i,sample_core i,by simp⟩
  | cons a t =>
    have ha := hh a (by simp)
    cases t with
    | nil => exact ⟨a,a,ha,ha,by simp⟩
    | cons b r =>
      have hb := hh b (by simp)
      cases r with
      | nil => exact ⟨a,b,ha,hb,by simp⟩
      | cons c s => simp at hlen

theorem exposed_part_ge_two (D : List V) (dom : Dominating D) (i : I) (h : Hub)
    (hs : hub h ∉ D) (hl : HasLayer i h) : 2 ≤ (part i D).length := by
  by_cases hh : 2 ≤ (part i D).length
  · exact hh
  · obtain ⟨a,ha,hsub⟩ := pad_one i (part i D) (by omega) (fun u hu => (mem_part.mp hu).2)
    obtain ⟨w,hw,hwa,hna⟩ := layer_escape i h a hl ha
    rcases dom w with hm|⟨u,hu,he⟩
    · exact False.elim (hwa (hsub w (mem_part.mpr ⟨hm,hw.1⟩)))
    · by_cases hc : Core i u
      · have e := hsub u (mem_part.mpr ⟨hu,hc⟩)
        exact False.elim (hna (e ▸ he))
      · have e := only_attachment i u w h hc hw he
        exact False.elim (hs (e ▸ hu))

theorem full_part_ge_three (D : List V) (dom : Dominating D) (hs : ∀ h : Hub, hub h ∉ D) :
    3 ≤ (part 0 D).length := by
  by_cases hh : 3 ≤ (part 0 D).length
  · exact hh
  · obtain ⟨a,b,ha,hb,hsub⟩ := pad_two 0 (part 0 D) (by omega) (fun u hu => (mem_part.mp hu).2)
    obtain ⟨w,hw,hwa,hwb,hna,hnb⟩ := core0_pair_escape a b ha hb
    rcases dom w with hm|⟨u,hu,he⟩
    · rcases hsub w (mem_part.mpr ⟨hm,hw⟩) with e|e
      · exact False.elim (hwa e)
      · exact False.elim (hwb e)
    · by_cases hc : Core 0 u
      · rcases hsub u (mem_part.mpr ⟨hu,hc⟩) with e|e
        · exact False.elim (hna (e ▸ he))
        · exact False.elim (hnb (e ▸ he))
      · obtain ⟨h,heq,_⟩ := cross 0 w u hw hc ((graph_sym u w).mp he)
        exact False.elim (hs h (heq ▸ hu))

theorem outer_lower (D : List V) (dom : Dominating D) (conn : ConnectedOutside D) : 5 ≤ D.length := by
  by_cases hh : 5 ≤ D.length
  · exact hh
  · have hd : D.length ≤ 4 := by omega
    obtain ⟨⟨h0,hs0,hl0⟩,⟨h1,hs1,hl1⟩⟩ := two_surviving_layers D hd conn
    have p0 := exposed_part_ge_two D dom 0 h0 hs0 hl0
    have p1 := exposed_part_ge_two D dom 1 h1 hs1 hl1
    have hp := partition_length D
    have hz : (hubPart D).length = 0 := by omega
    have hn : hubPart D = [] := List.eq_nil_of_length_eq_zero hz
    have nohub : ∀ h : Hub, hub h ∉ D := by
      intro h hm
      have hh : ∀ h : Hub, hubB (hub h) = true := by decide
      have mem := mem_hubPart.mpr ⟨hm,hh h⟩
      rw [hn] at mem
      simp at mem
    have p3 := full_part_ge_three D dom nohub
    omega

def closedN (u : V) : List V := u :: (List.finRange 38).filter (adjB u)
theorem closedN_length (u : V) : (closedN u).length = 14 := by simp [closedN, graph_regular]
theorem cover_length (D : List V) : (D.flatMap closedN).length = 14 * D.length := by
  induction D with
  | nil => rfl
  | cons a t ih => simp [closedN_length, ih]; omega

theorem dominating_lower (D : List V) (dom : Dominating D) : 3 ≤ D.length := by
  have sub : (List.finRange 38) ⊆ D.flatMap closedN := by
    intro v _
    rcases dom v with h|⟨u,hu,he⟩
    · exact List.mem_flatMap.mpr ⟨v,h,by simp [closedN]⟩
    · exact List.mem_flatMap.mpr ⟨u,hu,List.mem_cons.mpr (Or.inr (List.mem_filter.mpr ⟨List.mem_finRange v,he⟩))⟩
  have le := (List.nodup_finRange 38).length_le_of_subset sub
  rw [List.length_finRange,cover_length] at le
  omega

theorem total_lower (D : List V) (dom : TotalDom D) : 3 ≤ D.length :=
  dominating_lower D (fun v => Or.inr (dom v))

def T : List V := [x,y,z]
def O : List V := [0,1,8,19,25]

theorem total_witness : TotalDom T := by unfold TotalDom; decide
theorem outer_witness_dom : Dominating O := by unfold Dominating DomAt; decide
theorem outer_witness_conn : ConnectedOutside O := connected_hubs O (by decide) (by decide) (by decide)
theorem graph_conn : ConnectedOutside [] := connected_hubs [] (by decide) (by decide) (by decide)

def MinTotal (k : Nat) : Prop :=
  (∃ D : List V, D.Nodup ∧ D.length = k ∧ TotalDom D) ∧
  (∀ D : List V, TotalDom D → k ≤ D.length)

def MinOuter (k : Nat) : Prop :=
  (∃ D : List V, D.Nodup ∧ D.length = k ∧ Dominating D ∧ ConnectedOutside D ∧ ∃ v : V, v ∉ D) ∧
  (∀ D : List V, Dominating D → ConnectedOutside D → k ≤ D.length)

theorem exact_total : MinTotal 3 := ⟨⟨T,by decide,by decide,total_witness⟩,total_lower⟩
theorem exact_outer : MinOuter 5 :=
  ⟨⟨O,by decide,by decide,outer_witness_dom,outer_witness_conn,⟨y,by decide⟩⟩,outer_lower⟩

theorem touch115_counterexample :
  (List.finRange 38).Nodup ∧ (∀ v : V, v ∈ List.finRange 38) ∧
  (List.finRange 38).length = 38 ∧ 1 < 38 ∧
  (∀ u v : V, Adj u v ↔ Adj v u) ∧ (∀ u : V, ¬ Adj u u) ∧
  (∀ u : V, ((List.finRange 38).filter (adjB u)).length = 13) ∧
  ConnectedOutside [] ∧ MinTotal 3 ∧ MinOuter 5 ∧ 5 > 2 * 3 - 2 :=
  ⟨List.nodup_finRange 38,List.mem_finRange,by decide,by decide,graph_sym,graph_simple,
    graph_regular,graph_conn,exact_total,exact_outer,by decide⟩

#print axioms graph_regular
#print axioms layer_escape
#print axioms core0_pair_escape
#print axioms outer_lower
#print axioms exact_total
#print axioms exact_outer
#print axioms touch115_counterexample
end Outer38
