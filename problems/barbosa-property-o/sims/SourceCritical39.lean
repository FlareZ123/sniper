import PropertyO88

namespace PropertyO39
open PropertyO88

-- Literal finite-set subdigraph minimality. Lists represent finite sets via Nodup;
-- support uniqueness in the source implies edge-list Nodup.
def SourceCritical (vs : List Nat) (es : List (List Nat)) : Prop :=
  PropertyO vs es ∧ ∀ (ws : List Nat) (fs : List (List Nat)),
    ws.Nodup → fs.Nodup → ws ⊆ vs → fs ⊆ es →
    (∀ e ∈ fs, e ⊆ ws) →
    ws.length + fs.length < vs.length + es.length → ¬ PropertyO ws fs

theorem source_to_critical {k : Nat} {vs : List Nat} {es : List (List Nat)}
    (hw : WellFormed k vs es) (he : es.Nodup) (hc : SourceCritical vs es) :
    Critical vs es := by
  refine ⟨hc.1, ?_, ?_⟩
  · intro v hv
    by_cases hn : ∃ e ∈ es, v ∈ e
    · exact hn
    · exfalso
      have hno : ∀ e ∈ es, v ∉ e := by
        intro e he' hve
        exact hn ⟨e, he', hve⟩
      have hlen := List.length_erase_of_mem hv
      have hpos : 0 < vs.length := List.length_pos_iff.mpr (by intro h; simp [h] at hv)
      have hnot := hc.2 (vs.erase v) es (hw.1.erase v) he
        (fun _ h => List.mem_of_mem_erase h) (fun _ h => h) (by
          intro e he' w hw'
          have hne : w ≠ v := by intro h; subst w; exact hno e he' hw'
          exact (List.mem_erase_of_ne hne).mpr ((hw.2 e he').2.2 hw')) (by omega)
      apply hnot
      intro ord hp
      have hp' := (hp.cons v).trans (List.perm_cons_erase hv).symm
      obtain ⟨e, hes, hsub⟩ := hc.1 (v :: ord) hp'
      refine ⟨e, hes, ?_⟩
      rcases List.sublist_cons_iff.mp hsub with h | ⟨r, hr, _⟩
      · exact h
      · exact False.elim (hno e hes (by simp [hr]))
  · intro e hes
    have hlen := List.length_erase_of_mem hes
    have hpos : 0 < es.length := List.length_pos_iff.mpr (by intro h; simp [h] at hes)
    have hnot := hc.2 vs (es.erase e) hw.1 (he.erase e)
      (fun _ h => h) (fun _ h => List.mem_of_mem_erase h) (by
        intro f hf
        exact (hw.2 f (List.mem_of_mem_erase hf)).2.2) (by omega)
    classical
    have hx : ∃ ord, ord.Perm vs ∧ ∀ f ∈ es.erase e, ¬ f.Sublist ord := by
      apply Classical.byContradiction
      intro h
      apply hnot
      intro ord hp
      apply Classical.byContradiction
      intro hnone
      apply h
      refine ⟨ord, hp, ?_⟩
      intro f hf hs
      exact hnone ⟨f, hf, hs⟩
    obtain ⟨ord, hp, hn⟩ := hx
    obtain ⟨f, hf, hs⟩ := hc.1 ord hp
    have huniq : ∀ f ∈ es, f.Sublist ord → f = e := by
      intro g hg hsub
      by_cases hne : g = e
      · exact hne
      · exact False.elim (hn g ((List.mem_erase_of_ne hne).mpr hg) hsub)
    exact ⟨ord, hp, huniq f hf hs ▸ hs, huniq⟩

theorem source_critical_surplus {k : Nat} {vs : List Nat} {es : List (List Nat)}
    (hk : 3 ≤ k) (hw : WellFormed k vs es) (he : es.Nodup)
    (hc : SourceCritical vs es) : vs.length + k - 1 ≤ es.length :=
  critical_surplus hk hw (source_to_critical hw he hc)

theorem source_nonsharp {k : Nat} {vs : List Nat} {es : List (List Nat)}
    (hk : 4 ≤ k) (hw : WellFormed k vs es) (he : es.Nodup)
    (hc : SourceCritical vs es) : vs.length + 2 < es.length := by
  have h := source_critical_surplus (by omega : 3 ≤ k) hw he hc
  omega

-- Induced edges on a vertex subset.
def induced (es : List (List Nat)) (vs : List Nat) : List (List Nat) :=
  es.filter (fun e => e.all (fun v => vs.contains v))

theorem mem_induced {es : List (List Nat)} {vs e : List Nat} :
    e ∈ induced es vs ↔ e ∈ es ∧ e ⊆ vs := by
  simp only [induced, List.mem_filter, List.all_eq_true, List.contains_iff_mem]
  rfl

theorem first_append {a b : List Nat} (ha : a ≠ []) : first (a ++ b) = first a := by
  cases a with
  | nil => contradiction
  | cons v t => simp [first]

theorem last_append {a b : List Nat} (hb : b ≠ []) : last (a ++ b) = last b := by
  induction a with
  | nil => rfl
  | cons v t ih =>
    have hne : t ++ b ≠ [] := by simp [hb]
    rw [List.cons_append, last_cons hne, ih]

theorem avoiding_order {vs : List Nat} {es : List (List Nat)}
    (h : ¬ PropertyO vs es) : ∃ ord, ord.Perm vs ∧ ∀ e ∈ es, ¬ e.Sublist ord := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  intro ord hp
  apply Classical.byContradiction
  intro hnone
  apply hn
  exact ⟨ord, hp, fun e he hs => hnone ⟨e, he, hs⟩⟩

-- Every proper nonempty vertex cut has a forward endpoint arc.
-- In particular, the endpoint multigraph of a critical hypergraph is strongly connected.
theorem endpoint_cut {k : Nat} {vs a b : List Nat} {es : List (List Nat)}
    (hw : WellFormed k vs es) (he : es.Nodup) (hc : SourceCritical vs es)
    (hp : (a ++ b).Perm vs) (ha : a ≠ []) (hb : b ≠ []) :
    ∃ e ∈ es, first e ∈ a ∧ last e ∈ b := by
  have hn := List.nodup_append.mp (hp.nodup_iff.mpr hw.1)
  have hal : 0 < a.length := List.length_pos_iff.mpr ha
  have hbl : 0 < b.length := List.length_pos_iff.mpr hb
  have hl := hp.length_eq
  simp only [List.length_append] at hl
  have hfa : (induced es a).length ≤ es.length := List.length_filter_le _ _
  have hfb : (induced es b).length ≤ es.length := List.length_filter_le _ _
  have hpa : ¬ PropertyO a (induced es a) := hc.2 a (induced es a) hn.1
    (List.filter_sublist.nodup he) (fun _ hv => hp.mem_iff.mp (List.mem_append.mpr (Or.inl hv)))
    (fun _ h => (mem_induced.mp h).1) (fun _ h => (mem_induced.mp h).2) (by omega)
  have hpb : ¬ PropertyO b (induced es b) := hc.2 b (induced es b) hn.2.1
    (List.filter_sublist.nodup he) (fun _ hv => hp.mem_iff.mp (List.mem_append.mpr (Or.inr hv)))
    (fun _ h => (mem_induced.mp h).1) (fun _ h => (mem_induced.mp h).2) (by omega)
  obtain ⟨oa, hppa, hna⟩ := avoiding_order hpa
  obtain ⟨ob, hppb, hnb⟩ := avoiding_order hpb
  obtain ⟨e, hes, hsub⟩ := hc.1 (oa ++ ob) ((hppa.append hppb).trans hp)
  obtain ⟨p, q, heq, hps, hqs⟩ := List.sublist_append_iff.mp hsub
  have hpn : p ≠ [] := by
    intro h
    subst p
    simp at heq
    subst e
    exact hnb q (mem_induced.mpr ⟨hes, fun _ hv => hppb.mem_iff.mp (hqs.subset hv)⟩) hqs
  have hqn : q ≠ [] := by
    intro h
    subst q
    simp at heq
    subst e
    exact hna p (mem_induced.mpr ⟨hes, fun _ hv => hppa.mem_iff.mp (hps.subset hv)⟩) hps
  refine ⟨e, hes, ?_, ?_⟩
  · rw [heq, first_append hpn]
    exact hppa.mem_iff.mp (hps.subset (first_mem hpn))
  · rw [heq, last_append hqn]
    exact hppb.mem_iff.mp (hqs.subset (last_mem hqn))

#print axioms source_to_critical
#print axioms source_critical_surplus
#print axioms source_nonsharp
#print axioms endpoint_cut
end PropertyO39
