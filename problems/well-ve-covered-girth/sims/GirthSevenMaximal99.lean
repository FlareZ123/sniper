import Std

/-! Independent graph-level formalization of the maximal-tight-family
    argument of A71, Sections 3--5. This is a conditional all-order theorem:
    the hypotheses are the literal consequences of the earlier rotation,
    anticompleteness, active-hole rigidity and neutral-boundary lemmas.
    No graph-size bound or enumeration of graphs is used. -/
namespace GirthSevenMaximal99

abbrev Pos := Fin 7

def sel (h k : Pos) : Prop := (h.val + 2) % 7 = k.val ∨ (h.val + 5) % 7 = k.val

def sep (a b : Pos) : Prop := (a.val + 3) % 7 = b.val ∨ (a.val + 4) % 7 = b.val

instance (h k : Pos) : Decidable (sel h k) := by unfold sel; infer_instance
instance (a b : Pos) : Decidable (sep a b) := by unfold sep; infer_instance

theorem choose_one : ∀ a : Pos, ∃ h : Pos, sel h a := by decide
theorem avoid_one : ∀ a : Pos, ∃ h : Pos, ¬ sel h a := by decide
theorem choose_both : ∀ a b : Pos, sep a b → ∃ h : Pos, sel h a ∧ sel h b := by decide
theorem choose_other : ∀ a b : Pos, a ≠ b → ∃ h : Pos, ¬ sel h a ∧ sel h b := by decide
theorem no_three : ∀ a b c : Pos, sep a b → sep a c → sep b c → False := by decide

theorem select_all (P : Pos → Prop)
    (hp : ∀ a b, P a → P b → a ≠ b → sep a b) : ∃ h, ∀ k, P k → sel h k := by
  classical
  by_cases hex : ∃ a, P a
  · obtain ⟨a, ha⟩ := hex
    by_cases htwo : ∃ b, P b ∧ b ≠ a
    · obtain ⟨b, hb, hba⟩ := htwo
      obtain ⟨h, hsa, hsb⟩ := choose_both a b (hp a b ha hb (Ne.symm hba))
      refine ⟨h, ?_⟩
      intro k hk
      by_cases hka : k = a
      · simpa [hka] using hsa
      by_cases hkb : k = b
      · simpa [hkb] using hsb
      exact False.elim (no_three a b k (hp a b ha hb (Ne.symm hba))
        (hp a k ha hk (Ne.symm hka)) (hp b k hb hk (Ne.symm hkb)))
    · obtain ⟨h, hs⟩ := choose_one a
      refine ⟨h, ?_⟩
      intro k hk
      have he : k = a := by
        by_cases he : k = a
        · exact he
        · exact False.elim (htwo ⟨k, hk, he⟩)
      simpa [he] using hs
  · exact ⟨0, fun k hk => False.elim (hex ⟨k, hk⟩)⟩

theorem avoid_and_select (P : Pos → Prop) (a : Pos) (ha : P a)
    (hp : ∀ u v, P u → P v → u ≠ v → sep u v) :
    ∃ h, ¬sel h a ∧ ∀ k, P k → k ≠ a → sel h k := by
  classical
  by_cases hex : ∃ b, P b ∧ b ≠ a
  · obtain ⟨b, hb, hba⟩ := hex
    obtain ⟨h, hna, hsb⟩ := choose_other a b (Ne.symm hba)
    refine ⟨h, hna, ?_⟩
    intro k hk hka
    by_cases hkb : k = b
    · simpa [hkb] using hsb
    exact False.elim (no_three a b k (hp a b ha hb (Ne.symm hba))
      (hp a k ha hk (Ne.symm hka)) (hp b k hb hk (Ne.symm hkb)))
  · obtain ⟨h, hn⟩ := avoid_one a
    exact ⟨h, hn, fun k hk hka => False.elim (hex ⟨k, hk, hka⟩)⟩

variable {V I : Type} (E : V → V → Prop) (C : I → Pos → V)
variable (R Z0 : V → Prop)

def onCycle (i : I) (v : V) : Prop := ∃ k, v = C i k

def boundary (i : I) (v : V) : Prop := ¬onCycle C i v ∧ ∃ k, E v (C i k)

def chosen (h : I → Pos) (v : V) : Prop := R v ∨ ∃ i k, sel (h i) k ∧ v = C i k

def outsideChosen (h : I → Pos) (i : I) (v : V) : Prop :=
  R v ∨ ∃ j k, j ≠ i ∧ sel (h j) k ∧ v = C j k

def holes (h : I → Pos) (v : V) : Prop := Z0 v ∨ ∃ j, v = C j (h j)

def outsideHoles (h : I → Pos) (i : I) (v : V) : Prop := Z0 v ∨ ∃ j, j ≠ i ∧ v = C j (h j)

def privateLeaf (S : V → Prop) (r p : V) : Prop :=
  S r ∧ ¬S p ∧ E p r ∧ ∀ s, S s → E p s → s = r

def kPrivate (h : I → Pos) (i : I) (r p : V) : Prop :=
  ¬onCycle C i p ∧ privateLeaf E (outsideChosen C R h i) r p

def marked (h : I → Pos) (i : I) (p : V) : Prop :=
  ∃ z, outsideHoles C Z0 h i z ∧ E p z

def contact (r : V) (j : I) (k : Pos) : Prop := ∃ p, E r p ∧ E p (C j k)

/-- The prior analytic lemmas in graph language. Each field is a property of
    the actual graph/cycle/selection sets, not a proof of the desired conclusion.
    `activeTight` uses a family of maximum possible size after W=empty,
    so the only holes incident to private leaves are its current cycle holes. -/
structure Conditions : Prop where
  symmetric : ∀ u v, E u v → E v u
  rNoEdge : ∀ r j k, R r → ¬E r (C j k)
  zDisjoint : ∀ z j, Z0 z → ¬onCycle C j z
  rDisjoint : ∀ r j, R r → ¬onCycle C j r
  cyclesDisjoint : ∀ i j, i ≠ j → ∀ u, onCycle C i u → ¬onCycle C j u
  cyclesAnticomplete : ∀ i j, i ≠ j → ∀ k l, ¬E (C i k) (C j l)
  externalUnique : ∀ p j, ¬onCycle C j p → ∀ a b, E p (C j a) → E p (C j b) → a = b
  contactsSeparate : ∀ r j a b, R r → contact E C r j a → contact E C r j b → a ≠ b → sep a b
  contactsInject : ∀ r j k p q, R r → E r p → E r q → E p (C j k) → E q (C j k) → p = q
  boundaryCovered : ∀ h i b, boundary E C i b → ∃ r, outsideChosen C R h i r ∧ E b r
  activeTight : ∀ h r p z, privateLeaf E (chosen C R h) r p → holes C Z0 h z → E p z → ∃ j, z = C j (h j)
  noUsable : ∀ h i r b, boundary E C i b → kPrivate E C R h i r b →
    ∃ p, p ≠ b ∧ kPrivate E C R h i r p ∧ marked E C Z0 h i p
  neutralCoverage : ∀ h i b r s, boundary E C i b → outsideChosen C R h i r → E b r →
    outsideChosen C R h i s → E b s → r ≠ s →
    ∃ u p, outsideChosen C R h i u ∧ E b u ∧ kPrivate E C R h i u p ∧ marked E C Z0 h i p

variable {E C R Z0}

theorem boundary_external (H : Conditions E C R Z0) {i b} (hb : boundary E C i b) :
    ∀ j, ¬onCycle C j b := by
  intro j hj
  by_cases he : j = i
  · subst j; exact hb.1 hj
  · obtain ⟨k, hk⟩ := hb.2
    obtain ⟨l, hl⟩ := hj
    subst b
    exact H.cyclesAnticomplete j i he l k hk

theorem boundary_not_r (H : Conditions E C R Z0) {i b} (hb : boundary E C i b) : ¬R b := by
  intro hr
  obtain ⟨k, hk⟩ := hb.2
  exact H.rNoEdge b i k hr hk

theorem choose_avoid_boundary (H : Conditions E C R Z0) {i b} (hb : boundary E C i b) (j : I) :
    ∃ h : Pos, ∀ k, E b (C j k) → ¬sel h k := by
  classical
  by_cases hex : ∃ a, E b (C j a)
  · obtain ⟨a, ha⟩ := hex
    obtain ⟨h, hs⟩ := avoid_one a
    refine ⟨h, ?_⟩
    intro k hk
    have he := H.externalUnique b j (boundary_external H hb j) k a hk ha
    simpa [he] using hs
  · exact ⟨0, fun k hk => False.elim (hex ⟨k,hk⟩)⟩

theorem choose_preserve_private (H : Conditions E C R Z0) {i b r}
    (hb : boundary E C i b) (hr : R r) (hbr : E b r) (j : I) :
    ∃ h : Pos, (∀ k, E b (C j k) → ¬sel h k) ∧
      ∀ p k, p ≠ b → E r p → E p (C j k) → sel h k := by
  classical
  have hp := H.contactsSeparate r j
  by_cases hex : ∃ a, E b (C j a)
  · obtain ⟨a, ha⟩ := hex
    have hca : contact E C r j a := ⟨b, H.symmetric b r hbr, ha⟩
    obtain ⟨h, hna, hs⟩ := avoid_and_select (contact E C r j) a hca (fun u v => hp u v hr)
    refine ⟨h, ?_, ?_⟩
    · intro k hk
      have he := H.externalUnique b j (boundary_external H hb j) k a hk ha
      simpa [he] using hna
    · intro p k hpb hrp hpk
      apply hs k ⟨p, hrp, hpk⟩
      intro he
      subst k
      exact hpb (H.contactsInject r j a p b hr hrp (H.symmetric b r hbr) hpk ha)
  · obtain ⟨h, hs⟩ := select_all (contact E C r j) (fun u v => hp u v hr)
    exact ⟨h, (fun k hk => False.elim (hex ⟨k,hk⟩)), fun p k _ hrp hpk => hs k ⟨p,hrp,hpk⟩⟩

/-- Membership and uniqueness bridges from K-private to full private. -/
theorem outside_subset (h : I → Pos) (i : I) (v : V) :
    outsideChosen C R h i v → chosen C R h v := by
  intro hs
  rcases hs with hr | ⟨j,k,_,hj,hv⟩
  · exact Or.inl hr
  · exact Or.inr ⟨j,k,hj,hv⟩

theorem outside_r (h : I → Pos) (i : I) (v : V) : R v → outsideChosen C R h i v := Or.inl

/-- Any K-private non-cycle vertex with no adjacency to selected vertices on
    the omitted cycle is a full private leaf of the same center. -/
theorem kPrivate_to_private (_H : Conditions E C R Z0) {h : I → Pos} {i r p}
    (hp : kPrivate E C R h i r p) (havoid : ∀ k, E p (C i k) → ¬sel (h i) k) :
    privateLeaf E (chosen C R h) r p := by
  refine ⟨outside_subset h i r hp.2.1, ?_, hp.2.2.2.1, ?_⟩
  · intro hm
    rcases hm with hr | ⟨j,k,hsk,hv⟩
    · exact hp.2.2.1 (Or.inl hr)
    · by_cases he : j = i
      · subst j; exact hp.1 ⟨k,hv⟩
      · exact hp.2.2.1 (Or.inr ⟨j,k,he,hsk,hv⟩)
  · intro s hs hes
    rcases hs with hr | ⟨j,k,hsk,hv⟩
    · exact hp.2.2.2.2 s (Or.inl hr) hes
    · by_cases he : j = i
      · subst j; subst s; exact False.elim (havoid k hes hsk)
      · exact hp.2.2.2.2 s (Or.inr ⟨j,k,he,hsk,hv⟩) hes


theorem outside_eq {h g : I → Pos} {i : I} (he : ∀ j, j ≠ i → h j = g j) :
    ∀ v, outsideChosen C R h i v ↔ outsideChosen C R g i v := by
  intro v
  constructor
  · intro hs
    rcases hs with hr | ⟨j,k,hj,hsk,hv⟩
    · exact Or.inl hr
    · exact Or.inr ⟨j,k,hj,by simpa [he j hj] using hsk,hv⟩
  · intro hs
    rcases hs with hr | ⟨j,k,hj,hsk,hv⟩
    · exact Or.inl hr
    · exact Or.inr ⟨j,k,hj,by simpa [← he j hj] using hsk,hv⟩

theorem kPrivate_congr {h g : I → Pos} {i : I} {r p : V}
    (he : ∀ j, j ≠ i → h j = g j) (hp : kPrivate E C R h i r p) :
    kPrivate E C R g i r p := by
  refine ⟨hp.1, (outside_eq (C:=C) (R:=R) he r).mp hp.2.1, ?_, hp.2.2.2.1, ?_⟩
  · intro hx
    exact hp.2.2.1 ((outside_eq (C:=C) (R:=R) he p).mpr hx)
  · intro s hs hes
    exact hp.2.2.2.2 s ((outside_eq (C:=C) (R:=R) he s).mpr hs) hes

theorem avoid_attachment (H : Conditions E C R Z0) {i p} (hp : ¬onCycle C i p) :
    ∃ h : Pos, ∀ k, E p (C i k) → ¬sel h k := by
  classical
  by_cases hex : ∃ k, E p (C i k)
  · obtain ⟨k,hk⟩ := hex
    obtain ⟨h,hh⟩ := avoid_one k
    refine ⟨h, ?_⟩
    intro l hl
    have he := H.externalUnique p i hp l k hl hk
    simpa [he] using hh
  · exact ⟨0,fun k hk => False.elim (hex ⟨k,hk⟩)⟩

/-- A71 Section 4, with both simultaneous choices and the marked nontight
    hole contradiction explicit. This is over arbitrary vertex/index types. -/
theorem no_private_boundary (H : Conditions E C R Z0) (h : I → Pos) (i : I) (r b : V)
    (hr : R r) (hb : boundary E C i b) (hbp : kPrivate E C R h i r b) : False := by
  classical
  have existGood : ∀ j : I, ∃ t : Pos, (∀ k, E b (C j k) → ¬sel t k) ∧
      ∀ p k, p ≠ b → E r p → E p (C j k) → sel t k :=
    fun j => choose_preserve_private H hb hr hbp.2.2.2.1 j
  let g : I → Pos := fun j => if j = i then h j else Classical.choose (existGood j)
  have good : ∀ j, j ≠ i → (∀ k, E b (C j k) → ¬sel (g j) k) ∧
      ∀ p k, p ≠ b → E r p → E p (C j k) → sel (g j) k := by
    intro j hj
    simpa [g,hj] using Classical.choose_spec (existGood j)
  have gbp : kPrivate E C R g i r b := by
    refine ⟨hb.1,Or.inl hr,?_,hbp.2.2.2.1,?_⟩
    · intro hs
      rcases hs with hs | ⟨j,k,_,_,he⟩
      · exact boundary_not_r H hb hs
      · exact boundary_external H hb j ⟨k,he⟩
    · intro s hs hbs
      rcases hs with hs | ⟨j,k,hji,hsk,he⟩
      · exact hbp.2.2.2.2 s (Or.inl hs) hbs
      · subst s
        exact False.elim ((good j hji).1 k hbs hsk)
  obtain ⟨p,hpb,hpp,z,hz,hpz⟩ := H.noUsable g i r b hb gbp
  have pNoOther : ∀ j, j ≠ i → ∀ k, ¬E p (C j k) := by
    intro j hji k hpk
    have hsk := (good j hji).2 p k hpb (H.symmetric p r hpp.2.2.2.1) hpk
    have hrEq : C j k = r := hpp.2.2.2.2 (C j k) (Or.inr ⟨j,k,hji,hsk,rfl⟩) hpk
    exact H.rDisjoint r j hr ⟨k,hrEq.symm⟩
  have hz0 : Z0 z := by
    rcases hz with hz0 | ⟨j,hji,he⟩
    · exact hz0
    · subst z
      exact False.elim (pNoOther j hji (g j) hpz)
  obtain ⟨a,ha⟩ := avoid_attachment H hpp.1
  let g' : I → Pos := fun j => if j = i then a else g j
  have hg' : ∀ j, j ≠ i → g j = g' j := by
    intro j hj
    simp [g',hj]
  have hp' : kPrivate E C R g' i r p := kPrivate_congr hg' hpp
  have hfull : privateLeaf E (chosen C R g') r p := by
    apply kPrivate_to_private H hp'
    intro k hk
    simpa [g'] using ha k hk
  obtain ⟨j,he⟩ := H.activeTight g' r p z hfull (Or.inl hz0) hpz
  exact H.zDisjoint z j hz0 ⟨g' j,he⟩

theorem no_active_outside (H : Conditions E C R Z0) (h : I → Pos) (r p z : V)
    (hr : R r) (hp : privateLeaf E (chosen C R h) r p) (hz : holes C Z0 h z) (hpz : E p z) : False := by
  obtain ⟨i,he⟩ := H.activeTight h r p z hp hz hpz
  subst z
  have hpc : ¬onCycle C i p := by
    intro hc
    obtain ⟨k,hk⟩ := hc
    subst p
    exact H.rNoEdge r i k hr (H.symmetric _ _ hp.2.2.1)
  have hb : boundary E C i p := ⟨hpc,⟨h i,hpz⟩⟩
  have hk : kPrivate E C R h i r p := by
    refine ⟨hpc,Or.inl hr,?_,hp.2.2.1,?_⟩
    · intro hmem
      exact hp.2.1 (outside_subset h i p hmem)
    · intro s hs hes
      exact hp.2.2.2 s (outside_subset h i s hs) hes
  exact no_private_boundary H h i r p hr hb hk

/-- A71 Section 5. All boundary vertices are excluded using the literal
    unique/shared K-neighbor dichotomy, without assuming efficient stars. -/
theorem empty_boundary (H : Conditions E C R Z0) : ∀ i b, ¬boundary E C i b := by
  classical
  intro i b hb
  have hex : ∀ j : I, ∃ t : Pos, ∀ k, E b (C j k) → ¬sel t k :=
    fun j => choose_avoid_boundary H hb j
  let h : I → Pos := fun j => Classical.choose (hex j)
  have hn : ∀ j k, E b (C j k) → ¬sel (h j) k :=
    fun j => Classical.choose_spec (hex j)
  have toR : ∀ r, outsideChosen C R h i r → E b r → R r := by
    intro r hk hbr
    rcases hk with hr | ⟨j,k,_,hs,he⟩
    · exact hr
    · subst r
      exact False.elim (hn j k hbr hs)
  have nb : ¬outsideChosen C R h i b := by
    intro hmem
    rcases hmem with hr | ⟨j,k,_,_,he⟩
    · exact boundary_not_r H hb hr
    · exact boundary_external H hb j ⟨k,he⟩
  obtain ⟨r,hr,hbr⟩ := H.boundaryCovered h i b hb
  by_cases htwo : ∃ s, outsideChosen C R h i s ∧ E b s ∧ s ≠ r
  · obtain ⟨s,hs,hbs,hsr⟩ := htwo
    obtain ⟨u,p,hu,hbu,hpp,z,hz,hpz⟩ := H.neutralCoverage h i b r s hb hr hbr hs hbs (Ne.symm hsr)
    have hur : R u := toR u hu hbu
    have hnc : ∀ k, ¬E p (C i k) := by
      intro k hk
      exact no_private_boundary H h i u p hur ⟨hpp.1,⟨k,hk⟩⟩ hpp
    have hfull : privateLeaf E (chosen C R h) u p :=
      kPrivate_to_private H hpp (fun k hk => False.elim (hnc k hk))
    have hh : holes C Z0 h z := by
      rcases hz with hz0 | ⟨j,_,he⟩
      · exact Or.inl hz0
      · exact Or.inr ⟨j,he⟩
    exact no_active_outside H h u p z hur hfull hh hpz
  · have hpriv : kPrivate E C R h i r b := by
      refine ⟨hb.1,hr,nb,hbr,?_⟩
      intro s hs hbs
      by_cases he : s = r
      · exact he
      · exact False.elim (htwo ⟨s,hs,hbs,he⟩)
    exact no_private_boundary H h i r b (toR r hr hbr) hb hpriv

/-- Final literal degree contradiction. `cycleAdj` says exactly that the
    induced cycle uses only the two consecutive cyclic neighbors. -/
theorem no_three_neighbors (H : Conditions E C R Z0)
    (cycleAdj : ∀ i (a b : Pos), E (C i a) (C i b) →
      b.val = (a.val + 1) % 7 ∨ b.val = (a.val + 6) % 7)
    (i : I) (a : Pos) (u v w : V) (hu : E (C i a) u) (hv : E (C i a) v) (hw : E (C i a) w)
    (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w) : False := by
  classical
  have hOn : ∀ x, E (C i a) x → onCycle C i x := by
    intro x hx
    by_cases hc : onCycle C i x
    · exact hc
    · exact False.elim (empty_boundary H i x ⟨hc,⟨a,H.symmetric _ _ hx⟩⟩)
  obtain ⟨b,hb⟩ := hOn u hu
  obtain ⟨c,hc⟩ := hOn v hv
  obtain ⟨d,hd⟩ := hOn w hw
  subst u; subst v; subst w
  have bc : b ≠ c := fun he => huv (congrArg (C i) he)
  have bd : b ≠ d := fun he => huw (congrArg (C i) he)
  have cd : c ≠ d := fun he => hvw (congrArg (C i) he)
  have hbval := cycleAdj i a b hu
  have hcval := cycleAdj i a c hv
  have hdval := cycleAdj i a d hw
  rcases hbval with h1 | h1 <;> rcases hcval with h2 | h2 <;> rcases hdval with h3 | h3
  all_goals first
    | exact bc (Fin.ext (h1.trans h2.symm))
    | exact bd (Fin.ext (h1.trans h3.symm))
    | exact cd (Fin.ext (h2.trans h3.symm))

#print axioms select_all
#print axioms avoid_and_select
#print axioms choose_preserve_private
#print axioms no_private_boundary
#print axioms no_active_outside
#print axioms empty_boundary
#print axioms no_three_neighbors
end GirthSevenMaximal99
