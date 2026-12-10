import Std

namespace WellSplitting16
noncomputable section

abbrev VSet (V : Type) := V → Prop
abbrev Rel (V : Type) := V → V → Prop

def Sub {V : Type} (A B : VSet V) : Prop := ∀ x, A x → B x
def Disj {V : Type} (A B : VSet V) : Prop := ∀ x, A x → B x → False
def Cup {V : Type} (A B : VSet V) : VSet V := fun x => A x ∨ B x
def One {V : Type} (a : V) : VSet V := fun x => x = a
def Del {V : Type} (A : VSet V) (a : V) : VSet V := fun x => A x ∧ x ≠ a
def Swap {V : Type} (A : VSet V) (u v : V) : VSet V := Cup (Del A u) (One v)

def card {V : Type} (U : List V) (A : VSet V) : Nat := by
  classical
  exact U.countP (fun x => decide (A x))

theorem card_mono {V : Type} (U : List V) {A B : VSet V} (h : Sub A B) : card U A ≤ card U B := by
  classical
  unfold card
  apply List.countP_mono_left
  intro x hx ha
  exact decide_eq_true (h x (of_decide_eq_true ha))

theorem card_le_length {V : Type} (U : List V) (A : VSet V) : card U A ≤ U.length := by
  classical
  exact List.countP_le_length

theorem card_congr {V : Type} (U : List V) {A B : VSet V} (h : ∀ x, A x ↔ B x) : card U A = card U B := by
  classical
  unfold card
  apply List.countP_congr
  intro x hx
  simp [h x]

theorem card_union {V : Type} (U : List V) {A B : VSet V} (h : Disj A B) : card U (Cup A B) = card U A + card U B := by
  classical
  induction U with
  | nil => simp [card]
  | cons x xs ih =>
    simp only [card, Cup, List.countP_cons] at ih ⊢
    by_cases ha : A x <;> by_cases hb : B x
    · exact False.elim (h x ha hb)
    · simp [ha, hb]; omega
    · simp [ha, hb]; omega
    · simp [ha, hb]; omega

theorem card_one_of_mem {V : Type} (U : List V) (a : V) (hn : U.Nodup) (ha : a ∈ U) : card U (One a) = 1 := by
  classical
  induction U with
  | nil => simp at ha
  | cons x xs ih =>
    have hnx := List.nodup_cons.mp hn
    simp only [List.mem_cons] at ha
    by_cases hx : x = a
    · subst x
      have hzero : card xs (One a) = 0 := by
        unfold card
        apply List.countP_eq_zero.mpr
        intro y hy
        intro htrue
        have e : y = a := of_decide_eq_true htrue
        exact hnx.1 (e ▸ hy)
      simp only [card, One, List.countP_cons] at hzero ⊢
      simp only [decide_true, ite_true, hzero]
    · have hax : a ∈ xs := ha.resolve_left (Ne.symm hx)
      have h := ih hnx.2 hax
      simp only [card, One, List.countP_cons] at h ⊢
      simp [hx, h]

theorem card_del {V : Type} (U : List V) (hn : U.Nodup) (hU : ∀ x, x ∈ U) {B : VSet V} {u : V} (hu : B u) : card U (Del B u) + 1 = card U B := by
  classical
  have hdis : Disj (Del B u) (One u) := by
    intro x h1 h2
    exact h1.2 h2
  have heq : ∀ x, Cup (Del B u) (One u) x ↔ B x := by
    intro x
    unfold Cup Del One
    by_cases he : x = u
    · subst x; simp [hu]
    · simp [he]
  rw [← card_one_of_mem U u hn (hU u), ← card_union U hdis, card_congr U heq]

theorem card_swap {V : Type} (U : List V) (hn : U.Nodup) (hU : ∀ x, x ∈ U) {B : VSet V} {u v : V} (hu : B u) (hv : ¬ B v) : card U (Swap B u v) = card U B := by
  have hd : Disj (Del B u) (One v) := by
    intro x hx hy
    exact hv (hy ▸ hx.1)
  unfold Swap
  rw [card_union U hd, card_one_of_mem U v hn (hU v), card_del U hn hU hu]

-- A connected nonempty set is one admitting an edge across every nontrivial cut.
-- This is the ordinary finite-graph connectivity definition in cut form.
def Conn {V : Type} (G : Rel V) (C : VSet V) : Prop :=
  (∃ x, C x) ∧ ∀ P : VSet V, (∃ x, C x ∧ P x) → (∃ y, C y ∧ ¬ P y) →
    ∃ x y, C x ∧ C y ∧ P x ∧ ¬ P y ∧ G x y

def Symm {V : Type} (G : Rel V) : Prop := ∀ x y, G x y → G y x

-- A PSD fort is a connected nonempty set lacking any external vertex with
-- exactly one neighbor in it. Thus PSD forcing means hitting every PSD fort.
def PSD {V : Type} (G : Rel V) (B : VSet V) : Prop :=
  ∀ C, Conn G C → Disj B C → ∃ u v, ¬ C u ∧ C v ∧ G u v ∧
    (∀ w, C w → G u w → w = v)

def ClosedOff {V : Type} (G : Rel V) (B C : VSet V) : Prop :=
  ∀ x y, C x → ¬ C y → G x y → B y

def Bound {V : Type} (U : List V) (G : Rel V) (B : VSet V) (m : Nat) : Prop :=
  ∀ C, Conn G C → Disj B C → card U C ≤ m

theorem conn_add {V : Type} {G : Rel V} (hs : Symm G) {C : VSet V} (hc : Conn G C) {x y : V} (hx : C x) (hxy : G x y) : Conn G (Cup C (One y)) := by
  classical
  refine ⟨⟨x, Or.inl hx⟩, ?_⟩
  intro P hp hnp
  by_cases h1 : ∃ z, C z ∧ P z
  · by_cases h2 : ∃ z, C z ∧ ¬ P z
    · obtain ⟨a,b,ha,hb,hpa,hpb,he⟩ := hc.2 P h1 h2
      exact ⟨a,b,Or.inl ha,Or.inl hb,hpa,hpb,he⟩
    · have hpx : P x := by
        apply Classical.byContradiction
        intro hn
        exact h2 ⟨x,hx,hn⟩
      obtain ⟨b,hb,hpb⟩ := hnp
      rcases hb with hb | hb
      · exact False.elim (h2 ⟨b,hb,hpb⟩)
      · change b = y at hb
        subst b
        exact ⟨x,y,Or.inl hx,Or.inr rfl,hpx,hpb,hxy⟩
  · have hnpx : ¬ P x := fun h => h1 ⟨x,hx,h⟩
    obtain ⟨a,ha,hpa⟩ := hp
    rcases ha with ha | ha
    · exact False.elim (h1 ⟨a,ha,hpa⟩)
    · change a = y at ha
      subst a
      exact ⟨y,x,Or.inr rfl,Or.inl hx,hpa,hnpx,hs x y hxy⟩

theorem maximal_closed {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) {B C : VSet V} {m : Nat} (hB : Bound U G B m)
    (hc : Conn G C) (hdis : Disj B C) (hm : card U C = m) : ClosedOff G B C := by
  classical
  intro x y hx hy he
  apply Classical.byContradiction
  intro hby
  have hconn := conn_add hs hc hx he
  have hd : Disj B (Cup C (One y)) := by
    intro z hz hcz
    rcases hcz with hcz | hcz
    · exact hdis z hz hcz
    · change z = y at hcz
      subst z; exact hby hz
  have hd2 : Disj C (One y) := by
    intro z hz heq
    change z = y at heq
    subst z; exact hy hz
  have h := hB _ hconn hd
  rw [card_union U hd2, card_one_of_mem U y hn (hU y), hm] at h
  omega

-- A cut with no edges across it cannot split a connected set.
theorem conn_side {V : Type} {G : Rel V} {F C : VSet V} (hf : Conn G F)
    (hcut : ∀ x y, F x → F y → C x → ¬ C y → ¬ G x y) : Sub F C ∨ Disj F C := by
  classical
  by_cases hc : Sub F C
  · exact Or.inl hc
  · right
    intro x hfx hcx
    have hother : ∃ y, F y ∧ ¬ C y := by
      simpa [Sub, Classical.not_forall, Classical.not_imp] using hc
    obtain ⟨a,b,ha,hb,hca,hcb,he⟩ := hf.2 C ⟨x,hfx,hcx⟩ hother
    exact hcut a b ha hb hca hcb he

-- If C is a component of G-B and u has unique neighbor v in C,
-- no connected set avoiding the swapped separator can cross the old cut.
theorem swap_cut {V : Type} {G : Rel V} (hs : Symm G) {B C F : VSet V} {u v : V}
    (hcl : ClosedOff G B C) (_hu : B u) (_hv : C v)
    (huniq : ∀ w, C w → G u w → w = v)
    (hd : Disj (Swap B u v) F) : ∀ x y, F x → F y → C x → ¬ C y → ¬ G x y := by
  intro x y hx hy hcx hcy he
  have hby := hcl x y hcx hcy he
  have hyu : y = u := by
    apply Classical.byContradiction
    intro hne
    exact hd y (Or.inl ⟨hby,hne⟩) hy
  subst y
  have hxv := huniq x hcx (hs x u he)
  subst x
  exact hd v (Or.inr rfl) hx

-- The reverse token slide is a legal force, expressed using the fort condition.
theorem swap_psd {V : Type} {G : Rel V} (hs : Symm G) {B C : VSet V} {u v : V}
    (hB : PSD G B) (hcl : ClosedOff G B C) (hdis : Disj B C) (hu : B u) (hv : C v) (he : G u v)
    (huniq : ∀ w, C w → G u w → w = v) : PSD G (Swap B u v) := by
  classical
  intro F hf hd
  by_cases hfu : F u
  · have hfC : Disj F C := by
      rcases conn_side hf (swap_cut hs hcl hu hv huniq hd) with h | h
      · exact False.elim (hdis u hu (h u hfu))
      · exact h
    refine ⟨v,u,?_,hfu,hs u v he,?_⟩
    · intro hfv
      exact hd v (Or.inr rfl) hfv
    · intro w hw hew
      have hbw := hcl v w hv (hfC w hw) hew
      apply Classical.byContradiction
      intro hne
      exact hd w (Or.inl ⟨hbw,hne⟩) hw
  · apply hB F hf
    intro w hbw hfw
    by_cases hwu : w = u
    · subst w; exact hfu hfw
    · exact hd w (Or.inl ⟨hbw,hwu⟩) hfw


-- A swap from a component larger than half the residual vertices strictly
-- decreases the upper bound on the size of every surviving component.
theorem swap_improves {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) {B C : VSet V} {u v : V} {m k : Nat}
    (hcl : ClosedOff G B C) (hdis : Disj B C) (hu : B u) (hv : C v)
    (huniq : ∀ w, C w → G u w → w = v)
    (hcard : card U B = k) (hm : card U C = m)
    (hbig : (U.length - k + 1)/2 < m) : Bound U G (Swap B u v) (m-1) := by
  classical
  intro F hf hd
  rcases conn_side hf (swap_cut hs hcl hu hv huniq hd) with hsub | hout
  · have hnot : Disj F (One v) := by
      intro w hw he
      change w = v at he
      subst w; exact hd v (Or.inr rfl) hw
    have hsub2 : Sub (Cup F (One v)) C := by
      intro w hw
      rcases hw with hw | hw
      · exact hsub w hw
      · change w = v at hw
        subst w; exact hv
    have h := card_mono U hsub2
    rw [card_union U hnot, card_one_of_mem U v hn (hU v), hm] at h
    omega
  · have hdc : Disj (Del B u) C := fun x hx hy => hdis x hx.1 hy
    have hdf : Disj (Cup (Del B u) C) F := by
      intro w hw hfw
      rcases hw with hw | hw
      · exact hd w (Or.inl hw) hfw
      · exact hout w hfw hw
    have h := card_le_length U (Cup (Cup (Del B u) C) F)
    rw [card_union U hdf, card_union U hdc, hm] at h
    have hdel := card_del U hn hU hu
    rw [hcard] at hdel
    have hk := card_le_length U B
    rw [hcard] at hk
    omega

-- Main statement: preserve the PSD property and the cardinality of the
-- given forcing set, while balancing every connected surviving vertex set.
theorem balanced_psd_aux {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) (k m : Nat) :
    ∀ B : VSet V, PSD G B → card U B = k → Bound U G B m →
      ∃ S : VSet V, PSD G S ∧ card U S = k ∧ Bound U G S ((U.length-k+1)/2) := by
  classical
  induction m with
  | zero =>
    intro B hB hk hbound
    refine ⟨B,hB,hk,?_⟩
    intro C hc hd
    have h := hbound C hc hd
    omega
  | succ m ih =>
    intro B hB hk hbound
    by_cases hsmall : m+1 ≤ (U.length-k+1)/2
    · refine ⟨B,hB,hk,?_⟩
      intro C hc hd
      have h := hbound C hc hd
      omega
    · by_cases hmax : ∃ C : VSet V, Conn G C ∧ Disj B C ∧ card U C = m+1
      · obtain ⟨C,hc,hdis,hm⟩ := hmax
        have hcl := maximal_closed hn hU hs hbound hc hdis hm
        obtain ⟨u,v,hu0,hv,he,huniq⟩ := hB C hc hdis
        have hu : B u := hcl v u hv hu0 (hs u v he)
        have hv0 : ¬ B v := fun h => hdis v h hv
        have hB' := swap_psd hs hB hcl hdis hu hv he huniq
        have hk' : card U (Swap B u v) = k := (card_swap U hn hU hu hv0).trans hk
        have hbig : (U.length-k+1)/2 < m+1 := by omega
        have hb' := swap_improves hn hU hs hcl hdis hu hv huniq hk hm hbig
        exact ih (Swap B u v) hB' hk' (by simpa using hb')
      · apply ih B hB hk
        intro C hc hd
        have h := hbound C hc hd
        have hne : card U C ≠ m+1 := fun e => hmax ⟨C,hc,hd,e⟩
        omega

theorem balanced_psd {V : Type} (U : List V) (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    (G : Rel V) (hs : Symm G) (B : VSet V) (hB : PSD G B) :
    ∃ S : VSet V, PSD G S ∧ card U S = card U B ∧
      Bound U G S ((U.length-card U B+1)/2) := by
  exact balanced_psd_aux hn hU hs (card U B) U.length B hB rfl (fun C _ _ => card_le_length U C)


-- Existence of a largest finite set satisfying a property, provided one exists.
theorem exists_max {V : Type} (U : List V) (P : VSet V → Prop) (hP : ∃ C, P C)
    (m : Nat) (hm : ∀ C, P C → card U C ≤ m) :
    ∃ C, P C ∧ ∀ D, P D → card U D ≤ card U C := by
  classical
  induction m with
  | zero =>
    obtain ⟨C,hC⟩ := hP
    exact ⟨C,hC,fun D hD => Nat.le_trans (hm D hD) (Nat.zero_le _)⟩
  | succ m ih =>
    by_cases h : ∃ C, P C ∧ card U C = m+1
    · obtain ⟨C,hC,hc⟩ := h
      exact ⟨C,hC,fun D hD => hc ▸ hm D hD⟩
    · apply ih
      intro D hD
      have hd := hm D hD
      have hne : card U D ≠ m+1 := fun e => h ⟨D,hD,e⟩
      omega

theorem conn_one {V : Type} (G : Rel V) (v : V) : Conn G (One v) := by
  refine ⟨⟨v,rfl⟩,?_⟩
  intro P hp hnp
  obtain ⟨x,hx,hpx⟩ := hp
  obtain ⟨y,hy,hpy⟩ := hnp
  change x = v at hx
  change y = v at hy
  subst x; subst y
  exact False.elim (hpy hpx)

-- Largest connected white set, hence a connected component of G-B.
theorem component_exists {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) (B : VSet V) (hwhite : ∃ x, ¬ B x) :
    ∃ C, Conn G C ∧ Disj B C ∧ ClosedOff G B C := by
  obtain ⟨v,hv⟩ := hwhite
  have hP : ∃ C : VSet V, Conn G C ∧ Disj B C := by
    refine ⟨One v,conn_one G v,?_⟩
    intro x hbx hcx
    change x = v at hcx
    subst x; exact hv hbx
  obtain ⟨C,hC,hm⟩ := exists_max U (fun C => Conn G C ∧ Disj B C) hP U.length (fun C _ => card_le_length U C)
  exact ⟨C,hC.1,hC.2,maximal_closed hn hU hs (fun D hD hd => hm D ⟨hD,hd⟩) hC.1 hC.2 rfl⟩

-- Positive semidefinite color change rule in its usual component form.
-- A blue u can force v when v is its unique neighbor in a white component C.
inductive Run {V : Type} (G : Rel V) : VSet V → Prop
  | done {B : VSet V} (h : ∀ x, B x) : Run G B
  | step {B C : VSet V} {u v : V} (hC : Conn G C) (hdis : Disj B C)
      (hcl : ClosedOff G B C) (hu : B u) (hv : C v) (he : G u v)
      (huniq : ∀ w, C w → G u w → w = v)
      (tail : Run G (Cup B (One v))) : Run G B

-- A completed chronology hits every connected PSD fort.
theorem run_psd {V : Type} {G : Rel V} {B : VSet V} (hr : Run G B) : PSD G B := by
  classical
  induction hr with
  | done h =>
    intro F hf hd
    obtain ⟨x,hx⟩ := hf.1
    exact False.elim (hd x (h x) hx)
  | @step B C u v hC hdis hcl hu hv he huniq tail ih =>
    intro F hf hd
    by_cases hfv : F v
    · have hsub : Sub F C := by
        have hsides := conn_side hf (C := C) (fun x y hx hy hcx hcy hed => hd y (hcl x y hcx hcy hed) hy)
        rcases hsides with h | h
        · exact h
        · exact False.elim (h v hfv hv)
      exact ⟨u,v,fun h => hd u hu h,hfv,he,fun w hw hwe => huniq w (hsub w hw) hwe⟩
    · apply ih F hf
      intro x hx hfx
      rcases hx with hx | hx
      · exact hd x hx hfx
      · change x = v at hx
        subst x; exact hfv hfx

theorem psd_mono {V : Type} {G : Rel V} {A B : VSet V} (h : PSD G A) (hs : Sub A B) : PSD G B := by
  intro F hf hd
  exact h F hf (fun x ha hx => hd x (hs x ha) hx)

-- Conversely, the fort condition produces a chronological list of PSD forces.
theorem psd_run_aux {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) (m : Nat) :
    ∀ B : VSet V, PSD G B → U.length - card U B ≤ m → Run G B := by
  classical
  induction m with
  | zero =>
    intro B hB hm
    apply Run.done
    intro x
    apply Classical.byContradiction
    intro hx
    have hd : Disj B (One x) := by
      intro w hw he
      change w = x at he
      subst w; exact hx hw
    have h := card_le_length U (Cup B (One x))
    rw [card_union U hd, card_one_of_mem U x hn (hU x)] at h
    omega
  | succ m ih =>
    intro B hB hm
    by_cases hall : ∀ x, B x
    · exact Run.done hall
    · have hwhite : ∃ x, ¬ B x := by simpa [Classical.not_forall] using hall
      obtain ⟨C,hC,hdis,hcl⟩ := component_exists hn hU hs B hwhite
      obtain ⟨u,v,hu0,hv,he,huniq⟩ := hB C hC hdis
      have hu := hcl v u hv hu0 (hs u v he)
      have htail : PSD G (Cup B (One v)) := psd_mono hB (fun _ hx => Or.inl hx)
      have hd : Disj B (One v) := by
        intro w hw heq
        change w = v at heq
        subst w; exact hdis v hw hv
      have hcard : card U (Cup B (One v)) = card U B + 1 := by
        rw [card_union U hd,card_one_of_mem U v hn (hU v)]
      have hbound : U.length-card U (Cup B (One v)) ≤ m := by
        rw [hcard]; omega
      exact Run.step hC hdis hcl hu hv he huniq (ih _ htail hbound)

theorem psd_run {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) {B : VSet V} (hB : PSD G B) : Run G B :=
  psd_run_aux hn hU hs U.length B hB (Nat.sub_le ..)

theorem run_iff_fort {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) (B : VSet V) : Run G B ↔ PSD G B :=
  ⟨run_psd,psd_run hn hU hs⟩

-- Full graph-level result: a successful PSD chronology can be replaced by a
-- successful chronology from a set of the same size, balancing all components.
theorem balanced_forcing_set {V : Type} (U : List V) (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    (G : Rel V) (hs : Symm G) (B : VSet V) (hB : Run G B) :
    ∃ S : VSet V, Run G S ∧ card U S = card U B ∧
      Bound U G S ((U.length-card U B+1)/2) := by
  obtain ⟨S,hS,hcard,hbound⟩ := balanced_psd U hn hU G hs B (run_psd hB)
  exact ⟨S,psd_run hn hU hs hS,hcard,hbound⟩


#print axioms card_union
#print axioms card_swap
#print axioms maximal_closed
#print axioms swap_cut
#print axioms swap_psd
#print axioms swap_improves
#print axioms balanced_psd
#print axioms run_iff_fort
#print axioms balanced_forcing_set

end
end WellSplitting16
