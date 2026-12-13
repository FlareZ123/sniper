import Std

namespace PropertyO88

-- A list of vertex labels represents a finite set when it is Nodup.
-- Adjacency lists may contain repeated targets: they represent parallel arcs.
def budget (deg : Nat → Nat) (vs : List Nat) : Nat :=
  (vs.map fun v => deg v - 1).sum

def Safe (adj : Nat → List Nat) (B : Nat) : List Nat → Prop
  | [] => True
  | v :: tail => (∀ w ∈ tail, w ∈ adj v → tail.idxOf w < B) ∧ Safe adj B tail

theorem budget_cons (deg : Nat → Nat) (v : Nat) (vs : List Nat) :
    budget deg (v :: vs) = deg v - 1 + budget deg vs := by simp [budget]

theorem budget_perm (deg : Nat → Nat) {a b : List Nat} (h : a.Perm b) :
    budget deg a = budget deg b := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [budget_cons, ih]
  | swap x y l => simp only [budget_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

-- Full existence of a safe traversal, not merely a bound for an assumed trace.
-- Every unseen outneighbor is appended at the back; restart only at an empty
-- queue.  Effective degrees may discount arcs to already discovered vertices.
theorem schedule (adj : Nat → List Nat) (deg : Nat → Nat) (B : Nat)
    (q u : List Nat) (hnd : (q ++ u).Nodup)
    (hbudget : max 1 q.length + budget deg (q ++ u) ≤ B)
    (hdeg : ∀ v ∈ q ++ u, 1 ≤ deg v)
    (hcap : ∀ v ∈ q ++ u, (u.filter (adj v).contains).length ≤ deg v) :
    ∃ ord tail, ord.Perm (q ++ u) ∧ ord = q ++ tail ∧ Safe adj B ord := by
  cases q with
  | nil =>
    cases u with
    | nil => exact ⟨[], [], .refl _, rfl, trivial⟩
    | cons v us =>
      have hc : ∀ w ∈ [v] ++ us, (us.filter (adj w).contains).length ≤ deg w := by
        intro w hw
        have hs : us.Sublist (v :: us) := List.sublist_cons_self _ _
        exact Nat.le_trans (hs.filter _).length_le (hcap w (by simpa using hw))
      obtain ⟨ord, tail, hp, _, hs⟩ := schedule adj deg B [v] us
        (by simpa using hnd) (by simpa using hbudget) (by simpa using hdeg) hc
      exact ⟨ord, ord, by simpa using hp, rfl, hs⟩
  | cons v qs =>
    let new := u.filter (adj v).contains
    let rest := u.filter fun w => !(adj v).contains w
    let q' := qs ++ new
    have hp : (q' ++ rest).Perm (qs ++ u) := by
      simpa [q', new, rest, List.append_assoc] using
        (List.filter_append_perm (adj v).contains u).append_left qs
    have hnd' : (q' ++ rest).Nodup := hp.nodup_iff.mpr (by simpa using (List.nodup_cons.mp hnd).2)
    have hdv : 1 ≤ deg v := hdeg v (by simp)
    have hnew : new.length ≤ deg v := hcap v (by simp)
    have hb' : budget deg (q' ++ rest) = budget deg (qs ++ u) := budget_perm deg hp
    have hq' : q'.length ≤ qs.length + deg v := by simp [q']; omega
    have hbudget' : max 1 q'.length + budget deg (q' ++ rest) ≤ B := by
      simp only [List.cons_append, List.length_cons, budget_cons] at hbudget
      omega
    have hmem : ∀ w ∈ q' ++ rest, w ∈ (v :: qs) ++ u := by
      intro w hw
      exact List.mem_cons.mpr (Or.inr (hp.mem_iff.mp hw))
    have hdeg' : ∀ w ∈ q' ++ rest, 1 ≤ deg w := fun w hw => hdeg w (hmem w hw)
    have hcap' : ∀ w ∈ q' ++ rest, (rest.filter (adj w).contains).length ≤ deg w := by
      intro w hw
      have hs : rest.Sublist u := List.filter_sublist
      exact Nat.le_trans (hs.filter _).length_le (hcap w (hmem w hw))
    obtain ⟨ord', tail', hp', hprefix, hsafe⟩ := schedule adj deg B q' rest hnd' hbudget' hdeg' hcap'
    refine ⟨v :: ord', new ++ tail', (hp'.trans hp).cons v, ?_, ?_⟩
    · simp [hprefix, q', List.append_assoc]
    · refine ⟨?_, hsafe⟩
      intro w hw ha
      have hw' : w ∈ qs ++ u := hp.mem_iff.mp (hp'.mem_iff.mp hw)
      have hfront : w ∈ q' := by
        simp only [q', List.mem_append] at hw' ⊢
        rcases hw' with hq | hu
        · exact Or.inl hq
        · exact Or.inr (List.mem_filter.mpr ⟨hu, List.contains_iff_mem.mpr ha⟩)
      rw [hprefix, List.idxOf_append]; simp only [hfront, ite_true]
      have hi := List.idxOf_lt_length_iff.mpr hfront
      omega
termination_by 2 * (q.length + u.length) + (if q.isEmpty then 1 else 0)
decreasing_by
  · simp_all <;> omega
  · subst_vars
    have hlen := hp.length_eq
    simp only [List.length_append] at hlen
    simp_wf
    simp [q', new, rest] at hlen
    split <;> omega

-- A stronger arbitrary-seed version of the short-forward-arc theorem.
-- Discount every arc ending in an already discovered seed; cap effective
-- degrees below by one, so restarting an exhausted queue costs no new budget.
def effective (adj : Nat → List Nat) (seed : List Nat) (v : Nat) : Nat :=
  max 1 ((adj v).filter fun w => !seed.contains w).length

theorem safe_order_seed (adj : Nat → List Nat) (q u : List Nat)
    (hnd : (q ++ u).Nodup) (hne : q ≠ []) :
    ∃ ord tail, ord.Perm (q ++ u) ∧ ord = q ++ tail ∧
      Safe adj (q.length + budget (effective adj q) (q ++ u)) ord := by
  have hpos : 1 ≤ q.length := by
    have := List.length_pos_iff.mpr hne
    omega
  apply schedule adj (effective adj q) _ q u hnd
  · omega
  · intro v hv
    unfold effective
    omega
  · intro v hv
    have hu := (List.nodup_append.mp hnd).2.1
    have hdis := (List.nodup_append.mp hnd).2.2
    have hf : (u.filter (adj v).contains).Nodup := List.filter_sublist.nodup hu
    have hsub : u.filter (adj v).contains ⊆ (adj v).filter (fun w => !q.contains w) := by
      intro w hw
      have hm := List.mem_filter.mp hw
      have hn : w ∉ q := by
        intro hq
        exact hdis w hq w hm.1 rfl
      exact List.mem_filter.mpr ⟨List.contains_iff_mem.mp hm.2, by simpa using hn⟩
    have hb := hf.length_le_of_subset hsub
    unfold effective
    omega

theorem budget_mono (d e : Nat → Nat) (vs : List Nat)
    (hle : ∀ v ∈ vs, d v ≤ e v) : budget d vs ≤ budget e vs := by
  induction vs with
  | nil => simp [budget]
  | cons v vs ih =>
    have hv := hle v (by simp)
    have ht := ih (fun w hw => hle w (by simp [hw]))
    simp only [budget_cons]
    omega

theorem budget_strict (d e : Nat → Nat) (vs : List Nat) (b : Nat)
    (hb : b ∈ vs) (hle : ∀ v ∈ vs, d v ≤ e v)
    (hstrict : d b - 1 < e b - 1) : budget d vs + 1 ≤ budget e vs := by
  have hp := List.perm_cons_erase hb
  rw [budget_perm d hp, budget_perm e hp, budget_cons, budget_cons]
  have ht := budget_mono d e (vs.erase b) (fun v hv => hle v (List.mem_of_mem_erase hv))
  omega

theorem branch_exists (d : Nat → Nat) (vs : List Nat)
    (h : 0 < budget d vs) : ∃ v ∈ vs, 2 ≤ d v := by
  induction vs with
  | nil => simp [budget] at h
  | cons v vs ih =>
    by_cases hv : 2 ≤ d v
    · exact ⟨v, by simp, hv⟩
    · have ht : 0 < budget d vs := by rw [budget_cons] at h; omega
      obtain ⟨w, hw, hd⟩ := ih ht
      exact ⟨w, by simp [hw], hd⟩

theorem Safe.mono (adj : Nat → List Nat) (a b : Nat) (ord : List Nat)
    (hle : a ≤ b) (h : Safe adj a ord) : Safe adj b ord := by
  induction ord with
  | nil => trivial
  | cons v vs ih =>
    refine ⟨?_, ih h.2⟩
    intro w hw he
    have := h.1 w hw he
    omega

-- All-order graph statement, parallel arcs allowed.  No SCC theorem is assumed.
theorem safe_order (adj : Nat → List Nat) (vs : List Nat)
    (hnd : vs.Nodup) (hpos : ∀ v ∈ vs, 1 ≤ (adj v).length)
    (hclosed : ∀ v ∈ vs, ∀ w ∈ adj v, w ∈ vs) :
    ∃ ord, ord.Perm vs ∧ Safe adj (max 1 (budget (fun v => (adj v).length) vs)) ord := by
  let d := fun v => (adj v).length
  by_cases hz : budget d vs = 0
  · have hc : ∀ v ∈ [] ++ vs, (vs.filter (adj v).contains).length ≤ d v := by
      intro v hv
      have hf : (vs.filter (adj v).contains).Nodup := List.filter_sublist.nodup hnd
      exact hf.length_le_of_subset (fun w hw => List.contains_iff_mem.mp (List.mem_filter.mp hw).2)
    obtain ⟨ord, tail, hp, _, hs⟩ := schedule adj d 1 [] vs
      (by simpa using hnd) (by simp [hz]) (by simpa [d] using hpos) hc
    exact ⟨ord, by simpa using hp, by simpa [d, hz] using hs⟩
  · obtain ⟨b, hb, hd⟩ := branch_exists d vs (by omega)
    have hne : adj b ≠ [] := List.length_pos_iff.mp (by change 0 < d b; omega)
    let root := (adj b).head hne
    have hr : root ∈ adj b := List.head_mem hne
    have hrv : root ∈ vs := hclosed b hb root hr
    let u := vs.erase root
    have hp : vs.Perm ([root] ++ u) := by simpa [u] using List.perm_cons_erase hrv
    have hn : ([root] ++ u).Nodup := hp.nodup_iff.mp hnd
    let e := effective adj [root]
    have hle : ∀ v ∈ vs, e v ≤ d v := by
      intro v hv
      have hf := List.length_filter_le (fun w => ![root].contains w) (adj v)
      have hd' := hpos v hv
      change max 1 ((adj v).filter (fun w => ![root].contains w)).length ≤ (adj v).length
      omega
    have hf : ((adj b).filter (fun w => ![root].contains w)).length + 1 ≤ d b := by
      have hperm := (List.filter_append_perm (fun w => ![root].contains w) (adj b)).length_eq
      simp only [List.length_append] at hperm
      have hmem : root ∈ (adj b).filter (fun w => ! ![root].contains w) := by simp [hr]
      have hl := List.idxOf_lt_length_iff.mpr hmem
      change ((adj b).filter (fun w => ![root].contains w)).length + 1 ≤ (adj b).length
      omega
    have hs : e b - 1 < d b - 1 := by
      change max 1 ((adj b).filter (fun w => ![root].contains w)).length - 1 < d b - 1
      omega
    have hbound := budget_strict e d vs b hb hle hs
    obtain ⟨ord, tail, hpo, _, hsafe⟩ := safe_order_seed adj [root] u hn (by simp)
    have heq := budget_perm e hp
    have hcap : [root].length + budget e ([root] ++ u) ≤ max 1 (budget d vs) := by
      simp only [List.length_cons, List.length_nil]
      omega
    exact ⟨ord, hpo.trans hp.symm, Safe.mono adj _ _ ord hcap hsafe⟩

#print axioms schedule
#print axioms safe_order_seed
#print axioms safe_order

-- Ordered hyperedges are consistent precisely when they are sublists of
-- the vertex order.  Vertex labels are natural numbers without loss of
-- generality for finite hypergraphs.  Repeated labels within edges are
-- forbidden by WellFormed; distinct unordered supports are not needed.
def PropertyO (vs : List Nat) (es : List (List Nat)) : Prop :=
  ∀ ord : List Nat, ord.Perm vs → ∃ e ∈ es, e.Sublist ord

def Critical (vs : List Nat) (es : List (List Nat)) : Prop :=
  PropertyO vs es ∧ (∀ v ∈ vs, ∃ e ∈ es, v ∈ e) ∧
  (∀ e ∈ es, ∃ ord : List Nat, ord.Perm vs ∧ e.Sublist ord ∧
    ∀ f ∈ es, f.Sublist ord → f = e)

def WellFormed (k : Nat) (vs : List Nat) (es : List (List Nat)) : Prop :=
  vs.Nodup ∧ ∀ e ∈ es, e.length = k ∧ e.Nodup ∧ e ⊆ vs

def first (e : List Nat) : Nat := e.headD 0

def last (e : List Nat) : Nat := e.getLastD 0

def endpoint (es : List (List Nat)) (v : Nat) : List Nat :=
  (es.filter fun e => first e == v).map last

theorem first_mem {e : List Nat} (hne : e ≠ []) : first e ∈ e := by
  cases e with
  | nil => contradiction
  | cons v vs => simp [first]

theorem last_mem {e : List Nat} (hne : e ≠ []) : last e ∈ e := by
  cases e with
  | nil => contradiction
  | cons v vs =>
    rw [last, List.getLastD_eq_getLast?, List.getLast?_eq_some_getLast (by simp)]
    exact List.getLast_mem _

theorem last_cons {v : Nat} {e : List Nat} (hne : e ≠ []) : last (v :: e) = last e := by
  cases e with
  | nil => contradiction
  | cons w ws => simp [last]

-- Moving a vertex to the front of a private order forces it to be the
-- first vertex of some edge.  This formalizes the full criticality step.
theorem first_exists {vs : List Nat} {es : List (List Nat)}
    (hnd : vs.Nodup) (hc : Critical vs es) (v : Nat) (hv : v ∈ vs) :
    ∃ e ∈ es, first e = v := by
  obtain ⟨e, he, hve⟩ := hc.2.1 v hv
  obtain ⟨ord, hp, hs, hunique⟩ := hc.2.2 e he
  by_cases hfirst : first e = v
  · exact ⟨e, he, hfirst⟩
  · have hvo : v ∈ ord := hp.mem_iff.mpr hv
    have hno : v ∉ ord.erase v := (hp.nodup_iff.mpr hnd).not_mem_erase
    have hp' : (v :: ord.erase v).Perm vs := (List.perm_cons_erase hvo).symm.trans hp
    obtain ⟨f, hf, hfs⟩ := hc.1 _ hp'
    rcases List.sublist_cons_iff.mp hfs with hsub | ⟨r, rfl, _⟩
    · have hfe := hunique f hf (hsub.trans List.erase_sublist)
      subst f
      exact False.elim (hno (hsub.subset hve))
    · exact ⟨v :: r, hf, by simp [first]⟩

theorem endpoint_mem {es : List (List Nat)} {e : List Nat} (he : e ∈ es) :
    last e ∈ endpoint es (first e) := by
  apply List.mem_map.mpr
  exact ⟨e, List.mem_filter.mpr ⟨he, by simp⟩, rfl⟩

theorem endpoint_positive {vs : List Nat} {es : List (List Nat)}
    (hnd : vs.Nodup) (hc : Critical vs es) (v : Nat) (hv : v ∈ vs) :
    1 ≤ (endpoint es v).length := by
  obtain ⟨e, he, hfirst⟩ := first_exists hnd hc v hv
  have hm := endpoint_mem he
  rw [hfirst] at hm
  have hi := List.idxOf_lt_length_iff.mpr hm
  omega

theorem endpoint_closed {k : Nat} {vs : List Nat} {es : List (List Nat)}
    (hk : 1 ≤ k) (hw : WellFormed k vs es) (v w : Nat) (hm : w ∈ endpoint es v) : w ∈ vs := by
  obtain ⟨e, he, hlast⟩ := List.mem_map.mp hm
  have hes := (List.mem_filter.mp he).1
  have hlen := (hw.2 e hes).1
  have hne : e ≠ [] := by intro h; simp [h] at hlen; omega
  exact (hw.2 e hes).2.2 (hlast ▸ last_mem hne)

-- Last vertex index in a nodup superlist is at least the edge length - 1.
theorem sublist_last_bound {e ord : List Nat} (hs : e.Sublist ord)
    (hnd : ord.Nodup) (hne : e ≠ []) : e.length ≤ ord.idxOf (last e) + 1 := by
  induction ord generalizing e with
  | nil => have := hs.length_le; simp at this; exact False.elim (hne this)
  | cons a t ih =>
    have ht := (List.nodup_cons.mp hnd).2
    have hnot := (List.nodup_cons.mp hnd).1
    rcases List.sublist_cons_iff.mp hs with hsub | ⟨r, rfl, hsub⟩
    · have hm := hsub.subset (last_mem hne)
      have hne' : a ≠ last e := fun h => hnot (h ▸ hm)
      have h := ih hsub ht hne
      simp only [List.idxOf_cons, beq_iff_eq, hne', ite_false]
      omega
    · by_cases hr : r = []
      · subst r; simp [last]
      · have hm := hsub.subset (last_mem hr)
        have hne' : a ≠ last r := fun h => hnot (h ▸ hm)
        have h := ih hsub ht hr
        rw [last_cons hr]
        simp only [List.length_cons, List.idxOf_cons, beq_iff_eq, hne', ite_false]
        omega

-- A long increasing hyperedge would give a forbidden forward endpoint arc.
theorem safe_blocks {adj : Nat → List Nat} {B : Nat} {ord e : List Nat}
    (hs : Safe adj B ord) (hn : ord.Nodup) (he : e.Sublist ord)
    (hlen : B + 2 ≤ e.length) (ha : last e ∈ adj (first e)) : False := by
  induction ord generalizing e with
  | nil => have h := he.length_le; simp at h; simp [h] at hlen
  | cons v t ih =>
    have hnt := (List.nodup_cons.mp hn).2
    rcases List.sublist_cons_iff.mp he with hsub | ⟨r, rfl, hsub⟩
    · exact ih hs.2 hnt hsub hlen ha
    · have hr : r ≠ [] := by intro h; simp [h] at hlen
      have hm := hsub.subset (last_mem hr)
      have hbound := sublist_last_bound hsub hnt hr
      rw [last_cons hr] at ha
      have hi := hs.1 (last r) hm (by simpa [first] using ha)
      simp only [List.length_cons] at hlen
      omega

-- Count endpoint arcs with multiplicity.  A finite nodup vertex list counts
-- each edge's first vertex exactly once.
def arcCount (vs : List Nat) (es : List (List Nat)) : Nat :=
  (vs.map fun v => (endpoint es v).length).sum

theorem arcCount_cons (vs : List Nat) (e : List Nat) (es : List (List Nat)) :
    arcCount vs (e :: es) = arcCount vs es + vs.count (first e) := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    change (endpoint (e :: es) v).length + arcCount vs (e :: es) =
      (endpoint es v).length + arcCount vs es + (v :: vs).count (first e)
    rw [ih]
    simp only [endpoint, List.length_map, List.filter_cons, List.count_cons]
    by_cases h : first e = v
    · simp [h]; omega
    · have h' : v ≠ first e := Ne.symm h
      simp [h, h']; omega

theorem arcCount_eq {vs : List Nat} {es : List (List Nat)} (hn : vs.Nodup)
    (h : ∀ e ∈ es, first e ∈ vs) : arcCount vs es = es.length := by
  induction es with
  | nil =>
    induction vs with
    | nil => rfl
    | cons v vs ih =>
      have ht := ih (List.nodup_cons.mp hn).2 (by simp)
      simpa [arcCount, endpoint] using ht
  | cons e es ih =>
    rw [arcCount_cons, ih (fun f hf => h f (by simp [hf]))]
    have hm := h e (by simp)
    have hc : vs.count (first e) = 1 := hn.count_of_mem hm
    simp [hc]

theorem budget_arcCount (vs : List Nat) (es : List (List Nat))
    (hpos : ∀ v ∈ vs, 1 ≤ (endpoint es v).length) :
    budget (fun v => (endpoint es v).length) vs + vs.length = arcCount vs es := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    have ht := ih (fun w hw => hpos w (by simp [hw]))
    have hv := hpos v (by simp)
    rw [budget_cons]
    change (endpoint es v).length - 1 + budget (fun w => (endpoint es w).length) vs +
      (vs.length + 1) = (endpoint es v).length + arcCount vs es
    omega

-- Main theorem, with the original criticality and Property O quantified over
-- every vertex order.  This is the complete mathematical sharpness result.
theorem critical_surplus {k : Nat} {vs : List Nat} {es : List (List Nat)}
    (hk : 3 ≤ k) (hw : WellFormed k vs es) (hc : Critical vs es) :
    vs.length + k - 1 ≤ es.length := by
  have hpos := endpoint_positive hw.1 hc
  have hclosed : ∀ v ∈ vs, ∀ w ∈ endpoint es v, w ∈ vs :=
    fun v _ w hm => endpoint_closed (by omega : 1 ≤ k) hw v w hm
  have hcount : arcCount vs es = es.length := by
    apply arcCount_eq hw.1
    intro e he
    have hlen := (hw.2 e he).1
    have hne : e ≠ [] := by intro h; simp [h] at hlen; omega
    exact (hw.2 e he).2.2 (first_mem hne)
  have hb := budget_arcCount vs es hpos
  rw [hcount] at hb
  by_cases h : vs.length + k - 1 ≤ es.length
  · exact h
  · obtain ⟨ord, hp, hs⟩ := safe_order (endpoint es) vs hw.1 hpos hclosed
    obtain ⟨e, he, heo⟩ := hc.1 ord hp
    have hlen := (hw.2 e he).1
    exact False.elim (safe_blocks hs (hp.nodup_iff.mpr hw.1) heo (by omega) (endpoint_mem he))

-- Stronger seed obstruction for every specified initial vertex subset.
theorem critical_seed {k : Nat} {vs q u : List Nat} {es : List (List Nat)}
    (hk : 3 ≤ k) (hw : WellFormed k vs es) (hc : Critical vs es)
    (hp : (q ++ u).Perm vs) (hne : q ≠ []) :
    k - 1 ≤ q.length + budget (effective (endpoint es) q) (q ++ u) := by
  obtain ⟨ord, tail, hpo, _, hs⟩ := safe_order_seed (endpoint es) q u (hp.nodup_iff.mpr hw.1) hne
  obtain ⟨e, he, heo⟩ := hc.1 ord (hpo.trans hp)
  have hlen := (hw.2 e he).1
  by_cases h : k - 1 ≤ q.length + budget (effective (endpoint es) q) (q ++ u)
  · exact h
  · exact False.elim (safe_blocks hs ((hpo.trans hp).nodup_iff.mpr hw.1) heo (by omega) (endpoint_mem he))

#print axioms first_exists
#print axioms safe_blocks
#print axioms arcCount_eq
#print axioms critical_surplus
#print axioms critical_seed
end PropertyO88
