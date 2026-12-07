import Rotation82

namespace TraceReview45
open Rotation82
variable {V : Type} [DecidableEq V]
variable (arc : V → V → Prop)

-- A bound on the number of literal distinct exterior trace representatives,
-- over ALL minimum dominating sets, not just over one selected minimum.
def MaxTraceBound (p : Nat) : Prop :=
  ∀ s xs : List V, Minimum arc s → Distinct arc s xs → xs.length ≤ p

private theorem cut_partition (r z : List V) :
    (r.filter (fun x => decide (x ∈ z))).length +
    (r.filter (fun x => decide (x ∉ z))).length = r.length := by
  induction r with
  | nil => simp
  | cons x r ih =>
    by_cases h : x ∈ z <;> simp [h] at ih ⊢ <;> omega

omit [DecidableEq V] in
private theorem nodup_map_on (r : List V) (hn : r.Nodup) (f : V → V)
    (hi : ∀ x ∈ r, ∀ y ∈ r, f x = f y → x = y) : (r.map f).Nodup := by
  induction r with
  | nil => simp
  | cons x r ih =>
    apply List.nodup_cons.mpr
    refine ⟨?_, ?_⟩
    · intro h
      obtain ⟨y,hy,he⟩ := List.mem_map.mp h
      have hyx := hi y (List.mem_cons_of_mem _ hy) x List.mem_cons_self he
      exact (List.nodup_cons.mp hn).1 (hyx ▸ hy)
    · exact ih (List.nodup_cons.mp hn).2 (fun a ha b hb => hi a (List.mem_cons_of_mem _ ha) b (List.mem_cons_of_mem _ hb))

-- The old removed vertices r are exterior to the present split h++y,t;
-- their pairwise distinct nonempty traces on y survive the second rotation.
-- k can be ANY predecessor choice for t.  In particular one may prioritize
-- choices outside r.  The conclusion counts these additional choices.
theorem two_rotation_count {h y t r : List V} (hs : Split arc (h ++ y) t)
    (hrn : r.Nodup) (hrout : ∀ x ∈ r, x ∉ (h ++ y) ++ t)
    (hrw : ∀ x ∈ r, ∃ w ∈ y, arc w x ∧ ∀ x' ∈ r, arc w x' → x' = x)
    (k : V → V) (hk : ∀ x ∈ t, k x ∉ (h ++ y) ++ t ∧ arc (k x) x)
    (p : Nat) (hmax : MaxTraceBound arc p) :
    r.length + (t.filter (fun x => decide (k x ∉ r))).length ≤ p := by
  let z := t.map k
  let s := (h ++ y) ++ z
  let rem := r.filter (fun x => decide (x ∉ z))
  have rot := rotate arc hs k hk
  have hmin : Minimum arc s := rot.1
  have htn : t.Nodup := (List.nodup_append.mp hs.nodup).2.1
  have hznd : z.Nodup := nodup_map_on t htn k (pred_injective arc hs k hk)
  have hrem : ∀ x, x ∈ rem ↔ x ∈ r ∧ x ∉ z := by
    intro x; simp [rem]
  have hrnd : rem.Nodup := List.Nodup.sublist List.filter_sublist hrn
  have hdis : ∀ x ∈ t, ∀ x' ∈ rem, x ≠ x' := by
    intro x hx x' hx' he
    exact hrout x' (hrem x' |>.mp hx' |>.1) (List.mem_append.mpr (Or.inr (he ▸ hx)))
  have hout : ∀ x ∈ t ++ rem, x ∉ s := by
    intro x hx
    rcases List.mem_append.mp hx with ht | hremx
    · exact rot.2.1 x ht
    · intro hxs
      obtain ⟨hxr,hxz⟩ := (hrem x).mp hremx
      rcases List.mem_append.mp hxs with hxy | hz
      · exact hrout x hxr (List.mem_append.mpr (Or.inl hxy))
      · exact hxz hz
  have hsepTT : ∀ x ∈ t, ∀ x' ∈ t, x ≠ x' → ¬ TraceEq arc s x x' := by
    intro x hx x' hx' hne he
    have hks : k x ∈ s := List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨x,hx,rfl⟩))
    have heq := (rot.2.2 x' hx' (k x) hks).mp ((he (k x) hks).mp (hk x hx).2)
    exact hne (pred_injective arc hs k hk x hx x' hx' heq)
  have hsepRR : ∀ x ∈ rem, ∀ x' ∈ rem, x ≠ x' → ¬ TraceEq arc s x x' := by
    intro x hx x' hx' hne he
    obtain ⟨w,hw,hwx,huniq⟩ := hrw x ((hrem x).mp hx).1
    have hws : w ∈ s := List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr hw)))
    exact hne (huniq x' ((hrem x').mp hx').1 ((he w hws).mp hwx)).symm
  have hsepTR : ∀ x ∈ t, ∀ x' ∈ rem, ¬ TraceEq arc s x x' := by
    intro x hx x' hx' he
    obtain ⟨w,hw,hwx,_⟩ := hrw x' ((hrem x').mp hx').1
    have hwold : w ∈ (h ++ y) ++ t := List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr hw)))
    have hws : w ∈ s := List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr hw)))
    have hne : w ≠ x := (List.nodup_append.mp hs.nodup).2.2 w (List.mem_append.mpr (Or.inr hw)) x hx
    exact (no_internal arc hs hx hwold hne) ((he w hws).mpr hwx)
  have hd : Distinct arc s (t ++ rem) := by
    refine ⟨List.nodup_append.mpr ⟨htn,hrnd,hdis⟩, hout, ?_⟩
    intro x hx x' hx' hne he
    rcases List.mem_append.mp hx with ht | hr <;> rcases List.mem_append.mp hx' with ht' | hr'
    · exact hsepTT x ht x' ht' hne he
    · exact hsepTR x ht x' hr' he
    · exact hsepTR x' ht' x hr (fun w hw => (he w hw).symm)
    · exact hsepRR x hr x' hr' hne he
  have hcount := hmax s (t ++ rem) hmin hd
  have hsub : r.filter (fun x => decide (x ∈ z)) ⊆ z.filter (fun x => decide (x ∈ r)) := by
    intro x hx; simp only [List.mem_filter, decide_eq_true_eq] at hx ⊢; exact hx.symm
  have hle := (List.Nodup.sublist List.filter_sublist hrn : (r.filter (fun x => decide (x ∈ z))).Nodup).length_le_of_subset hsub
  have hrpart := cut_partition r z
  have hzpart := cut_partition z r
  have hzlen : z.length = t.length := List.length_map _
  have hzoutside : (z.filter (fun x => decide (x ∉ r))).length =
      (t.filter (fun x => decide (k x ∉ r))).length := by
    simp [z, List.filter_map, Function.comp_def]
  simp only [List.length_append] at hcount
  change (r.filter (fun x => decide (x ∈ z))).length + rem.length = r.length at hrpart
  omega

-- Choose an outside-r predecessor whenever one exists.  No internal predecessor
-- is possible for a freely removable vertex, by the minimum-set exchange.
theorem two_rotation_prioritized {h y t r : List V} (hs : Split arc (h ++ y) t)
    (hrn : r.Nodup) (hrout : ∀ x ∈ r, x ∉ (h ++ y) ++ t)
    (hrw : ∀ x ∈ r, ∃ w ∈ y, arc w x ∧ ∀ x' ∈ r, arc w x' → x' = x)
    (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    (p : Nat) (hmax : MaxTraceBound arc p) :
    letI := Classical.propDecidable
    r.length + (t.filter (fun x => decide (∃ w, w ∉ r ∧ arc w x))).length ≤ p := by
  classical
  let k (x : V) : V := if h : ∃ w, w ∉ r ∧ arc w x then Classical.choose h else Classical.choose (sourcefree x)
  have harc : ∀ x, arc (k x) x := by
    intro x; by_cases h : ∃ w, w ∉ r ∧ arc w x
    · simpa only [k,dite_eq_left h] using (Classical.choose_spec h).2
    · simpa only [k,dite_eq_right h] using Classical.choose_spec (sourcefree x)
  have hk : ∀ x ∈ t, k x ∉ (h ++ y) ++ t ∧ arc (k x) x := by
    intro x hx
    exact ⟨all_external arc hs loopless hx (harc x),harc x⟩
  have hiff : ∀ x, k x ∉ r ↔ ∃ w, w ∉ r ∧ arc w x := by
    intro x
    constructor
    · intro hn; exact ⟨k x,hn,harc x⟩
    · intro he; simpa only [k,dite_eq_left he] using (Classical.choose_spec he).1
  have hfilters : t.filter (fun x => decide (k x ∉ r)) =
      t.filter (fun x => decide (∃ w, w ∉ r ∧ arc w x)) := by
    apply List.filter_congr; intro x _; simp [hiff x]
  rw [← hfilters]
  exact two_rotation_count arc hs hrn hrout hrw k hk p hmax

-- The hypotheses of the previous lemma are produced by an actual first
-- rotation, an arbitrary partition of its retained list, and a cover of
-- the residual old exterior.  The cardinality hypothesis is exactly the
-- universal bound on distinct exterior trace representatives.
theorem actual_two_rotations {h r h' t : List V} (hs : Split arc h r)
    (f : V → V) (hf : ∀ x ∈ r, f x ∉ h ++ r ∧ arc (f x) x)
    (hpart : h.Perm (h' ++ t))
    (hcover : ∀ v, v ∉ h ++ r.map f → v ∉ r → ∃ w ∈ h', arc w v)
    (loopless : ∀ v, ¬ arc v v) (sourcefree : ∀ v, ∃ u, arc u v)
    (p : Nat) (hmax : MaxTraceBound arc p) :
    letI := Classical.propDecidable
    r.length + (t.filter (fun x => decide (∃ w, w ∉ r ∧ arc w x))).length ≤ p := by
  classical
  let y := r.map f
  have rot := rotate arc hs f hf
  have hp : (h ++ y).Perm ((h' ++ y) ++ t) := by
    have hp1 := hpart.append_right y
    have hp2 := List.Perm.append_left h' (List.perm_append_comm (l₁ := t) (l₂ := y))
    exact hp1.trans (by simpa only [List.append_assoc] using hp2)
  have hndh := (List.nodup_append.mp hs.nodup).1
  have hndr := (List.nodup_append.mp hs.nodup).2.1
  have hndy : y.Nodup := nodup_map_on r hndr f (pred_injective arc hs f hf)
  have hnd : (h ++ y).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hndh,hndy,?_⟩
    intro u hu v hv he
    obtain ⟨x,hx,hfx⟩ := List.mem_map.mp hv
    exact (hf x hx).1 (List.mem_append.mpr (Or.inl (hfx.symm ▸ (he ▸ hu))))
  have hmin : Minimum arc ((h' ++ y) ++ t) := by
    refine ⟨?_,?_⟩
    · intro v; rcases rot.1.1 v with hv | ⟨u,hu,huv⟩
      · exact Or.inl (hp.mem_iff.mp hv)
      · exact Or.inr ⟨u,hp.mem_iff.mp hu,huv⟩
    · intro l hl; rw [← hp.length_eq]; exact rot.1.2 l hl
  have hcover' : Cover arc ((h' ++ y) ++ t) (h' ++ y) := by
    intro v hv
    by_cases hvr : v ∈ r
    · exact ⟨f v,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨v,hvr,rfl⟩)),(hf v hvr).2⟩
    · obtain ⟨w,hw,hwv⟩ := hcover v (fun hm => hv (hp.mem_iff.mp hm)) hvr
      exact ⟨w,List.mem_append.mpr (Or.inl hw),hwv⟩
  have hs' : Split arc (h' ++ y) t := ⟨hp.nodup_iff.mp hnd,hmin,hcover'⟩
  have hrout : ∀ x ∈ r, x ∉ (h' ++ y) ++ t := by
    intro x hx hm; exact rot.2.1 x hx (hp.mem_iff.mpr hm)
  have hrw : ∀ x ∈ r, ∃ w ∈ y, arc w x ∧ ∀ x' ∈ r, arc w x' → x' = x := by
    intro x hx
    refine ⟨f x,List.mem_map.mpr ⟨x,hx,rfl⟩,(hf x hx).2,?_⟩
    intro x' hx' harc
    have he := (rot.2.2 x' hx' (f x) (List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨x,hx,rfl⟩)))).mp harc
    exact (pred_injective arc hs f hf x hx x' hx' he).symm
  exact two_rotation_prioritized arc hs' hndr hrout hrw loopless sourcefree p hmax

#print axioms two_rotation_count
#print axioms two_rotation_prioritized
#print axioms actual_two_rotations
end TraceReview45
