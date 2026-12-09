import CactusOrdinaryConcrete64

namespace CactusComponents64
open CactusClosure2 CactusGraph64 OrdinaryCactus106 CactusOrdinaryConcrete64
set_option maxHeartbeats 0
set_option maxRecDepth 10000

noncomputable def component (G : List CactusGraph64.Edge) (r : Nat) : List CactusGraph64.Edge := by
  classical
  exact G.filter (fun e => decide (OReach G r e.1))

theorem component_mem {G : List CactusGraph64.Edge} {r : Nat} {e : CactusGraph64.Edge} :
    e∈component G r ↔ e∈G ∧ OReach G r e.1 := by
  classical
  simp [component]

theorem oreach_refl (G : List CactusGraph64.Edge) (r : Nat) : OReach G r r := ⟨[],route_nil.mpr rfl⟩
theorem oreach_symm {G : List CactusGraph64.Edge} {u v : Nat} (h : OReach G u v) : OReach G v u := by
  obtain ⟨xs,hx⟩ := h; exact route_symm hx

theorem endpoint_edge_reach {G : List CactusGraph64.Edge} (hs : Simple G) {e : CactusGraph64.Edge} (he : e∈G) : OReach G e.1 e.2 := by
  have h : Adj G e.1 e.2 := by unfold Adj; rwa [canonical e (Nat.le_of_lt (hs.2 e he))]
  exact ⟨[e.2],adj_route h⟩

theorem component_eq {G : List CactusGraph64.Edge} {r v : Nat} (h : OReach G r v) : component G r=component G v := by
  classical
  unfold component
  apply List.filter_congr
  intro e he
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  exact ⟨oreach_trans (oreach_symm h),oreach_trans h⟩

theorem component_simple {G : List CactusGraph64.Edge} {r : Nat} (hs : Simple G) : Simple (component G r) := by
  classical
  refine ⟨?_,fun e he => hs.2 e (component_mem.mp he).1⟩
  unfold component
  exact hs.1.filter _

theorem component_cactus {G : List CactusGraph64.Edge} {r : Nat} (hc : Cactus G) : Cactus (component G r) := by
  intro b c hb hc' he
  exact hc b c ⟨hb.1,fun e hm => (component_mem.mp (hb.2 e hm)).1⟩ ⟨hc'.1,fun e hm => (component_mem.mp (hc'.2 e hm)).1⟩ he

theorem route_component {G : List CactusGraph64.Edge} {r u v : Nat} {xs : List Nat}
    (hr : OReach G r u) (h : Route G u xs v) : Route (component G r) u xs v := by
  induction xs generalizing u with
  | nil => exact route_nil.mpr (route_nil.mp h)
  | cons a xs ih =>
    obtain ⟨ha,hx⟩ := route_cons.mp h
    have hra : OReach G r a := oreach_trans hr ⟨[a],adj_route ha⟩
    apply route_cons.mpr
    refine ⟨component_mem.mpr ⟨ha,?_⟩,ih hra hx⟩
    rcases (edge_ends u a (OrdinaryCactus106.edge u a).1).mp (Or.inl rfl) with he|he
    · rwa [he]
    · rwa [he]

theorem reach_component {G : List CactusGraph64.Edge} {r v : Nat} (h : OReach G r v) : OReach (component G r) r v := by
  obtain ⟨xs,hx⟩ := h; exact ⟨xs,route_component (oreach_refl G r) hx⟩

theorem component_connected {G : List CactusGraph64.Edge} {r : Nat} (hs : Simple G) : OConnected r (component G r) := by
  rintro v ⟨e,he,hv⟩
  obtain ⟨he,hreach⟩ := component_mem.mp he
  apply reach_component
  rcases hv with rfl|rfl
  · exact hreach
  · exact oreach_trans hreach (endpoint_edge_reach hs he)

theorem incident_in_component {G : List CactusGraph64.Edge} {r v : Nat} {e : CactusGraph64.Edge}
    (hs : Simple G) (hr : OReach G r v) (he : e∈G) (hi : Incident e v) : e∈component G r := by
  apply component_mem.mpr
  refine ⟨he,?_⟩
  rcases hi with h|h
  · rwa [←h]
  · rw [h] at hr; exact oreach_trans hr (oreach_symm (endpoint_edge_reach hs he))

theorem endpoint_component {G : List CactusGraph64.Edge} {r v : Nat} (hs : Simple G)
    (hr : OReach G r v) (hv : Endpoint G v) : Endpoint (component G r) v := by
  obtain ⟨e,he,hi⟩ := hv
  exact ⟨e,incident_in_component hs hr he hi,hi⟩

-- A finite edge-list has no isolated vertices in its endpoint set. The
-- admissibility assumption excludes exactly the two-vertex components.
def Admissible (G : List CactusGraph64.Edge) : Prop := ∀ r, Endpoint G r →
  ∃ a b c : Nat, a≠b ∧ b≠c ∧ a≠c ∧
    OReach G r a ∧ OReach G r b ∧ OReach G r c ∧
    Endpoint G a ∧ Endpoint G b ∧ Endpoint G c

def GoodLabel (G : List CactusGraph64.Edge) (f : CactusGraph64.Edge → Color) : Prop :=
  ∀ e∈G, robust (labelCount G f e.1) (labelCount G f e.2)

noncomputable def selected (G : List CactusGraph64.Edge) : CactusGraph64.Edge → Color := by
  classical
  exact if h : ∃ f, GoodLabel G f then Classical.choose h else fun _ => .red

theorem selected_good {G : List CactusGraph64.Edge} (h : ∃ f, GoodLabel G f) : GoodLabel G (selected G) := by
  classical
  simpa only [selected,dif_pos h] using Classical.choose_spec h

theorem component_good {G : List CactusGraph64.Edge} {r : Nat} (hs : Simple G) (hc : Cactus G)
    (ha : Admissible G) (hr : Endpoint G r) : GoodLabel (component G r) (selected (component G r)) := by
  apply selected_good
  obtain ⟨a,b,c,hab,hbc,hac,hra,hrb,hrc,hea,heb,hec⟩ := ha r hr
  exact ordinary_cactus_robust _ r (component_simple hs) (component_cactus hc) (component_connected hs)
    ⟨a,b,c,hab,hbc,hac,Or.inr (endpoint_component hs hra hea),Or.inr (endpoint_component hs hrb heb),Or.inr (endpoint_component hs hrc hec)⟩

noncomputable def allLabel (G : List CactusGraph64.Edge) (e : CactusGraph64.Edge) : Color := selected (component G e.1) e

-- All incident edges at a vertex belong to the same component, and their
-- selected labels agree literally, since equal component edge lists are used.
theorem incident_count_component {G : List CactusGraph64.Edge} {r v : Nat} (hs : Simple G) (hr : OReach G r v)
    (c : Color) : incidentCount G (allLabel G) v c=incidentCount (component G r) (selected (component G r)) v c := by
  classical
  unfold incidentCount component
  rw [List.filter_filter]
  congr 1
  apply List.filter_congr
  intro e he
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true,decide_eq_true_eq]
  constructor
  · rintro ⟨hi,hcol⟩
    have hreach := (component_mem.mp (incident_in_component hs hr he hi)).2
    refine ⟨⟨hi,?_⟩,hreach⟩
    change selected (component G r) e=c
    rw [allLabel,← component_eq hreach] at hcol
    exact hcol
  · rintro ⟨⟨hi,hcol⟩,hreach⟩
    refine ⟨hi,?_⟩
    change selected (component G r) e=c at hcol
    rw [allLabel,← component_eq hreach]
    exact hcol

theorem label_count_component {G : List CactusGraph64.Edge} {r v : Nat} (hs : Simple G) (hr : OReach G r v) :
    labelCount G (allLabel G) v=labelCount (component G r) (selected (component G r)) v := by
  rw [counts_literal,counts_literal]
  simp only [incident_count_component hs hr]

-- Full disconnected cactus theorem (all nonempty components admissible).
theorem all_cactus_robust (G : List CactusGraph64.Edge) (hs : Simple G) (hc : Cactus G) (ha : Admissible G) :
    ∃ f : CactusGraph64.Edge → Color, ∀ e∈G, robust (labelCount G f e.1) (labelCount G f e.2) := by
  refine ⟨allLabel G,?_⟩
  intro e he
  let r := e.1
  have hr : OReach G r e.1 := oreach_refl G _
  have hv : OReach G r e.2 := endpoint_edge_reach hs he
  have hE : Endpoint G r := ⟨e,he,Or.inl rfl⟩
  have h := component_good hs hc ha hE e (component_mem.mpr ⟨he,hr⟩)
  rwa [label_count_component hs hr,label_count_component hs hv]

#print axioms all_cactus_robust
end CactusComponents64
