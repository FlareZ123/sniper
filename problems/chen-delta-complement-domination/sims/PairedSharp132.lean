
import Std
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace PairedSharp132

variable {V : Type} [DecidableEq V]
abbrev Adj (V : Type) := V → V → Bool
abbrev Edge (V : Type) := V × V

def ends : List (Edge V) → List V
  | [] => []
  | (a,b)::es => a :: b :: ends es

def Symmetric (adj : Adj V) : Prop := ∀ a b, adj a b = adj b a

def Valid (xs : List V) (adj : Adj V) (e : Edge V) : Prop :=
  e.1 ∈ xs ∧ e.2 ∈ xs ∧ e.1 ≠ e.2 ∧ adj e.1 e.2 = true

def ValidFamily (xs : List V) (adj : Adj V) (es : List (Edge V)) : Prop :=
  ∀ e ∈ es, Valid xs adj e

def Covered (adj : Adj V) (es : List (Edge V)) (v : V) : Prop :=
  ∃ w ∈ ends es, v = w ∨ adj v w = true

def Dominates (xs : List V) (adj : Adj V) (es : List (Edge V)) : Prop :=
  ∀ v ∈ xs, Covered adj es v

def Matching (es : List (Edge V)) : Prop := (ends es).Nodup

theorem mem_ends_cons (a b v : V) (es : List (Edge V)) :
    v ∈ ends ((a,b)::es) ↔ v = a ∨ v = b ∨ v ∈ ends es := by
  simp [ends]

theorem valid_flip {xs : List V} {adj : Adj V} (hs : Symmetric adj)
    {a b : V} (h : Valid xs adj (a,b)) : Valid xs adj (b,a) := by
  rcases h with ⟨ha,hb,hab,he⟩
  exact ⟨hb,ha,Ne.symm hab, (hs b a).trans he⟩

/-- An overlapping edge can be removed with one endpoint still in the rest. -/
theorem overlapping_edge {xs : List V} {adj : Adj V} (hs : Symmetric adj)
    (es : List (Edge V)) (hv : ValidFamily xs adj es) (hn : ¬ Matching es) :
    ∃ a b rest, rest.length + 1 = es.length ∧
      Valid xs adj (a,b) ∧ ValidFamily xs adj rest ∧
      a ∈ ends rest ∧
      (∀ v, v ∈ ends es ↔ v = a ∨ v = b ∨ v ∈ ends rest) := by
  induction es with
  | nil => simp [Matching, ends] at hn
  | cons e tail ih =>
    rcases e with ⟨x,y⟩
    have hxy : Valid xs adj (x,y) := hv _ (by simp)
    have ht : ValidFamily xs adj tail := by
      intro e he
      exact hv e (by simp [he])
    by_cases hxt : x ∈ ends tail
    · exact ⟨x,y,tail,by simp,hxy,ht,hxt,fun v => mem_ends_cons x y v tail⟩
    by_cases hyt : y ∈ ends tail
    · refine ⟨y,x,tail,by simp,valid_flip hs hxy,ht,hyt,?_⟩
      intro v
      rw [mem_ends_cons]
      grind
    have htail : ¬ Matching tail := by
      intro h
      apply hn
      unfold Matching at *
      simp [ends, List.nodup_cons, hxt,hyt,hxy.2.2.1,h]
    obtain ⟨a,b,rest,hlen,hab,hvalid,ha,hmem⟩ := ih ht htail
    refine ⟨a,b,(x,y)::rest,by simp; omega,hab,?_,?_,?_⟩
    · intro e he
      rcases List.mem_cons.mp he with he | he
      · simpa [he] using hxy
      · exact hvalid e he
    · exact (mem_ends_cons x y a rest).mpr (Or.inr (Or.inr ha))
    · intro v
      rw [mem_ends_cons, mem_ends_cons, hmem]
      grind

theorem filter_len_mono {l : List V} {p q : V → Bool}
    (h : ∀ x ∈ l, p x = true → q x = true) :
    (l.filter p).length ≤ (l.filter q).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hh := h a (by simp)
    have ht := ih (fun x hx hp => h x (by simp [hx]) hp)
    cases hp : p a <;> cases hq : q a <;>
      simp [List.filter_cons,hp,hq] at * <;> omega

theorem filter_len_strict {l : List V} {p q : V → Bool}
    (h : ∀ x ∈ l, p x = true → q x = true)
    {w : V} (hw : w ∈ l) (hpw : p w = false) (hqw : q w = true) :
    (l.filter p).length < (l.filter q).length := by
  induction l with
  | nil => simp at hw
  | cons a l ih =>
    have hh := h a (by simp)
    have ht : ∀ x ∈ l, p x = true → q x = true :=
      fun x hx hp => h x (by simp [hx]) hp
    rcases List.mem_cons.mp hw with rfl | hw
    · have hle := filter_len_mono ht
      simp [List.filter_cons,hpw,hqw]
      omega
    · have hlt := ih ht hw
      cases hp : p a <;> cases hq : q a <;>
        simp [List.filter_cons,hp,hq] at * <;> omega

def missing (xs : List V) (es : List (Edge V)) : Nat :=
  (xs.filter fun v => decide (v ∉ ends es)).length

def measure (xs : List V) (es : List (Edge V)) : Nat :=
  es.length * (xs.length+1) + missing xs es

theorem missing_le (xs : List V) (es : List (Edge V)) :
    missing xs es ≤ xs.length := by
  unfold missing
  exact List.length_filter_le _ _

theorem measure_shorter {xs : List V} {es rest : List (Edge V)}
    (h : rest.length+1 = es.length) : measure xs rest < measure xs es := by
  unfold measure
  rw [← h, Nat.add_mul, Nat.one_mul]
  have hm := missing_le xs rest
  omega

theorem measure_new_endpoint {xs : List V} {es es' : List (Edge V)}
    (hl : es'.length = es.length)
    (hs : ∀ v, v ∈ ends es → v ∈ ends es')
    {z : V} (hz : z ∈ xs) (ho : z ∉ ends es) (hn : z ∈ ends es') :
    measure xs es' < measure xs es := by
  unfold measure
  rw [hl]
  have hm : missing xs es' < missing xs es := by
    unfold missing
    apply filter_len_strict (w := z)
    · intro v _ h
      have h' : v ∉ ends es' := of_decide_eq_true h
      exact decide_eq_true (fun h => h' (hs v h))
    · exact hz
    · simp [hn]
    · simp [ho]
  omega

theorem dominates_mono {xs : List V} {adj : Adj V} {es es' : List (Edge V)}
    (h : Dominates xs adj es)
    (hs : ∀ v, v ∈ ends es → v ∈ ends es') :
    Dominates xs adj es' := by
  intro v hv
  obtain ⟨w,hw,hc⟩ := h v hv
  exact ⟨w,hs w hw,hc⟩

/-- Endpoint-dominating overlapping edge families can be converted to a
dominating matching without increasing edge count. The proof uses a
strictly decreasing finite measure, not an assumed matching theorem. -/
theorem edge_family_to_matching (xs : List V) (adj : Adj V) (hs : Symmetric adj)
    (es : List (Edge V)) (hv : ValidFamily xs adj es)
    (hd : Dominates xs adj es) :
    ∃ ms : List (Edge V), ValidFamily xs adj ms ∧ Matching ms ∧
      Dominates xs adj ms ∧ ms.length ≤ es.length := by
  classical
  have aux : ∀ n : Nat, ∀ es : List (Edge V), measure xs es = n →
      ValidFamily xs adj es → Dominates xs adj es →
      ∃ ms : List (Edge V), ValidFamily xs adj ms ∧ Matching ms ∧
        Dominates xs adj ms ∧ ms.length ≤ es.length := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro es he hv hd
      by_cases hm : Matching es
      · exact ⟨es,hv,hm,hd,Nat.le_refl _⟩
      obtain ⟨a,b,rest,hlen,hab,hr,ha,hmem⟩ := overlapping_edge hs es hv hm
      by_cases hdr : Dominates xs adj rest
      · have hlt : measure xs rest < n := by
          rw [← he]
          exact measure_shorter hlen
        obtain ⟨ms,hv',hm',hd',hsize⟩ := ih _ hlt rest rfl hr hdr
        exact ⟨ms,hv',hm',hd',by omega⟩
      · have hex : ∃ z, z ∈ xs ∧ ¬ Covered adj rest z := by
          apply Classical.byContradiction
          intro h
          apply hdr
          intro z hz
          apply Classical.byContradiction
          intro hn
          exact h ⟨z,hz,hn⟩
        obtain ⟨z,hz,hbad⟩ := hex
        obtain ⟨w,hw,hzw⟩ := hd z hz
        have hwb : w = b := by
          rcases (hmem w).mp hw with h | h | h
          · exact False.elim (hbad ⟨w,h.symm ▸ ha,hzw⟩)
          · exact h
          · exact False.elim (hbad ⟨w,h,hzw⟩)
        subst w
        have hzb : z ≠ b := by
          intro h
          apply hbad
          exact ⟨a,ha,Or.inr (h.symm ▸ ((hs b a).trans hab.2.2.2))⟩
        have hzbad : z ∉ ends es := by
          intro hzmem
          rcases (hmem z).mp hzmem with h | h | h
          · exact hbad ⟨a,ha,Or.inl h⟩
          · exact hzb h
          · exact hbad ⟨z,h,Or.inl rfl⟩
        have hadj : adj z b = true := hzw.resolve_left hzb
        let es' := (b,z)::rest
        have hv' : ValidFamily xs adj es' := by
          intro e hm
          rcases List.mem_cons.mp hm with h | h
          · rw [h]
            exact ⟨hab.2.1,hz,Ne.symm hzb,(hs b z).trans hadj⟩
          · exact hr e h
        have hsub : ∀ v, v ∈ ends es → v ∈ ends es' := by
          intro v hv
          apply (mem_ends_cons b z v rest).mpr
          rcases (hmem v).mp hv with h | h | h
          · exact Or.inr (Or.inr (h.symm ▸ ha))
          · exact Or.inl h
          · exact Or.inr (Or.inr h)
        have hnew : z ∈ ends es' :=
          (mem_ends_cons b z z rest).mpr (Or.inr (Or.inl rfl))
        have hl' : es'.length = es.length := by
          simp [es']; omega
        have hlt : measure xs es' < n := by
          rw [← he]
          exact measure_new_endpoint hl' hsub hz hzbad hnew
        obtain ⟨ms,hv'',hm'',hd'',hsize⟩ :=
          ih _ hlt es' rfl hv' (dominates_mono hd hsub)
        exact ⟨ms,hv'',hm'',hd'',by omega⟩
  exact aux _ es rfl hv hd

#print axioms edge_family_to_matching

/-- Two-color C5 (false is the original cycle, true its complement). -/
def c5Adj (c : Bool) (a b : Fin 5) : Bool :=
  let red := ((a.val+1)%5 == b.val) || ((b.val+1)%5 == a.val)
  if c then (a != b) && !red else red

def vertices5 : List (Fin 5) := List.finRange 5

def maskHas (M : Fin 32) (a : Fin 5) : Bool := M.val.testBit a.val

def IndependentMask (c : Bool) (M : Fin 32) : Prop :=
  ∀ a b : Fin 5, maskHas M a = true → maskHas M b = true →
    a ≠ b → c5Adj c a b = false

instance (c : Bool) (M : Fin 32) : Decidable (IndependentMask c M) := by
  unfold IndependentMask
  infer_instance

instance (xs : List V) (adj : Adj V) (e : Edge V) : Decidable (Valid xs adj e) := by
  unfold Valid
  infer_instance

instance (adj : Adj (Fin 5)) (es : List (Edge (Fin 5))) (v : Fin 5) :
    Decidable (Covered adj es v) := by
  unfold Covered
  infer_instance

instance (xs : List (Fin 5)) (adj : Adj (Fin 5)) (es : List (Edge (Fin 5))) :
    Decidable (ValidFamily xs adj es) := by
  unfold ValidFamily
  infer_instance

instance (xs : List (Fin 5)) (adj : Adj (Fin 5)) (es : List (Edge (Fin 5))) :
    Decidable (Dominates xs adj es) := by
  unfold Dominates
  infer_instance

instance (es : List (Edge V)) : Decidable (Matching es) := by
  unfold Matching
  infer_instance

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
/-- Each vertex has an edge whose endpoint union covers exactly the other four. -/
theorem c5_receiver : ∀ c : Bool, ∀ u : Fin 5,
    ∃ a b : Fin 5, Valid vertices5 (c5Adj c) (a,b) ∧
      (∀ v : Fin 5, v ≠ u → Covered (c5Adj c) [(a,b)] v) ∧
      ¬ Covered (c5Adj c) [(a,b)] u := by
  decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
/-- Delete any specified vertex; the other four are a paired-dominating set. -/
theorem c5_omit : ∀ c : Bool, ∀ o : Fin 5,
    ∃ a b d e : Fin 5,
      ValidFamily vertices5 (c5Adj c) [(a,b),(d,e)] ∧
      Matching [(a,b),(d,e)] ∧
      Dominates vertices5 (c5Adj c) [(a,b),(d,e)] ∧
      (∀ v : Fin 5, v ∈ ends [(a,b),(d,e)] ↔ v ≠ o) := by
  decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
/-- Every independent forced set has at least two allowed omissions. -/
theorem c5_two_omissions : ∀ c : Bool, ∀ M : Fin 32,
    IndependentMask c M →
    ∃ a b : Fin 5, a ≠ b ∧ maskHas M a = false ∧ maskHas M b = false := by
  decide

/-- Two independent forced sets can use distinct omissions. -/
theorem c5_distinct_omissions (A B : Fin 32)
    (hA : IndependentMask false A) (hB : IndependentMask true B) :
    ∃ a b : Fin 5, a ≠ b ∧ maskHas A a = false ∧ maskHas B b = false := by
  obtain ⟨a,_,_,ha,_⟩ := c5_two_omissions false A hA
  obtain ⟨b,d,hbd,hb,hd⟩ := c5_two_omissions true B hB
  by_cases hab : a = b
  · exact ⟨a,d,by simpa [hab] using hbd,ha,hd⟩
  · exact ⟨a,b,hab,ha,hb⟩

/-- A donor has two local two-edge matchings, covers both colors,
contains each forced set, and selects every vertex in at least one color. -/
theorem c5_donor (A B : Fin 32)
    (hA : IndependentMask false A) (hB : IndependentMask true B) :
    ∃ red blue : List (Edge (Fin 5)),
      red.length = 2 ∧ blue.length = 2 ∧
      ValidFamily vertices5 (c5Adj false) red ∧
      ValidFamily vertices5 (c5Adj true) blue ∧
      Matching red ∧ Matching blue ∧
      Dominates vertices5 (c5Adj false) red ∧
      Dominates vertices5 (c5Adj true) blue ∧
      (∀ v, maskHas A v = true → v ∈ ends red) ∧
      (∀ v, maskHas B v = true → v ∈ ends blue) ∧
      (∀ v : Fin 5, v ∈ ends red ∨ v ∈ ends blue) := by
  obtain ⟨a,b,hab,ha,hb⟩ := c5_distinct_omissions A B hA hB
  obtain ⟨r1,r2,r3,r4,hr,hmr,hdr,her⟩ := c5_omit false a
  obtain ⟨b1,b2,b3,b4,hbl,hmb,hdb,heb⟩ := c5_omit true b
  refine ⟨[(r1,r2),(r3,r4)],[(b1,b2),(b3,b4)],rfl,rfl,hr,hbl,hmr,hmb,hdr,hdb,?_,?_,?_⟩
  · intro v hv
    apply (her v).mpr
    intro he
    subst v
    rw [ha] at hv
    contradiction
  · intro v hv
    apply (heb v).mpr
    intro he
    subst v
    rw [hb] at hv
    contradiction
  · intro v
    by_cases h : v = a
    · exact Or.inr ((heb v).mpr (by simpa [h] using hab))
    · exact Or.inl ((her v).mpr h)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem c5_one_edge_not_dom : ∀ c : Bool, ∀ a b : Fin 5,
    Valid vertices5 (c5Adj c) (a,b) → ¬ Dominates vertices5 (c5Adj c) [(a,b)] := by
  decide

/-- Exact ordinary paired-domination edge minimum of C5 in both colors. -/
theorem c5_min_edges (c : Bool) :
    (∃ es : List (Edge (Fin 5)), es.length = 2 ∧
      ValidFamily vertices5 (c5Adj c) es ∧ Matching es ∧
      Dominates vertices5 (c5Adj c) es) ∧
    (∀ es : List (Edge (Fin 5)), ValidFamily vertices5 (c5Adj c) es →
      Dominates vertices5 (c5Adj c) es → 2 ≤ es.length) := by
  constructor
  · obtain ⟨a,b,d,e,hv,hm,hd,_⟩ := c5_omit c 0
    exact ⟨[(a,b),(d,e)],rfl,hv,hm,hd⟩
  · intro es hv hd
    cases es with
    | nil =>
      obtain ⟨w,hw,_⟩ := hd 0 (List.mem_finRange 0)
      simp [ends] at hw
    | cons e tail =>
      cases tail with
      | nil =>
        rcases e with ⟨a,b⟩
        exact False.elim (c5_one_edge_not_dom c a b (hv _ (by simp)) hd)
      | cons f tail =>
        simp

/-- The actual degree labels of c0 isolated-nonsingleton C5 blocks lie
in the interval 2,...,s+2 and are distinct. -/
theorem distinct_cycle_degrees (ds : List Nat) (s : Nat) (hn : ds.Nodup)
    (h : ∀ d ∈ ds, 2 ≤ d ∧ d ≤ s+2) :
    ds.length ≤ s+1 := by
  have hs : ds ⊆ List.range' 2 (s+1) := by
    intro d hd
    obtain ⟨hlo,hhi⟩ := h d hd
    apply List.mem_range'.mpr
    refine ⟨d-2,by omega,?_⟩
    simp
    omega
  have hl := hn.length_le_of_subset hs
  simpa using hl

/-- Counted endpoint costs: each tree receiver pays for one donor;
each paid receiver pays for at most one artificial witness. -/
theorem receiver_accounting (charged donors treeR freeR paidR untreated artificial : Nat)
    (ht : donors ≤ treeR) (ha : artificial ≤ paidR) :
    7*charged+8*donors+6*treeR+6*freeR+6*paidR+8*untreated+artificial
    ≤ 7*(charged+donors+treeR+freeR+paidR+untreated)+untreated := by
  omega

/-- Final fixed-partition and degree-partition budget arithmetic. -/
theorem final_budget (n k s c0 total : Nat)
    (h : total + s ≤ n+2*k+c0) (hc : c0 ≤ s+1) :
    total ≤ n+2*k+1 := by
  omega

#print axioms c5_receiver
#print axioms c5_omit
#print axioms c5_donor
#print axioms c5_min_edges
#print axioms distinct_cycle_degrees
#print axioms receiver_accounting
#print axioms final_budget

end PairedSharp132
