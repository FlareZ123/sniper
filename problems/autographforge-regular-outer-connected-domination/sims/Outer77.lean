import Std

set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 32768
namespace Outer77

abbrev Label := Fin 24
abbrev Vertex := Fin 77

def offsets : List Label := [6,1,11,2,10,3,9,13,23,17,19]
def addLabel (a b : Label) : Label :=
  ⟨((a.val / 12 + b.val / 12) % 2)*12 + (a.val % 12 + b.val % 12) % 12, by omega⟩
def masks : Array (BitVec 24) := #[9055822,1334429,2664763,5325431,10650862,4528604,9053113,1333106,2666212,5328329,10652563,4527911,15001762,13226309,9679498,2585876,5171752,10339409,3905698,7807301,15614602,14456084,12139048,7500881]
def mask (a : Label) : BitVec 24 := masks[a.val]!
def qAdj (a b : Label) : Bool := (mask a).getLsbD b.val

theorem q_literal : ∀ a b : Label, qAdj a b = offsets.any (fun s => addLabel a s == b) := by decide
theorem q_irreflexive : ∀ a : Label, qAdj a a = false := by decide
theorem q_symmetric : ∀ a b : Label, qAdj a b = qAdj b a := by decide
-- Compact kernel certificate, verified against the literal Cayley graph above.
theorem triple_mask : ∀ a b c : Label, (mask a &&& mask b &&& mask c) ≠ 0 := by decide

theorem triple_escape (a b c : Label) : ∃ d : Label,
    qAdj a d = true ∧ qAdj b d = true ∧ qAdj c d = true := by
  classical
  apply Classical.byContradiction
  intro h
  apply triple_mask a b c
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have hn : (mask a &&& mask b &&& mask c).getLsbD i ≠ true := by
    intro ht
    simp only [BitVec.getLsbD_and, Bool.and_eq_true_iff] at ht
    exact h ⟨⟨i,hi⟩,ht.1.1,ht.1.2,ht.2⟩
  have hz : (0 : BitVec 24).getLsbD i = false := BitVec.getLsbD_zero
  exact (Bool.eq_false_iff.mpr hn).trans hz.symm

theorem list_escape (L : List Label) (h : L.length ≤ 3) :
    ∃ x : Label, ∀ t ∈ L, qAdj t x = true := by
  rcases L with _ | ⟨a,L⟩
  · exact ⟨0, by simp⟩
  rcases L with _ | ⟨b,L⟩
  · obtain ⟨x, ha, _, _⟩ := triple_escape a a a
    exact ⟨x, by simpa using ha⟩
  rcases L with _ | ⟨c,L⟩
  · obtain ⟨x, ha, hb, _⟩ := triple_escape a b b
    refine ⟨x, ?_⟩
    intro t ht
    simp at ht
    rcases ht with rfl | rfl <;> assumption
  rcases L with _ | ⟨d,L⟩
  · obtain ⟨x, ha,hb,hc⟩ := triple_escape a b c
    refine ⟨x, ?_⟩
    intro t ht
    simp at ht
    rcases ht with rfl | rfl | rfl <;> assumption
  · simp at h

def hard (v : Vertex) : Bool := v.val < 48
def clique (v : Vertex) : Bool := 48 ≤ v.val && v.val < 74
def connector (v : Vertex) : Bool := 74 ≤ v.val
def lab (v : Vertex) : Label := ⟨v.val % 24, by omega⟩
def mkHard (l : Bool) (x : Label) : Vertex := ⟨(if l then 24 else 0)+x.val, by cases l <;> simp <;> omega⟩
def layerPort (l : Bool) : Vertex := if l then 76 else 74

def port (v : Vertex) : Vertex :=
  if v.val < 24 then 74 else if v.val < 48 then 76 else
  if v.val = 48 then 74 else if v.val = 49 then 76 else
  if v.val < 74 then 75 else v

def adj (u v : Vertex) : Bool :=
  u != v &&
  (if hard u && hard v then !(qAdj (lab u) (lab v)) else
   if clique u && clique v then true else
   if connector u && connector v then decide (u.val + 1 = v.val ∨ v.val + 1 = u.val) else
   if connector u then port v == u else
   if connector v then port u == v else false)

def allVertices : List Vertex := List.finRange 77
def degree (v : Vertex) : Nat := allVertices.countP (adj v)
def connectors : List Vertex := [74,75,76]

theorem graph_simple : ∀ v : Vertex, adj v v = false := by decide
theorem graph_symmetric : ∀ u v : Vertex, adj u v = adj v u := by decide
theorem graph_regular : ∀ v : Vertex, degree v = 26 := by decide
theorem order : allVertices.length = 77 := by decide
theorem all_nodup : allVertices.Nodup := List.nodup_finRange 77

theorem hard_mk : ∀ (l : Bool) (x : Label), hard (mkHard l x) = true := by decide
theorem label_mk : ∀ (l : Bool) (x : Label), lab (mkHard l x) = x := by decide

theorem hard_adj_out : ∀ (u v : Vertex), hard u = true → hard v = false → adj u v = true → v = 74 ∨ v = 76 := by decide
theorem hard_layer_out : ∀ (l : Bool) (x : Label) (v : Vertex), hard v = false → adj (mkHard l x) v = true → v = layerPort l := by decide
theorem hard_layer_adj : ∀ (l : Bool) (x : Label) (v : Vertex), hard v = true → adj (mkHard l x) v = true → qAdj (lab v) x = false := by decide
theorem no_hard_clique : ∀ v : Vertex, hard v = true → adj 48 v = false := by decide

def labels (D : List Vertex) : List Label := D.filterMap (fun v => if hard v then some (lab v) else none)

theorem label_mem {D : List Vertex} {v : Vertex} (h : v ∈ D) (hh : hard v = true) : lab v ∈ labels D := by
  exact List.mem_filterMap.mpr ⟨v,h,by simp [hh]⟩

theorem labels_length_le (D : List Vertex) : (labels D).length ≤ D.length := List.length_filterMap_le _ _

theorem labels_strict (D : List Vertex) (v : Vertex) (hv : v ∈ D) (hh : hard v = false) : (labels D).length < D.length := by
  induction D with
  | nil => simp at hv
  | cons u D ih =>
    rcases List.mem_cons.mp hv with he | hm
    · subst u
      have hl := labels_length_le D
      have he : labels (v :: D) = labels D := by simp [labels, hh]
      rw [he, List.length_cons]
      omega
    · have hlt := ih hm
      cases h : hard u
      · have he : labels (u :: D) = labels D := by simp [labels, h]
        rw [he, List.length_cons]
        omega
      · have he : labels (u :: D) = lab u :: labels D := by simp [labels, h]
        rw [he, List.length_cons, List.length_cons]
        omega

inductive Reach (D : List Vertex) : Vertex → Vertex → Prop
  | refl {u : Vertex} : u ∉ D → Reach D u u
  | step {u v w : Vertex} : u ∉ D → adj u v = true → Reach D v w → Reach D u w

theorem reach_trans {D : List Vertex} {u v w : Vertex} (p : Reach D u v) (q : Reach D v w) : Reach D u w := by
  induction p with
  | refl => exact q
  | step h e _ ih => exact Reach.step h e (ih q)

def connectedOutside (D : List Vertex) : Prop := ∀ u v, u ∉ D → v ∉ D → Reach D u v
def dominating (D : List Vertex) : Prop := ∀ v, v ∈ D ∨ ∃ u ∈ D, adj v u = true
def totalDom (D : List Vertex) : Prop := ∀ v, ∃ u ∈ D, adj v u = true
def outer (D : List Vertex) : Prop := dominating D ∧ connectedOutside D

theorem port_is_connector : ∀ v : Vertex, port v ∈ connectors := by decide
theorem port_edge : ∀ v : Vertex, connector v = false → adj v (port v) = true := by decide
theorem port_eq : ∀ v : Vertex, connector v = true → port v = v := by decide
theorem connector_edge_center : ∀ v : Vertex, v ∈ connectors → v ≠ 75 → adj v 75 = true := by decide

theorem reach_to_center (D : List Vertex) (hkeep : ∀ v ∈ connectors, v ∉ D) (u : Vertex) (hu : u ∉ D) : Reach D u 75 := by
  have hmid : (75 : Vertex) ∉ D := hkeep 75 (by decide)
  have hp := port_is_connector u
  have hreach : Reach D (port u) 75 := by
    by_cases h : port u = 75
    · rw [h]; exact Reach.refl hmid
    · exact Reach.step (hkeep _ hp) (connector_edge_center _ hp h) (Reach.refl hmid)
  cases hc : connector u
  · exact Reach.step hu (port_edge _ hc) hreach
  · rw [port_eq _ hc] at hreach
    exact hreach

theorem reach_from_center (D : List Vertex) (hkeep : ∀ v ∈ connectors, v ∉ D) (u : Vertex) (hu : u ∉ D) : Reach D 75 u := by
  have hmid : (75 : Vertex) ∉ D := hkeep 75 (by decide)
  have hp := port_is_connector u
  have hreach : Reach D (port u) u := by
    cases hc : connector u
    · exact Reach.step (hkeep _ hp) (by rw [graph_symmetric]; exact port_edge _ hc) (Reach.refl hu)
    · rw [port_eq _ hc]
      exact Reach.refl hu
  by_cases h : port u = 75
  · rwa [h] at hreach
  · exact Reach.step hmid (by rw [graph_symmetric]; exact connector_edge_center _ hp h) hreach

theorem kept_connected (D : List Vertex) (hkeep : ∀ v ∈ connectors, v ∉ D) : connectedOutside D := by
  intro u v hu hv
  exact reach_trans (reach_to_center D hkeep u hu) (reach_from_center D hkeep v hv)

theorem graph_connected : connectedOutside [] := kept_connected [] (by simp)

theorem total_witness : totalDom connectors := by
  have h : ∀ v : Vertex, ∃ u : Vertex, u ∈ connectors ∧ adj v u = true := by decide
  exact h

theorem connector_count : connectors.length = 3 := rfl

theorem reach_source {D : List Vertex} {u v : Vertex} (p : Reach D u v) : u ∉ D := by
  cases p with
  | refl h => exact h
  | step h _ _ => exact h

theorem hard_stays {D : List Vertex} {u v : Vertex} (p : Reach D u v)
    (hx : (74 : Vertex) ∈ D) (hz : (76 : Vertex) ∈ D) (hu : hard u = true) : hard v = true := by
  induction p with
  | refl => exact hu
  | @step u v w hD e suffix ih =>
    apply ih
    cases hh : hard v
    · rcases hard_adj_out u v hu hh e with h | h
      · exact False.elim (reach_source suffix (h ▸ hx))
      · exact False.elim (reach_source suffix (h ▸ hz))
    · rfl

def fiveHard : List Vertex := [0,1,2,3,4]
def fiveClique : List Vertex := [48,49,50,51,52]
theorem hard_survivor (D : List Vertex) (hD : D.length ≤ 4) : ∃ v : Vertex, hard v = true ∧ v ∉ D := by
  classical
  apply Classical.byContradiction
  intro h
  have hs : fiveHard ⊆ D := by
    intro v hv
    have hh : hard v = true := (by decide : ∀ w : Vertex, w ∈ fiveHard → hard w = true) v hv
    apply Classical.byContradiction
    intro hn
    exact h ⟨v,hh,hn⟩
  have hn : fiveHard.Nodup := by decide
  have hh := hn.length_le_of_subset hs
  have hl : fiveHard.length = 5 := rfl
  omega

theorem clique_survivor (D : List Vertex) (hD : D.length ≤ 4) : ∃ v : Vertex, hard v = false ∧ v ∉ D := by
  classical
  apply Classical.byContradiction
  intro h
  have hs : fiveClique ⊆ D := by
    intro v hv
    have hh : hard v = false := (by decide : ∀ w : Vertex, w ∈ fiveClique → hard w = false) v hv
    apply Classical.byContradiction
    intro hn
    exact h ⟨v,hh,hn⟩
  have hn : fiveClique.Nodup := by decide
  have hh := hn.length_le_of_subset hs
  have hl : fiveClique.length = 5 := rfl
  omega

theorem retained_layer (D : List Vertex) (hD : D.length ≤ 4) (hC : connectedOutside D) : ∃ l : Bool, layerPort l ∉ D := by
  classical
  by_cases hx : (74 : Vertex) ∈ D
  · by_cases hz : (76 : Vertex) ∈ D
    · obtain ⟨u,hu,hun⟩ := hard_survivor D hD
      obtain ⟨v,hv,hvn⟩ := clique_survivor D hD
      have hh := hard_stays (hC u v hun hvn) hx hz hu
      rw [hv] at hh
      contradiction
    · exact ⟨true,hz⟩
  · exact ⟨false,hx⟩

theorem nonhard_selected (D : List Vertex) (h : dominating D) : ∃ v ∈ D, hard v = false := by
  rcases h 48 with hm | ⟨u,hu,ha⟩
  · exact ⟨48,hm,rfl⟩
  · refine ⟨u,hu,?_⟩
    cases hh : hard u
    · rfl
    · rw [no_hard_clique u hh] at ha
      contradiction

theorem outer_lower (D : List Vertex) (hO : outer D) : 5 ≤ D.length := by
  classical
  apply Classical.byContradiction
  intro hn
  have hD : D.length ≤ 4 := by omega
  obtain ⟨l,hl⟩ := retained_layer D hD hO.2
  obtain ⟨u,hu,hh⟩ := nonhard_selected D hO.1
  have hL : (labels D).length ≤ 3 := by
    have ht := labels_strict D u hu hh
    omega
  obtain ⟨x,hx⟩ := list_escape (labels D) hL
  let v := mkHard l x
  have hv : v ∉ D := by
    intro hm
    have hm' := label_mem hm (hard_mk l x)
    have he := hx (lab v) hm'
    rw [show lab v = x from label_mk l x, q_irreflexive x] at he
    contradiction
  rcases hO.1 v with hm | ⟨w,hw,ha⟩
  · exact hv hm
  · cases hh' : hard w
    · exact hl (hard_layer_out l x w hh' ha ▸ hw)
    · have hq := hx (lab w) (label_mem hw hh')
      rw [hard_layer_adj l x w hh' ha] at hq
      contradiction

def outerWitness : List Vertex := [0,25,26,27,50]
theorem outer_witness_length : outerWitness.length = 5 := rfl
theorem outer_witness_nodup : outerWitness.Nodup := by decide
theorem outer_witness_dom : dominating outerWitness := by
  have h : ∀ v : Vertex, v ∈ outerWitness ∨ ∃ u : Vertex, u ∈ outerWitness ∧ adj v u = true := by decide
  exact h
theorem outer_witness : outer outerWitness := ⟨outer_witness_dom, kept_connected _ (by decide)⟩

theorem count_or_le {α : Type} (L : List α) (p q : α → Bool) :
    L.countP (fun a => p a || q a) ≤ L.countP p + L.countP q := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

def covered (D : List Vertex) (v : Vertex) : Bool :=
  D.any (fun u => v == u || adj v u)

theorem closed_degree : ∀ u : Vertex, allVertices.countP (fun v => v == u || adj v u) = 27 := by decide

theorem covered_count (D : List Vertex) : allVertices.countP (covered D) ≤ 27 * D.length := by
  induction D with
  | nil => decide
  | cons u D ih =>
    have h := count_or_le allVertices (fun v => v == u || adj v u) (covered D)
    rw [closed_degree] at h
    change allVertices.countP (fun v => (v == u || adj v u) || covered D v) ≤ 27 * (u :: D).length
    simp only [List.length_cons]
    omega

theorem dominating_lower (D : List Vertex) (hd : dominating D) : 3 ≤ D.length := by
  have hfull : allVertices.countP (covered D) = allVertices.length := by
    apply List.countP_eq_length.mpr
    intro v _
    apply List.any_eq_true.mpr
    rcases hd v with hm | ⟨u,hu,ha⟩
    · exact ⟨v,hm,by simp⟩
    · exact ⟨u,hu,by simp [ha]⟩
  rw [order] at hfull
  have h := covered_count D
  omega

theorem total_lower (D : List Vertex) (h : totalDom D) : 3 ≤ D.length :=
  dominating_lower D (fun v => Or.inr (h v))

theorem connector_nodup : connectors.Nodup := by decide

theorem counterexample : connectedOutside [] ∧ (∀ v : Vertex, adj v v = false) ∧
    (∀ u v : Vertex, adj u v = adj v u) ∧ (∀ v : Vertex, degree v = 26) ∧
    allVertices.length = 77 ∧ allVertices.Nodup ∧
    (∀ D : List Vertex, totalDom D → 3 ≤ D.length) ∧
    (∃ D : List Vertex, totalDom D ∧ D.Nodup ∧ D.length = 3) ∧
    (∀ D : List Vertex, outer D → 5 ≤ D.length) ∧
    (∃ D : List Vertex, outer D ∧ D.Nodup ∧ D.length = 5) :=
  ⟨graph_connected,graph_simple,graph_symmetric,graph_regular,order,all_nodup,
   total_lower,⟨connectors,total_witness,connector_nodup,connector_count⟩,outer_lower,⟨outerWitness,outer_witness,outer_witness_nodup,outer_witness_length⟩⟩
#print axioms q_literal
#print axioms triple_mask
#print axioms triple_escape
#print axioms graph_regular
#print axioms graph_connected
#print axioms total_lower
#print axioms outer_lower
#print axioms counterexample
end Outer77
