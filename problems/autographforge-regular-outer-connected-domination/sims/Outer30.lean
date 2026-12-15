import Std

set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Outer30
abbrev V := Fin 50
abbrev H := Fin 30
abbrev L := Fin 15

def x : V := 47
def y : V := 48
def z : V := 49

def hardB (u : V) : Bool := decide (u.val < 30)
def Hard (u : V) : Prop := u.val < 30
def Clique (u : V) : Prop := 30 ≤ u.val ∧ u.val < 47
instance (u : V) : Decidable (Hard u) := inferInstanceAs (Decidable (u.val < 30))
instance (u : V) : Decidable (Clique u) := inferInstanceAs (Decidable (30 ≤ u.val ∧ u.val < 47))

def embed (u : H) : V := ⟨u.val, by omega⟩
def atLayer (i : Fin 2) (j : L) : V := ⟨15*i.val+j.val, by have := i.isLt; have := j.isLt; omega⟩
def label (u : V) : Nat := u.val % 15 + 1

def bform (a b : Nat) : Bool :=
  Bool.xor (Bool.xor (a.testBit 0 && b.testBit 1) (a.testBit 1 && b.testBit 0))
           (Bool.xor (a.testBit 2 && b.testBit 3) (a.testBit 3 && b.testBit 2))

def attach (u : V) : V :=
  if u.val < 15 ∨ u = 30 then x
  else if u.val < 30 ∨ u = 31 then z
  else y

def connector (u : V) : Bool := decide (47 ≤ u.val)

def adjB (u v : V) : Bool :=
  if Hard u ∧ Hard v then bform (label u) (label v)
  else if Clique u ∧ Clique v then decide (u ≠ v)
  else if connector u && connector v then
    decide ((u = y ∧ v ≠ y) ∨ (v = y ∧ u ≠ y))
  else if connector u then decide (u = attach v)
  else if connector v then decide (v = attach u)
  else false

def Adj (u v : V) : Prop := adjB u v = true
instance (u v : V) : Decidable (Adj u v) := inferInstanceAs (Decidable (adjB u v = true))

theorem graph_sym : ∀ u v : V, Adj u v ↔ Adj v u := by decide
theorem graph_simple : ∀ u : V, ¬ Adj u u := by decide
theorem graph_regular : ∀ u : V, ((List.finRange 50).filter (adjB u)).length = 17 := by decide

def lab (u : H) : L := ⟨u.val % 15, Nat.mod_lt _ (by decide)⟩
def orth (a b : L) : Bool := !bform (a.val+1) (b.val+1)

theorem labelEscapeTwo : ∀ a b : L, ∃ w : L,
  w ≠ a ∧ w ≠ b ∧ orth a w = true ∧ orth b w = true := by decide

theorem labelEscapeThree : ∀ a b c : L, ∃ w : L,
  orth a w = true ∧ orth b w = true ∧ orth c w = true ∧
  (w ≠ a ∨ w ≠ b) ∧ (w ≠ a ∨ w ≠ c) ∧ (w ≠ b ∨ w ≠ c) := by decide

def labelIdx (u : V) : L := ⟨u.val % 15, Nat.mod_lt _ (by decide)⟩

theorem layer_hard (i : Fin 2) (j : L) : Hard (atLayer i j) := by
  have := i.isLt
  have := j.isLt
  change 15*i.val+j.val < 30
  omega

theorem layer_label (i : Fin 2) (j : L) : labelIdx (atLayer i j) = j := by
  apply Fin.ext
  have hi := i.isLt
  have hj := j.isLt
  change (15*i.val+j.val)%15 = j.val
  omega

theorem layer_distinct (j : L) : atLayer 0 j ≠ atLayer 1 j := by
  intro h
  have e := congrArg Fin.val h
  change 15*0+j.val = 15*1+j.val at e
  omega

theorem nonadj_of_orth (a w : V) (ha : Hard a) (hw : Hard w)
    (h : orth (labelIdx a) (labelIdx w) = true) : ¬ Adj a w := by
  simp [orth, labelIdx] at h
  simp [Adj, adjB, ha, hw, label, h]

def layerConnector (i : Fin 2) : V := if i.val = 0 then x else z

theorem layer_attach : ∀ (i : Fin 2) (j : L), attach (atLayer i j) = layerConnector i := by decide

theorem hard_escape_two (a b : V) (ha : Hard a) (hb : Hard b) (i : Fin 2) :
  ∃ w : V, Hard w ∧ attach w = layerConnector i ∧ w ≠ a ∧ w ≠ b ∧ ¬ Adj a w ∧ ¬ Adj b w := by
  obtain ⟨j,hja,hjb,hoa,hob⟩ := labelEscapeTwo (labelIdx a) (labelIdx b)
  let w := atLayer i j
  have hw : Hard w := layer_hard i j
  have hl : labelIdx w = j := layer_label i j
  refine ⟨w, hw, layer_attach i j, ?_, ?_, ?_, ?_⟩
  · intro h; exact hja (hl.symm.trans (congrArg labelIdx h))
  · intro h; exact hjb (hl.symm.trans (congrArg labelIdx h))
  · exact nonadj_of_orth a w ha hw (by simpa only [hl] using hoa)
  · exact nonadj_of_orth b w hb hw (by simpa only [hl] using hob)

theorem hard_escape_three (a b c : V) (ha : Hard a) (hb : Hard b) (hc : Hard c) :
  ∃ w : V, Hard w ∧ w ≠ a ∧ w ≠ b ∧ w ≠ c ∧ ¬ Adj a w ∧ ¬ Adj b w ∧ ¬ Adj c w := by
  obtain ⟨j,hoa,hob,hoc,hab,hac,hbc⟩ := labelEscapeThree (labelIdx a) (labelIdx b) (labelIdx c)
  have distinct := layer_distinct j
  have h0 := layer_label 0 j
  have h1 := layer_label 1 j
  have chosen : ∃ i : Fin 2, atLayer i j ≠ a ∧ atLayer i j ≠ b ∧ atLayer i j ≠ c := by
    by_cases h : atLayer 0 j ≠ a ∧ atLayer 0 j ≠ b ∧ atLayer 0 j ≠ c
    · exact ⟨0,h⟩
    · refine ⟨1, ?_⟩
      apply Classical.byContradiction
      intro hn
      simp only [Classical.not_and_iff_not_or_not, Classical.not_not] at h hn
      rcases h with e|e|e <;> rcases hn with f|f|f
      all_goals
        first
        | exact distinct (e.trans f.symm)
        | exact (hab.elim (fun h => h (h0.symm.trans (congrArg labelIdx e))) (fun h => h (h1.symm.trans (congrArg labelIdx f))))
        | exact (hac.elim (fun h => h (h0.symm.trans (congrArg labelIdx e))) (fun h => h (h1.symm.trans (congrArg labelIdx f))))
        | exact (hbc.elim (fun h => h (h0.symm.trans (congrArg labelIdx e))) (fun h => h (h1.symm.trans (congrArg labelIdx f))))
        | exact (hab.elim (fun h => h (h1.symm.trans (congrArg labelIdx f))) (fun h => h (h0.symm.trans (congrArg labelIdx e))))
        | exact (hac.elim (fun h => h (h1.symm.trans (congrArg labelIdx f))) (fun h => h (h0.symm.trans (congrArg labelIdx e))))
        | exact (hbc.elim (fun h => h (h1.symm.trans (congrArg labelIdx f))) (fun h => h (h0.symm.trans (congrArg labelIdx e))))
  obtain ⟨i,hwa,hwb,hwc⟩ := chosen
  let w := atLayer i j
  have hw : Hard w := layer_hard i j
  have hl : labelIdx w = j := layer_label i j
  exact ⟨w,hw,hwa,hwb,hwc,
    nonadj_of_orth a w ha hw (by simpa only [hl] using hoa),
    nonadj_of_orth b w hb hw (by simpa only [hl] using hob),
    nonadj_of_orth c w hc hw (by simpa only [hl] using hoc)⟩

theorem hard_cross : ∀ a b : V, Hard a → ¬ Hard b → Adj a b → b = x ∨ b = z := by decide
theorem only_attachment : ∀ a w : V, ¬ Hard a → Hard w → Adj a w → a = attach w := by decide
theorem no_hard_clique : ∀ a w : V, Hard a → Clique w → ¬ Adj a w := by decide
theorem clique_not_hard : ∀ v : V, Clique v → ¬ Hard v := by decide
theorem connector_misses_clique : ∀ u : V, ¬ Hard u → ¬ Clique u →
  ∃ v : V, Clique v ∧ v ≠ u ∧ ¬ Adj u v := by decide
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

theorem hard_reach_of_cut {D : List V} (hx : x ∈ D) (hz : z ∈ D)
    {u v : V} (r : Reach D u v) (hu : Hard u) : Hard v := by
  induction r with
  | refl _ => exact hu
  | @cons a b c _ e t ih =>
    apply ih
    by_cases hb : Hard b
    · exact hb
    · rcases hard_cross a b hu hb e with h|h
      · exact False.elim (reach_start t (h.symm ▸ hx))
      · exact False.elim (reach_start t (h.symm ▸ hz))

def hardPart (D : List V) : List V := D.filter hardB
def outPart (D : List V) : List V := D.filter (fun u => !hardB u)

theorem mem_hardPart {D : List V} {u : V} : u ∈ hardPart D ↔ u ∈ D ∧ Hard u := by
  simp [hardPart, hardB, Hard]
theorem mem_outPart {D : List V} {u : V} : u ∈ outPart D ↔ u ∈ D ∧ ¬ Hard u := by
  simp [outPart, hardB, Hard]

theorem partition_length (D : List V) : (hardPart D).length + (outPart D).length = D.length := by
  induction D with
  | nil => rfl
  | cons a t ih =>
    unfold hardPart outPart at *
    cases h : hardB a <;> simp [h] <;> omega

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

def hsamp : List V := [0,1,2,3,4]
def csamp : List V := [30,31,32,33,34]
theorem hsamp_hard : ∀ v : V, v ∈ hsamp → Hard v := by decide
theorem csamp_clique : ∀ v : V, v ∈ csamp → Clique v := by decide

theorem some_layer_survives (D : List V) (hd : D.length ≤ 4) (conn : ConnectedOutside D) :
  ∃ i : Fin 2, layerConnector i ∉ D := by
  by_cases hx : x ∈ D
  · by_cases hz : z ∈ D
    · obtain ⟨a,ha,han⟩ := small_survivor D hsamp hd (by decide) (by decide)
      obtain ⟨b,hb,hbn⟩ := small_survivor D csamp hd (by decide) (by decide)
      have hc := hard_reach_of_cut hx hz (conn a b han hbn) (hsamp_hard a ha)
      exact False.elim (clique_not_hard b (csamp_clique b hb) hc)
    · exact ⟨1,by simpa [layerConnector] using hz⟩
  · exact ⟨0,by simpa [layerConnector] using hx⟩

theorem pad_two (A : List V) (hlen : A.length ≤ 2) (hh : ∀ u ∈ A, Hard u) :
  ∃ a b : V, Hard a ∧ Hard b ∧ ∀ u ∈ A, u = a ∨ u = b := by
  cases A with
  | nil => exact ⟨0,0,by decide,by decide,by simp⟩
  | cons a t =>
    have ha := hh a (by simp)
    cases t with
    | nil => exact ⟨a,a,ha,ha,by simp⟩
    | cons b r =>
      have hb := hh b (by simp)
      cases r with
      | nil => exact ⟨a,b,ha,hb,by simp⟩
      | cons c s => simp at hlen

theorem exactly_three (A : List V) (h : A.length = 3) : ∃ a b c : V, A = [a,b,c] := by
  cases A with
  | nil => simp at h
  | cons a t =>
    cases t with
    | nil => simp at h
    | cons b t =>
      cases t with
      | nil => simp at h
      | cons c t =>
        have e : t.length = 0 := by
          change t.length + 1 + 1 + 1 = 3 at h
          omega
        rw [List.eq_nil_of_length_eq_zero e]
        exact ⟨a,b,c,rfl⟩

theorem hard_part_ge_three (D : List V) (dom : Dominating D) (i : Fin 2)
    (hi : layerConnector i ∉ D) : 3 ≤ (hardPart D).length := by
  by_cases h : 3 ≤ (hardPart D).length
  · exact h
  · have hlen : (hardPart D).length ≤ 2 := by omega
    obtain ⟨a,b,ha,hb,hsub⟩ := pad_two (hardPart D) hlen (fun u hu => (mem_hardPart.mp hu).2)
    obtain ⟨w,hw,hatt,hwa,hwb,hna,hnb⟩ := hard_escape_two a b ha hb i
    rcases dom w with hm|⟨u,hu,he⟩
    · rcases hsub w (mem_hardPart.mpr ⟨hm,hw⟩) with e|e
      · exact False.elim (hwa e)
      · exact False.elim (hwb e)
    · by_cases hhard : Hard u
      · rcases hsub u (mem_hardPart.mpr ⟨hu,hhard⟩) with e|e
        · exact False.elim (hna (e ▸ he))
        · exact False.elim (hnb (e ▸ he))
      · have e := (only_attachment u w hhard hw he).trans hatt
        exact False.elim (hi (e ▸ hu))

theorem out_part_pos (D : List V) (dom : Dominating D) : 1 ≤ (outPart D).length := by
  by_cases h : 1 ≤ (outPart D).length
  · exact h
  · have hn : outPart D = [] := List.eq_nil_of_length_eq_zero (by omega)
    have ha : ∀ u ∈ D, Hard u := by
      intro u hu
      by_cases hh : Hard u
      · exact hh
      · have hm := mem_outPart.mpr ⟨hu,hh⟩
        rw [hn] at hm
        simp at hm
    have hc : Clique (30 : V) := by decide
    rcases dom 30 with hm|⟨u,hu,he⟩
    · exact False.elim (clique_not_hard 30 hc (ha 30 hm))
    · exact False.elim (no_hard_clique u 30 (ha u hu) hc he)

theorem singleton_out_is_clique (D : List V) (dom : Dominating D) (o : V) (ho : outPart D = [o]) : Clique o := by
  have hn : ¬ Hard o := (mem_outPart.mp (by rw [ho]; simp)).2
  by_cases hc : Clique o
  · exact hc
  · obtain ⟨v,hv,hvo,hno⟩ := connector_misses_clique o hn hc
    rcases dom v with hm|⟨u,hu,he⟩
    · have hmem := mem_outPart.mpr ⟨hm,clique_not_hard v hv⟩
      rw [ho] at hmem
      exact False.elim (hvo (by simpa using hmem))
    · by_cases hh : Hard u
      · exact False.elim (no_hard_clique u v hh hv he)
      · have hmem := mem_outPart.mpr ⟨hu,hh⟩
        rw [ho] at hmem
        have e : u = o := by simpa using hmem
        exact False.elim (hno (e ▸ he))

theorem outer_lower (D : List V) (dom : Dominating D) (conn : ConnectedOutside D) : 5 ≤ D.length := by
  by_cases h : 5 ≤ D.length
  · exact h
  · have hd : D.length ≤ 4 := by omega
    obtain ⟨i,hi⟩ := some_layer_survives D hd conn
    have hA := hard_part_ge_three D dom i hi
    have hO := out_part_pos D dom
    have hp := partition_length D
    have h3 : (hardPart D).length = 3 := by omega
    have h1 : (outPart D).length = 1 := by omega
    obtain ⟨o,ho⟩ := List.length_eq_one_iff.mp h1
    have hco := singleton_out_is_clique D dom o ho
    obtain ⟨a,b,c,habc⟩ := exactly_three (hardPart D) h3
    have ha : Hard a := (mem_hardPart.mp (by rw [habc]; simp)).2
    have hb : Hard b := (mem_hardPart.mp (by rw [habc]; simp)).2
    have hc : Hard c := (mem_hardPart.mp (by rw [habc]; simp)).2
    obtain ⟨w,hw,hwa,hwb,hwc,hna,hnb,hnc⟩ := hard_escape_three a b c ha hb hc
    rcases dom w with hm|⟨u,hu,he⟩
    · have hmem := mem_hardPart.mpr ⟨hm,hw⟩
      rw [habc] at hmem
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hmem
      rcases hmem with e|e|e
      · exact False.elim (hwa e)
      · exact False.elim (hwb e)
      · exact False.elim (hwc e)
    · by_cases hh : Hard u
      · have hmem := mem_hardPart.mpr ⟨hu,hh⟩
        rw [habc] at hmem
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hmem
        rcases hmem with e|e|e
        · exact False.elim (hna (e ▸ he))
        · exact False.elim (hnb (e ▸ he))
        · exact False.elim (hnc (e ▸ he))
      · have hmem := mem_outPart.mpr ⟨hu,hh⟩
        rw [ho] at hmem
        have e : u = o := by simpa using hmem
        exact False.elim (no_hard_clique w o hw hco ((graph_sym o w).mp (e ▸ he)))

def closedN (u : V) : List V := u :: (List.finRange 50).filter (adjB u)

theorem closedN_length (u : V) : (closedN u).length = 18 := by
  simp [closedN, graph_regular]

theorem cover_length (D : List V) : (D.flatMap closedN).length = 18 * D.length := by
  induction D with
  | nil => rfl
  | cons a t ih =>
    simp [closedN_length, ih]
    omega

theorem dominating_lower (D : List V) (dom : Dominating D) : 3 ≤ D.length := by
  have sub : (List.finRange 50) ⊆ D.flatMap closedN := by
    intro v _
    rcases dom v with h|⟨u,hu,he⟩
    · exact List.mem_flatMap.mpr ⟨v,h,by simp [closedN]⟩
    · exact List.mem_flatMap.mpr ⟨u,hu,List.mem_cons.mpr (Or.inr (List.mem_filter.mpr ⟨List.mem_finRange v,he⟩))⟩
  have le := (List.nodup_finRange 50).length_le_of_subset sub
  rw [List.length_finRange,cover_length] at le
  omega

theorem total_lower (D : List V) (dom : TotalDom D) : 3 ≤ D.length :=
  dominating_lower D (fun v => Or.inr (dom v))

def T : List V := [x,y,z]
def O : List V := [0,1,18,22,32]

theorem total_witness : TotalDom T := by
  unfold TotalDom
  decide

theorem outer_witness_dom : Dominating O := by
  unfold Dominating DomAt
  decide

theorem outer_witness_conn : ConnectedOutside O := connected_hubs O (by decide) (by decide) (by decide)
theorem graph_conn : ConnectedOutside [] := connected_hubs [] (by decide) (by decide) (by decide)

def MinTotal (k : Nat) : Prop :=
  (∃ D : List V, D.Nodup ∧ D.length = k ∧ TotalDom D) ∧
  (∀ D : List V, TotalDom D → k ≤ D.length)

def MinOuter (k : Nat) : Prop :=
  (∃ D : List V, D.Nodup ∧ D.length = k ∧ Dominating D ∧ ConnectedOutside D ∧ ∃ v : V, v ∉ D) ∧
  (∀ D : List V, Dominating D → ConnectedOutside D → k ≤ D.length)

theorem exact_total : MinTotal 3 :=
  ⟨⟨T,by decide,by decide,total_witness⟩,total_lower⟩

theorem exact_outer : MinOuter 5 :=
  ⟨⟨O,by decide,by decide,outer_witness_dom,outer_witness_conn,⟨y,by decide⟩⟩,outer_lower⟩

-- The literal original inequality is false: the minima are attained and the
-- universal lower bounds concern arbitrary lists, including duplicate-free sets.
theorem touch115_counterexample :
  (List.finRange 50).Nodup ∧ (∀ v : V, v ∈ List.finRange 50) ∧
  (List.finRange 50).length = 50 ∧ 1 < 50 ∧
  (∀ u v : V, Adj u v ↔ Adj v u) ∧ (∀ u : V, ¬ Adj u u) ∧
  (∀ u : V, ((List.finRange 50).filter (adjB u)).length = 17) ∧
  ConnectedOutside [] ∧ MinTotal 3 ∧ MinOuter 5 ∧ 5 > 2 * 3 - 2 :=
  ⟨List.nodup_finRange 50,List.mem_finRange,by decide,by decide,graph_sym,graph_simple,
    graph_regular,graph_conn,exact_total,exact_outer,by decide⟩

#print axioms graph_regular
#print axioms hard_escape_two
#print axioms hard_escape_three
#print axioms outer_lower
#print axioms exact_total
#print axioms exact_outer
#print axioms touch115_counterexample
end Outer30
