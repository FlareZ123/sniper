import Std

namespace UniformStability

variable {V : Type} [DecidableEq V]
variable (adj : V → V → Bool)

def Independent (s : List V) : Prop :=
  s.Nodup ∧ ∀ u ∈ s, ∀ v ∈ s, u ≠ v → adj u v = false

def Maximum (s : List V) : Prop :=
  Independent adj s ∧ ∀ t : List V, Independent adj t → t.length ≤ s.length

def degreeIn (s : List V) (v : V) : Nat := s.countP (adj v)

def defect (vertices s : List V) : Nat :=
  (vertices.map fun v => degreeIn adj s v - 1).sum

def Good (s : List V) (a v : V) : Prop :=
  v ∉ s ∧ a ∈ s ∧ adj v a = true ∧ ∀ u ∈ s, u ≠ a → adj v u = false

-- Basic list estimates used in the cardinality argument.
theorem sum_map_mono {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x ≤ g x) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem count_le_sum {α : Type} (l : List α) (p : α → Bool) (f : α → Nat)
    (h : ∀ x ∈ l, p x = true → 1 ≤ f x) : l.countP p ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hs := ih (fun y hy => h y (by simp [hy]))
    cases hx : p x with
    | false => simp [hx]; omega
    | true =>
      have hf := h x (by simp) hx
      simp [hx]; omega

omit [DecidableEq V] in
theorem independent_filter {s : List V} (hs : Independent adj s) (p : V → Bool) :
    Independent adj (s.filter p) := by
  refine ⟨hs.1.filter _, ?_⟩
  intro u hu v hv hne
  exact hs.2 u ((List.mem_filter.mp hu).1) v ((List.mem_filter.mp hv).1) hne

omit [DecidableEq V] in
theorem independent_cons (sym : ∀ u v, adj u v = adj v u)
    {s : List V} {x : V} (hs : Independent adj s) (hx : x ∉ s)
    (ha : ∀ u ∈ s, adj x u = false) : Independent adj (x :: s) := by
  refine ⟨List.nodup_cons.mpr ⟨hx, hs.1⟩, ?_⟩
  intro u hu v hv hne
  simp only [List.mem_cons] at hu hv
  rcases hu with rfl | hu <;> rcases hv with rfl | hv
  · exact False.elim (hne rfl)
  · exact ha _ hv
  · rw [sym]; exact ha _ hu
  · exact hs.2 _ hu _ hv hne

theorem filter_neq_length {s : List V} {a : V} (hs : s.Nodup) (ha : a ∈ s) :
    (s.filter fun u => decide (u ≠ a)).length + 1 = s.length := by
  induction s with
  | nil => simp at ha
  | cons x xs ih =>
    have hnd := List.nodup_cons.mp hs
    by_cases h : x = a
    · subst x
      have he : xs.filter (fun u => decide (u ≠ a)) = xs := by
        apply List.filter_eq_self.mpr
        intro u hu
        have hne : u ≠ a := fun heq => hnd.1 (heq ▸ hu)
        simp [hne]
      rw [List.filter_cons_of_neg (by simp), he]
      simp
    · have ham : a ∈ xs := by simpa [Ne.symm h] using ha
      have hh := ih hnd.2 ham
      simp [h]
      omega

omit [DecidableEq V] in
theorem degree_at_least_two {s : List V} {v a b : V} (hab : a ≠ b)
    (ha : a ∈ s) (hb : b ∈ s) (hva : adj v a = true) (hvb : adj v b = true) :
    2 ≤ degreeIn adj s v := by
  have h : [a,b].length ≤ (s.filter (adj v)).length := by
    apply List.Nodup.length_le_of_subset
    · simp [hab]
    · intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl <;> simp [ha, hb, hva, hvb]
  simpa [degreeIn, List.countP_eq_length_filter] using h

-- Swapping a vertex with its unique anchor is legal.
theorem swap_maximum (sym : ∀ u v, adj u v = adj v u)
    {s : List V} {a v : V} (hs : Maximum adj s) (hg : Good adj s a v) :
    Maximum adj (v :: s.filter (fun u => decide (u ≠ a))) := by
  have hi := independent_filter adj hs.1 (fun u => decide (u ≠ a))
  have hm : v ∉ s.filter (fun u => decide (u ≠ a)) :=
    fun h => hg.1 ((List.mem_filter.mp h).1)
  have ha : ∀ u ∈ s.filter (fun u => decide (u ≠ a)), adj v u = false := by
    intro u hu
    have hf := List.mem_filter.mp hu
    exact hg.2.2.2 u hf.1 (by simpa using hf.2)
  have hlen := filter_neq_length hs.1.1 hg.2.1
  refine ⟨independent_cons adj sym hi hm ha, ?_⟩
  intro t ht
  have h := hs.2 t ht
  simp only [List.length_cons]
  omega

-- If every vertex in a duplicate-free list has two neighbors in S,
-- its cardinality is at most the edge defect of S.
omit [DecidableEq V] in
theorem length_le_defect (vertices s w : List V) (complete : ∀ v : V, v ∈ vertices)
    (hw : w.Nodup) (hd : ∀ v ∈ w, 2 ≤ degreeIn adj s v) :
    w.length ≤ defect adj vertices s := by
  have hsub : w.length ≤ (vertices.filter fun v => decide (2 ≤ degreeIn adj s v)).length := by
    apply hw.length_le_of_subset
    intro x hx
    simp [complete x, hd x hx]
  have hcount : vertices.countP (fun v => decide (2 ≤ degreeIn adj s v)) ≤ defect adj vertices s := by
    unfold defect
    apply count_le_sum
    intro x _ hx
    have h : 2 ≤ degreeIn adj s x := by simpa using hx
    omega
  rw [List.countP_eq_length_filter] at hcount
  omega

omit [DecidableEq V] in
theorem good_unique {s : List V} {a b v : V} (ha : Good adj s a v)
    (hb : Good adj s b v) : a = b := by
  apply Classical.byContradiction
  intro h
  have hfalse := ha.2.2.2 b hb.2.1 (Ne.symm h)
  rw [hb.2.2.1] at hfalse
  contradiction

theorem cross_bound (sym : ∀ u v, adj u v = adj v u)
    (vertices : List V) (complete : ∀ v : V, v ∈ vertices) (q : Nat)
    (bound : ∀ t : List V, Maximum adj t → defect adj vertices t ≤ q)
    {s : List V} {a v : V} (hs : Maximum adj s) (hg : Good adj s a v)
    (w : List V) (hw : w.Nodup)
    (hcross : ∀ x ∈ w, ∃ b, b ≠ a ∧ Good adj s b x ∧ adj v x = true) :
    w.length ≤ q := by
  let t := v :: s.filter (fun u => decide (u ≠ a))
  have ht : Maximum adj t := swap_maximum adj sym hs hg
  have h := length_le_defect adj vertices t w complete hw (by
    intro x hx
    obtain ⟨b, hba, hgb, hvx⟩ := hcross x hx
    have hb : b ∈ t := by
      simp [t, hgb.2.1, hba]
    have hv : v ∈ t := by simp [t]
    have hbv : b ≠ v := fun he => hg.1 (he ▸ hgb.2.1)
    have hxv : adj x v = true := by rwa [sym]
    exact degree_at_least_two adj hbv hb hv hgb.2.2.1 hxv)
  exact Nat.le_trans h (bound t ht)

theorem countP_or_le {α : Type} (l : List α) (p z : α → Bool) :
    l.countP (fun x => p x || z x) ≤ l.countP p + l.countP z := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> cases hz : z x <;> simp [hp, hz] <;> omega

theorem countP_any_le {α β : Type} (l : List α) (ys : List β) (p : β → α → Bool) (q : Nat)
    (h : ∀ y ∈ ys, l.countP (p y) ≤ q) :
    l.countP (fun x => ys.any (fun y => p y x)) ≤ ys.length * q := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    have h1 := h y (by simp)
    have h2 := ih (fun z hz => h z (by simp [hz]))
    have h3 := countP_or_le l (p y) (fun x => ys.any (fun z => p z x))
    simp only [List.any_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem exists_unblocked {α β : Type} (l : List α) (ys : List β) (p : β → α → Bool) (q : Nat)
    (h : ∀ y ∈ ys, l.countP (p y) ≤ q) (hbig : ys.length * q < l.length) :
    ∃ x ∈ l, ∀ y ∈ ys, p y x = false := by
  have hcount := countP_any_le l ys p q h
  apply Classical.byContradiction
  intro hbad
  have hall : ∀ x ∈ l, ys.any (fun y => p y x) = true := by
    intro x hx
    by_cases ht : ys.any (fun y => p y x) = true
    · exact ht
    · exfalso
      apply hbad
      refine ⟨x, hx, ?_⟩
      intro y hy
      cases he : p y x with
      | false => rfl
      | true => exact False.elim (ht (List.any_eq_true.mpr ⟨y, hy, he⟩))
  have he : l.countP (fun x => ys.any (fun y => p y x)) = l.length := List.countP_eq_length.mpr hall
  omega

-- Formal greedy independent-transversal lemma: each list of candidates
-- belongs to a distinct unique-anchor group. The threshold is (d-1)q.
theorem greedy_transversal (sym : ∀ u v, adj u v = adj v u)
    (vertices : List V) (complete : ∀ v : V, v ∈ vertices) (q : Nat)
    (bound : ∀ t : List V, Maximum adj t → defect adj vertices t ≤ q)
    {s : List V} (hs : Maximum adj s) (anchors : List V) (M : V → List V)
    (hnodup : anchors.Nodup)
    (hmnd : ∀ a ∈ anchors, (M a).Nodup)
    (hgood : ∀ a ∈ anchors, ∀ v ∈ M a, Good adj s a v)
    (hsize : ∀ a ∈ anchors, (anchors.length - 1) * q < (M a).length) :
    ∃ reps : List V, Independent adj reps ∧ reps.length = anchors.length ∧
      ∀ v ∈ reps, ∃ a ∈ anchors, v ∈ M a := by
  induction anchors with
  | nil =>
    refine ⟨[], ?_, rfl, ?_⟩ <;> simp [Independent]
  | cons a tail ih =>
    have hnd := List.nodup_cons.mp hnodup
    have htail : ∀ b ∈ tail, (tail.length - 1) * q < (M b).length := by
      intro b hb
      have h1 := hsize b (by simp [hb])
      have h2 : (tail.length - 1) * q ≤ tail.length * q :=
        Nat.mul_le_mul_right q (Nat.sub_le _ _)
      simp only [List.length_cons, Nat.add_sub_cancel] at h1
      omega
    obtain ⟨ys, hyi, hylen, hymem⟩ := ih hnd.2
      (fun b hb => hmnd b (by simp [hb]))
      (fun b hb => hgood b (by simp [hb])) htail
    have hblocks : ∀ y ∈ ys, (M a).countP (adj y) ≤ q := by
      intro y hy
      obtain ⟨b, hb, hyb⟩ := hymem y hy
      have hgb := hgood b (by simp [hb]) y hyb
      have hab : a ≠ b := by
        intro he
        exact hnd.1 (he ▸ hb)
      have hw := cross_bound adj sym vertices complete q bound hs hgb
        ((M a).filter (adj y)) ((hmnd a (by simp)).filter _) (by
          intro x hx
          have hf := List.mem_filter.mp hx
          exact ⟨a, hab, hgood a (by simp) x hf.1, hf.2⟩)
      simpa [List.countP_eq_length_filter] using hw
    have hbig : ys.length * q < (M a).length := by
      rw [hylen]
      simpa using hsize a (by simp)
    obtain ⟨x, hx, havoid⟩ := exists_unblocked (M a) ys adj q hblocks hbig
    have hxgood := hgood a (by simp) x hx
    have hxnew : x ∉ ys := by
      intro hxy
      obtain ⟨b, hb, hxb⟩ := hymem x hxy
      have he := good_unique adj hxgood (hgood b (by simp [hb]) x hxb)
      exact hnd.1 (he ▸ hb)
    refine ⟨x :: ys, independent_cons adj sym hyi hxnew (fun y hy => by rw [sym]; exact havoid y hy), ?_, ?_⟩
    · simp [hylen]
    · intro v hv
      simp only [List.mem_cons] at hv
      rcases hv with rfl | hv
      · exact ⟨a, by simp, hx⟩
      · obtain ⟨b, hb, hvm⟩ := hymem v hv
        exact ⟨b, by simp [hb], hvm⟩

omit [DecidableEq V] in
theorem independent_append (sym : ∀ u v, adj u v = adj v u)
    {x y : List V} (hx : Independent adj x) (hy : Independent adj y)
    (hdis : ∀ u ∈ x, u ∉ y) (hcross : ∀ u ∈ x, ∀ v ∈ y, adj u v = false) :
    Independent adj (x ++ y) := by
  induction x with
  | nil => simpa using hy
  | cons a xs ih =>
    have hxi : Independent adj xs := by
      refine ⟨(List.nodup_cons.mp hx.1).2, ?_⟩
      intro u hu v hv hne
      exact hx.2 u (by simp [hu]) v (by simp [hv]) hne
    have hrest := ih hxi (fun u hu => hdis u (by simp [hu]))
      (fun u hu => hcross u (by simp [hu]))
    apply independent_cons adj sym hrest
    · intro ha
      rcases List.mem_append.mp ha with ha | ha
      · exact (List.nodup_cons.mp hx.1).1 ha
      · exact hdis a (by simp) ha
    · intro v hv
      rcases List.mem_append.mp hv with hv | hv
      · exact hx.2 a (by simp) v (by simp [hv]) (fun he => (List.nodup_cons.mp hx.1).1 (he ▸ hv))
      · exact hcross a (by simp) v hv

theorem filter_complement_length {α : Type} (l : List α) (p : α → Bool) :
    (l.filter p).length + (l.filter fun a => !p a).length = l.length := by
  induction l with
  | nil => simp
  | cons a as ih =>
    cases hp : p a <;> simp [hp] <;> omega

-- A unique neighbor has degree one into S.
theorem good_degree {s : List V} {a v : V} (hs : s.Nodup) (hg : Good adj s a v) :
    degreeIn adj s v = 1 := by
  have hcon : s.filter (adj v) = s.filter (fun u => decide (u = a)) := by
    apply List.filter_congr
    intro u hu
    by_cases he : u = a
    · subst u; simp [hg.2.2.1]
    · simp [hg.2.2.2 u hu he, he]
  have hlen := filter_complement_length s (fun u => decide (u = a))
  have hneg : s.filter (fun u => !decide (u = a)) = s.filter (fun u => decide (u ≠ a)) := by
    congr 1
  have h1 := filter_neq_length hs hg.2.1
  rw [hneg] at hlen
  unfold degreeIn
  rw [List.countP_eq_length_filter, hcon]
  omega

noncomputable def missingList (vertices s : List V) (a b : V) : List V := by
  classical
  exact vertices.filter fun v => decide (Good adj s a v ∧ adj b v = false)

omit [DecidableEq V] in
theorem mem_missingList {vertices s : List V} {a b v : V} :
    v ∈ missingList adj vertices s a b ↔
      v ∈ vertices ∧ Good adj s a v ∧ adj b v = false := by
  classical
  simp [missingList, List.mem_filter]

omit [DecidableEq V] in
theorem missingList_nodup {vertices s : List V} {a b : V} (h : vertices.Nodup) :
    (missingList adj vertices s a b).Nodup := by
  unfold missingList
  exact h.filter _

-- Core assignment theorem, with the same numerical threshold as the manuscript.
theorem assignment_bound (sym : ∀ u v, adj u v = adj v u)
    (vertices : List V) (complete : ∀ v : V, v ∈ vertices) (vnd : vertices.Nodup) (q : Nat)
    (bound : ∀ t : List V, Maximum adj t → defect adj vertices t ≤ q)
    {s : List V} (hs : Maximum adj s) (b : V) (hb : b ∉ s)
    (hd : 2 ≤ degreeIn adj s b) :
    ∃ a ∈ s, adj b a = true ∧
      (missingList adj vertices s a b).length ≤ (degreeIn adj s b - 1) * q := by
  apply Classical.byContradiction
  intro hno
  let anchors := s.filter (adj b)
  let M := fun a => missingList adj vertices s a b
  have haLen : anchors.length = degreeIn adj s b := by
    simp [anchors, degreeIn, List.countP_eq_length_filter]
  have hsize : ∀ a ∈ anchors, (anchors.length - 1) * q < (M a).length := by
    intro a ha
    have hf := List.mem_filter.mp ha
    have hn : ¬ (M a).length ≤ (degreeIn adj s b - 1) * q := by
      intro hle
      exact hno ⟨a, hf.1, hf.2, hle⟩
    rw [haLen]
    omega
  obtain ⟨ys, hyi, hylen, hymem⟩ := greedy_transversal adj sym vertices complete q bound hs
    anchors M (hs.1.1.filter _) (fun _ _ => missingList_nodup adj vnd)
    (fun a _ v hv => (mem_missingList adj |>.mp hv).2.1) hsize
  let keep := s.filter (fun a => !adj b a)
  have hki : Independent adj keep := independent_filter adj hs.1 _
  have hdis : ∀ y ∈ ys, y ∉ keep := by
    intro y hy hyk
    obtain ⟨a, _, hya⟩ := hymem y hy
    exact (mem_missingList adj |>.mp hya).2.1.1 (List.mem_filter.mp hyk).1
  have hcross : ∀ y ∈ ys, ∀ u ∈ keep, adj y u = false := by
    intro y hy u hu
    obtain ⟨a, ha, hya⟩ := hymem y hy
    have hg := (mem_missingList adj |>.mp hya).2.1
    have hau : adj b a = true := (List.mem_filter.mp ha).2
    have huf := List.mem_filter.mp hu
    have hne : u ≠ a := by
      intro he; subst u; simp [hau] at huf
    exact hg.2.2.2 u huf.1 hne
  have hboth := independent_append adj sym hyi hki hdis hcross
  have hbnew : b ∉ ys ++ keep := by
    intro hm
    rcases List.mem_append.mp hm with hy | hk
    · obtain ⟨a, _, hya⟩ := hymem b hy
      have h1 := good_degree adj hs.1.1 (mem_missingList adj |>.mp hya).2.1
      omega
    · exact hb (List.mem_filter.mp hk).1
  have hbadj : ∀ v ∈ ys ++ keep, adj b v = false := by
    intro v hv
    rcases List.mem_append.mp hv with hy | hk
    · obtain ⟨a, _, hva⟩ := hymem v hy
      exact (mem_missingList adj |>.mp hva).2.2
    · have h := (List.mem_filter.mp hk).2
      simpa using h
  have hbig := independent_cons adj sym hboth hbnew hbadj
  have hlen := filter_complement_length s (adj b)
  have hmax := hs.2 _ hbig
  simp only [List.length_cons, List.length_append] at hmax
  change anchors.length + keep.length = s.length at hlen
  omega

-- Every vertex outside a maximum independent set has a neighbor in it.
omit [DecidableEq V] in
theorem exists_neighbor (sym : ∀ u v, adj u v = adj v u)
    {s : List V} (hs : Maximum adj s) {v : V} (hv : v ∉ s) :
    ∃ a ∈ s, adj v a = true := by
  apply Classical.byContradiction
  intro hno
  have hnon : ∀ a ∈ s, adj v a = false := by
    intro a ha
    cases h : adj v a with
    | false => rfl
    | true => exact False.elim (hno ⟨a, ha, h⟩)
  have hbig := independent_cons adj sym hs.1 hv hnon
  have hmax := hs.2 _ hbig
  simp at hmax
  omega

omit [DecidableEq V] in
theorem inside_degree_zero (loopless : ∀ u, adj u u = false)
    {s : List V} (hs : Independent adj s) {v : V} (hv : v ∈ s) :
    degreeIn adj s v = 0 := by
  unfold degreeIn
  apply List.countP_eq_zero.mpr
  intro a ha
  by_cases h : v = a
  · subst a; simp [loopless]
  · simp [hs.2 v hv a ha h]

omit [DecidableEq V] in
theorem good_of_degree_one {s : List V} {a v : V}
    (hv : v ∉ s) (ha : a ∈ s) (hadj : adj v a = true)
    (hdeg : degreeIn adj s v = 1) : Good adj s a v := by
  refine ⟨hv, ha, hadj, ?_⟩
  intro u hu hne
  cases huadj : adj v u with
  | false => rfl
  | true =>
    have h := degree_at_least_two adj hne hu ha huadj hadj
    omega

theorem good_clique (sym : ∀ u v, adj u v = adj v u)
    {s : List V} (hs : Maximum adj s) {a u v : V}
    (hu : Good adj s a u) (hv : Good adj s a v) (hne : u ≠ v) : adj u v = true := by
  cases h : adj u v with
  | true => rfl
  | false =>
    let keep := s.filter (fun x => decide (x ≠ a))
    have hi : Independent adj keep := independent_filter adj hs.1 _
    have hvnot : v ∉ keep := fun hmem => hv.1 (List.mem_filter.mp hmem).1
    have huadj : ∀ x ∈ keep, adj u x = false := by
      intro x hx
      exact hu.2.2.2 x (List.mem_filter.mp hx).1 (by simpa using (List.mem_filter.mp hx).2)
    have hvadj : ∀ x ∈ keep, adj v x = false := by
      intro x hx
      exact hv.2.2.2 x (List.mem_filter.mp hx).1 (by simpa using (List.mem_filter.mp hx).2)
    have hvi := independent_cons adj sym hi hvnot hvadj
    have hunot : u ∉ v :: keep := by
      intro hm
      rcases List.mem_cons.mp hm with he | hm
      · exact hne he
      · exact hu.1 (List.mem_filter.mp hm).1
    have hbig := independent_cons adj sym hvi hunot (by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact h
      · exact huadj x hx)
    have hmax := hs.2 _ hbig
    have hlen := filter_neq_length hs.1.1 hu.2.1
    change keep.length + 1 = s.length at hlen
    simp only [List.length_cons] at hmax
    omega

-- The output assignment has exactly the vertex-anchor properties required
-- to form the r disjoint nonempty parts of the completed graph.
def ValidAssignment (vertices s : List V) (q : Nat) (f : V → V) : Prop :=
  ∀ v : V, f v ∈ s ∧ (v ∈ s → f v = v) ∧
    (v ∉ s → adj v (f v) = true) ∧
    (v ∉ s → degreeIn adj s v = 1 → Good adj s (f v) v) ∧
    (2 ≤ degreeIn adj s v →
      (missingList adj vertices s (f v) v).length ≤ (degreeIn adj s v - 1) * q)

theorem exists_assignment (sym : ∀ u v, adj u v = adj v u)
    (loopless : ∀ u, adj u u = false)
    (vertices : List V) (complete : ∀ v : V, v ∈ vertices) (vnd : vertices.Nodup) (q : Nat)
    (bound : ∀ t : List V, Maximum adj t → defect adj vertices t ≤ q)
    {s : List V} (hs : Maximum adj s) :
    ∃ f : V → V, ValidAssignment adj vertices s q f := by
  classical
  have h : ∀ v : V, ∃ a : V, a ∈ s ∧ (v ∈ s → a = v) ∧
      (v ∉ s → adj v a = true) ∧
      (v ∉ s → degreeIn adj s v = 1 → Good adj s a v) ∧
      (2 ≤ degreeIn adj s v → (missingList adj vertices s a v).length ≤ (degreeIn adj s v - 1) * q) := by
    intro v
    by_cases hv : v ∈ s
    · refine ⟨v, hv, fun _ => rfl, ?_, ?_, ?_⟩
      · intro hh; exact False.elim (hh hv)
      · intro hh; exact False.elim (hh hv)
      · intro hd
        have hz := inside_degree_zero adj loopless hs.1 hv
        omega
    · by_cases hd : 2 ≤ degreeIn adj s v
      · obtain ⟨a, ha, hva, hm⟩ := assignment_bound adj sym vertices complete vnd q bound hs v hv hd
        refine ⟨a, ha, fun hh => False.elim (hv hh), fun _ => hva, ?_, fun _ => hm⟩
        intro _ hdeg
        omega
      · obtain ⟨a, ha, hva⟩ := exists_neighbor adj sym hs hv
        refine ⟨a, ha, fun hh => False.elim (hv hh), fun _ => hva, ?_, ?_⟩
        · intro _ he; exact good_of_degree_one adj hv ha hva he
        · intro he; exact False.elim (hd he)
  exact ⟨fun v => Classical.choose (h v), fun v => Classical.choose_spec (h v)⟩

-- Non-exceptional vertices assigned to the same anchor already form a clique.
theorem same_anchor_good (sym : ∀ u v, adj u v = adj v u)
    {vertices s : List V} {q : Nat} {f : V → V}
    (hs : Maximum adj s) (hf : ValidAssignment adj vertices s q f)
    {u v : V} (hne : u ≠ v) (he : f u = f v)
    (hu : degreeIn adj s u < 2) (hv : degreeIn adj s v < 2) :
    adj u v = true := by
  by_cases hus : u ∈ s
  · have hfu := (hf u).2.1 hus
    by_cases hvs : v ∈ s
    · have hfv := (hf v).2.1 hvs
      exact False.elim (hne (hfu ▸ hfv ▸ he))
    · have hva := (hf v).2.2.1 hvs
      rw [sym]
      rw [← he, hfu] at hva
      exact hva
  · by_cases hvs : v ∈ s
    · have hfv := (hf v).2.1 hvs
      have hua := (hf u).2.2.1 hus
      rwa [he, hfv] at hua
    · have hdu : degreeIn adj s u = 1 := by
        have hpos : 0 < degreeIn adj s u := by
          unfold degreeIn
          apply List.countP_pos_iff.mpr
          exact ⟨f u, (hf u).1, (hf u).2.2.1 hus⟩
        omega
      have hdv : degreeIn adj s v = 1 := by
        have hpos : 0 < degreeIn adj s v := by
          unfold degreeIn
          apply List.countP_pos_iff.mpr
          exact ⟨f v, (hf v).1, (hf v).2.2.1 hvs⟩
        omega
      have hgu := (hf u).2.2.2.1 hus hdu
      have hgv := (hf v).2.2.2.1 hvs hdv
      rw [← he] at hgv
      exact good_clique adj sym hs hgu hgv hne

#print axioms assignment_bound
#print axioms exists_assignment
#print axioms same_anchor_good

-- Cost is the number of unordered missing within-part pairs in an enumeration.
def pairCost (p : V → V → Bool) : List V → Nat
  | [] => 0
  | x :: xs => xs.countP (p x) + pairCost p xs

def triangular : Nat → Nat
  | 0 => 0
  | n+1 => n + triangular n

omit [DecidableEq V] in
theorem pairCost_le (p : V → V → Bool) (xs : List V) :
    pairCost p xs ≤ triangular xs.length := by
  induction xs with
  | nil => simp [pairCost, triangular]
  | cons x xs ih =>
    simp only [pairCost, List.length_cons, triangular]
    have h := List.countP_le_length (p := p x) (l := xs)
    omega

theorem triangular_double (n : Nat) : 2 * triangular n = n * (n - 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      simp only [triangular, Nat.add_sub_cancel] at ih ⊢
      have h : (n+1+1)*(n+1) = (n+1)*n + 2*(n+1) := by
        simp only [Nat.add_mul, Nat.mul_add]; omega
      omega

omit [DecidableEq V] in
theorem triangular_mono {m n : Nat} (h : m ≤ n) : triangular m ≤ triangular n := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact Nat.le_refl _
  | succ n ih =>
    by_cases he : m = n+1
    · subst m; exact Nat.le_refl _
    · have hmn : m ≤ n := by omega
      have hh := ih hmn
      simp only [triangular]; omega

omit [DecidableEq V] in
theorem pairCost_append (p : V → V → Bool) (xs ys : List V) :
    pairCost p (xs ++ ys) = pairCost p xs + pairCost p ys + (xs.map fun x => ys.countP (p x)).sum := by
  induction xs with
  | nil => simp [pairCost]
  | cons x xs ih =>
    simp only [List.cons_append, pairCost, List.countP_append, List.map_cons, List.sum_cons, ih]
    omega

omit [DecidableEq V] in
theorem pairCost_zero (p : V → V → Bool) {xs : List V} (hn : xs.Nodup)
    (hz : ∀ x ∈ xs, ∀ y ∈ xs, x ≠ y → p x y = false) : pairCost p xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hn' := List.nodup_cons.mp hn
    have h1 : xs.countP (p x) = 0 := by
      apply List.countP_eq_zero.mpr
      intro y hy
      have hne : x ≠ y := by intro he; subst y; exact hn'.1 hy
      simp [hz x (by simp) y (by simp [hy]) hne]
    have h2 := ih hn'.2 (fun u hu v hv hne => hz u (by simp [hu]) v (by simp [hv]) hne)
    simp [pairCost, h1, h2]

def missingPair (f : V → V) (u v : V) : Bool := decide (f u = f v) && !adj u v

def badVertices (vertices s : List V) : List V := vertices.filter fun v => decide (2 ≤ degreeIn adj s v)
def goodVertices (vertices s : List V) : List V := vertices.filter fun v => decide (degreeIn adj s v < 2)

theorem bad_good_cross_bound (loopless : ∀ u, adj u u = false) {vertices s : List V} {q : Nat} {f : V → V}
    (hs : Maximum adj s) (hf : ValidAssignment adj vertices s q f)
    (vnd : vertices.Nodup) (b : V) (hb : 2 ≤ degreeIn adj s b) :
    (goodVertices adj vertices s).countP (missingPair adj f b) ≤ (degreeIn adj s b - 1)*q := by
  rw [List.countP_eq_length_filter]
  apply Nat.le_trans _ ((hf b).2.2.2.2 hb)
  have hnd : ((goodVertices adj vertices s).filter (missingPair adj f b)).Nodup := (vnd.filter _).filter _
  apply hnd.length_le_of_subset
  intro v hv
  have hv1 := List.mem_filter.mp hv
  have hv2 := List.mem_filter.mp hv1.1
  have hv3 : degreeIn adj s v < 2 := by simpa using hv2.2
  have hp : f b = f v ∧ adj b v = false := by simpa [missingPair] using hv1.2
  apply (mem_missingList adj).mpr
  refine ⟨hv2.1, ?_, hp.2⟩
  by_cases hvs : v ∈ s
  · have he := (hf v).2.1 hvs
    have hbnot : b ∉ s := by
      intro hbs
      have hz := inside_degree_zero adj loopless hs.1 hbs
      omega
    have ha := (hf b).2.2.1 hbnot
    rw [hp.1, he] at ha
    rw [hp.2] at ha
    contradiction
  · have hdv : degreeIn adj s v = 1 := by
      have hpos : 0 < degreeIn adj s v := by
        unfold degreeIn
        apply List.countP_pos_iff.mpr
        exact ⟨f v, (hf v).1, (hf v).2.2.1 hvs⟩
      omega
    rw [hp.1]
    exact (hf v).2.2.2.1 hvs hdv

omit [DecidableEq V] in
theorem sum_map_filter_le {α : Type} (l : List α) (p : α → Bool) (f : α → Nat) :
    ((l.filter p).map f).sum ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    cases hx : p x <;> simp [hx] <;> omega

omit [DecidableEq V] in
theorem sum_map_mul {α : Type} (l : List α) (f : α → Nat) (q : Nat) :
    (l.map fun x => f x * q).sum = (l.map f).sum * q := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul]

-- The reordered enumeration lists every bad vertex first and every good
-- vertex last. Its unordered missing-pair count is the addition cost.
theorem uniform_completion (sym : ∀ u v, adj u v = adj v u)
    (loopless : ∀ u, adj u u = false)
    (vertices : List V) (complete : ∀ v : V, v ∈ vertices) (vnd : vertices.Nodup)
    (q : Nat) (bound : ∀ t : List V, Maximum adj t → defect adj vertices t ≤ q)
    {s : List V} (hs : Maximum adj s) :
    ∃ f : V → V,
      ValidAssignment adj vertices s q f ∧
      pairCost (missingPair adj f) (badVertices adj vertices s ++ goodVertices adj vertices s)
        ≤ q*q + triangular q := by
  obtain ⟨f, hf⟩ := exists_assignment adj sym loopless vertices complete vnd q bound hs
  refine ⟨f, hf, ?_⟩
  let B := badVertices adj vertices s
  let A := goodVertices adj vertices s
  have hBnd : B.Nodup := vnd.filter _
  have hAnd : A.Nodup := vnd.filter _
  have hBmem : ∀ b ∈ B, 2 ≤ degreeIn adj s b := by
    intro b hb
    exact of_decide_eq_true (List.mem_filter.mp hb).2
  have hAmem : ∀ a ∈ A, degreeIn adj s a < 2 := by
    intro a ha
    exact of_decide_eq_true (List.mem_filter.mp ha).2
  have hBlen := length_le_defect adj vertices s B complete hBnd hBmem
  have hd := bound s hs
  have hBcost := pairCost_le (missingPair adj f) B
  have hBtri := triangular_mono (Nat.le_trans hBlen hd)
  have hAzero : pairCost (missingPair adj f) A = 0 := by
    apply pairCost_zero _ hAnd
    intro u hu v hv hne
    by_cases he : f u = f v
    · simp [missingPair, he, same_anchor_good adj sym hs hf hne he (hAmem u hu) (hAmem v hv)]
    · simp [missingPair, he]
  have hcross := sum_map_mono B (fun b => A.countP (missingPair adj f b))
      (fun b => (degreeIn adj s b - 1)*q)
      (fun b hb => bad_good_cross_bound adj loopless hs hf vnd b (hBmem b hb))
  rw [sum_map_mul] at hcross
  have hsum : (B.map fun b => degreeIn adj s b - 1).sum ≤ defect adj vertices s := by
    exact sum_map_filter_le vertices _ _
  have hmul : (B.map fun b => degreeIn adj s b - 1).sum * q ≤ q*q :=
    Nat.mul_le_mul_right q (Nat.le_trans hsum hd)
  change pairCost (missingPair adj f) (B ++ A) ≤ _
  rw [pairCost_append, hAzero]
  omega

#print axioms uniform_completion
#print axioms triangular_double

end UniformStability
