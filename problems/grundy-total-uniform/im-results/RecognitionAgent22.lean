import TotalUniformAgent22

/-! Independent direct formalization of the neighborhood circuit-elimination
recognizer. Does not import a matroid library or assume a circuit theorem. -/
namespace TotalUniformAgent22
universe u v
variable {E : Type u} {U : Type v}

def rowLe (R : Row E U) (a b : E) : Prop := ∀ z, R a z → R b z

def rowLeUnion (R : Row E U) (c a b : E) : Prop :=
  ∀ z, R c z → R a z ∨ R b z

def antichain (R : Row E U) : Prop := ∀ a b, rowLe R a b → rowLe R b a

/-- The witness distinguishing the first row from the second is just a
    convenient way to exclude identical rows in the neighborhood family. -/
def weakElimination (R : Row E U) : Prop :=
  ∀ a b e, (∃ f, R a f ∧ ¬ R b f) → R a e → R b e →
    ∃ c, ¬ R c e ∧ rowLeUnion R c a b

def strongElimination (R : Row E U) : Prop :=
  ∀ a b e f, R a f → ¬ R b f → R a e → R b e →
    ∃ c, R c f ∧ ¬ R c e ∧ rowLeUnion R c a b

/-- Finite counting measure: strict inclusion of predicates seen by an
    enumerating list strictly reduces the length of its filtered list.
    Duplicates in the enumeration do not invalidate this strict inequality. -/
theorem filter_length_strict (all : List U) (p q : U → Bool)
    (hsub : ∀ z, p z = true → q z = true)
    (hw : ∃ z, z ∈ all ∧ p z = false ∧ q z = true) :
    (all.filter p).length < (all.filter q).length := by
  have hle : ∀ l : List U, (l.filter p).length ≤ (l.filter q).length := by
    intro l
    induction l with
    | nil => simp
    | cons x l ih =>
      cases hp : p x <;> cases hq : q x
      · simpa [List.filter_cons, hp, hq] using ih
      · simp [hp, hq]; omega
      · exact False.elim (Bool.noConfusion (hq.symm.trans (hsub x hp)))
      · simpa [List.filter_cons, hp, hq] using ih
  induction all with
  | nil => obtain ⟨z, hz, _⟩ := hw; simp at hz
  | cons x l ih =>
    obtain ⟨z, hz, hpz, hqz⟩ := hw
    rcases List.mem_cons.mp hz with he | hm
    · subst z
      have h := hle l
      simp [hpz, hqz]; omega
    · have h := ih ⟨z, hm, hpz, hqz⟩
      cases hp : p x <;> cases hq : q x
      · simpa [List.filter_cons, hp, hq] using h
      · simp [hp, hq]; omega
      · exact False.elim (Bool.noConfusion (hq.symm.trans (hsub x hp)))
      · simpa [List.filter_cons, hp, hq] using h

/-- Classical weak-to-strong circuit elimination, with the finite-union
    cardinality induction made explicit. This works for arbitrary rows. -/
theorem weak_to_strong (R : Row E U) (all : List U) (henum : ∀ z, z ∈ all)
    (ha : antichain R) (hw : weakElimination R) : strongElimination R := by
  classical
  let μ : E → E → Nat := fun a b =>
    (all.filter (fun z => decide (R a z ∨ R b z))).length
  have smaller : ∀ a b c d : E,
      (∀ z, R c z ∨ R d z → R a z ∨ R b z) →
      (∃ z, ¬ (R c z ∨ R d z) ∧ (R a z ∨ R b z)) → μ c d < μ a b := by
    intro a b c d hsub ⟨z, hn, hp⟩
    unfold μ
    apply filter_length_strict
    · intro w hw'; simpa using hsub w (of_decide_eq_true hw')
    · exact ⟨z, henum z, decide_eq_false hn, decide_eq_true hp⟩
  -- E indexes rows; e and f are elements of the universe U.
  have go : ∀ n : Nat, ∀ (a b : E) (e f : U), μ a b = n →
      R a f → ¬ R b f → R a e → R b e →
      ∃ c, R c f ∧ ¬ R c e ∧ rowLeUnion R c a b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a b e f hμ haf hbf hae hbe
      obtain ⟨d, hde, hsub⟩ := hw a b e ⟨f, haf, hbf⟩ hae hbe
      by_cases hdf : R d f
      · exact ⟨d, hdf, hde, hsub⟩
      · have hg : ∃ g, R d g ∧ ¬ R a g := by
          apply Classical.byContradiction
          intro hn
          have hda : rowLe R d a := by
            intro z hz
            apply Classical.byContradiction
            intro hna
            exact hn ⟨z, hz, hna⟩
          exact hde (ha d a hda e hae)
        obtain ⟨g, hdg, hag⟩ := hg
        have hbg : R b g := (hsub g hdg).resolve_left hag
        have hs1 : μ b d < n := by
          rw [← hμ]
          apply smaller a b b d
          · intro z hz; exact hz.elim Or.inr (hsub z)
          · exact ⟨f, fun h => h.elim hbf hdf, Or.inl haf⟩
        obtain ⟨c, hce, hcg, hcsub⟩ := ih (μ b d) hs1 b d g e rfl hbe hde hbg hdg
        have hcf : ¬ R c f := fun h => (hcsub f h).elim hbf hdf
        have hs2 : μ a c < n := by
          rw [← hμ]
          apply smaller a b a c
          · intro z hz
            exact hz.elim Or.inl (fun h => (hcsub z h).elim Or.inr (hsub z))
          · exact ⟨g, fun h => h.elim hag hcg, Or.inr hbg⟩
        obtain ⟨r, hrf, hre, hrsub⟩ := ih (μ a c) hs2 a c e f rfl haf hcf hae hce
        refine ⟨r, hrf, hre, ?_⟩
        intro z hz
        exact (hrsub z hz).elim Or.inl (fun h => (hcsub z h).elim Or.inr (hsub z))
  intro a b e f haf hbf hae hbe
  exact go (μ a b) a b e f rfl haf hbf hae hbe


theorem closure_singleton (R : Row E U) (a b : E) :
    closure R [b] a ↔ rowLe R a b := by
  constructor
  · intro h z hr
    obtain ⟨x, hx, hxR⟩ := (union_mem R [b] z).mp (h z hr)
    have he : x = b := by simpa using hx
    subst x; exact hxR
  · intro h z hr
    exact (union_mem R [b] z).mpr ⟨b, by simp, h z hr⟩

theorem exchange_antichain (R : Row E U) (he : exchange R)
    (hnonempty : ∀ a, ∃ z, R a z) : antichain R := by
  intro a b hab
  apply (closure_singleton R b a).mp
  apply he [] b a ((closure_singleton R a b).mpr hab)
  intro h
  obtain ⟨z, hr⟩ := hnonempty a
  obtain ⟨c, hc, _⟩ := (union_mem R [] z).mp (h z hr)
  simp at hc

/-- Exchange implies strong elimination for the row family of a finite
    symmetric relation, without importing matroid duality. -/
theorem exchange_strong_elimination (R : Row E E) (all : List E)
    (henum : ∀ x, x ∈ all) (hsym : ∀ x y, R x y ↔ R y x)
    (he : exchange R) : strongElimination R := by
  classical
  intro a b e f haf hbf hae hbe
  apply Classical.byContradiction
  intro hn
  letI : DecidablePred (fun z : E => ¬ (R a z ∨ R b z)) := fun _ => Classical.propDecidable _
  let s := all.filter (fun z => decide (¬ (R a z ∨ R b z)))
  have hs : ∀ z, z ∈ s ↔ ¬ (R a z ∨ R b z) := by
    intro z; simp [s, henum z]
  have hna : ¬ union R s a := by
    intro h
    obtain ⟨z, hz, hr⟩ := (union_mem R s a).mp h
    exact (hs z).mp hz (Or.inl ((hsym z a).mp hr))
  have hnb : ¬ union R s b := by
    intro h
    obtain ⟨z, hz, hr⟩ := (union_mem R s b).mp h
    exact (hs z).mp hz (Or.inr ((hsym z b).mp hr))
  have hc : closure R (s ++ [e]) f := by
    intro z hfz
    rw [union_snoc]
    by_cases hz : union R s z
    · exact Or.inl hz
    · apply Or.inr
      apply Classical.byContradiction
      intro hnez
      apply hn
      refine ⟨z, (hsym f z).mp hfz, fun hr => hnez ((hsym z e).mp hr), ?_⟩
      intro w hr
      apply Classical.byContradiction
      intro hnot
      exact hz ((union_mem R s z).mpr ⟨w, (hs w).mpr hnot, (hsym z w).mp hr⟩)
  have hncf : ¬ closure R s f := fun h => hna (h a ((hsym a f).mp haf))
  have hnce : ¬ closure R (s ++ [f]) e := by
    intro h
    have hb := h b ((hsym b e).mp hbe)
    rw [union_snoc] at hb
    exact hb.elim hnb (fun hr => hbf ((hsym f b).mp hr))
  exact hnce (he s e f hc hncf)

/-- Strong elimination forces exchange for the neighborhood closure. -/
theorem strong_elimination_exchange (R : Row E E)
    (hsym : ∀ x y, R x y ↔ R y x) (hstrong : strongElimination R) : exchange R := by
  classical
  intro s x y hxy hny
  apply Classical.byContradiction
  intro hnx
  have hy : adds R (union R s) y := by
    apply Classical.byContradiction
    intro h
    exact hny ((closure_iff_not_adds R s y).mpr h)
  have hx : adds R (union R (s ++ [y])) x := by
    apply Classical.byContradiction
    intro h
    exact hnx ((closure_iff_not_adds R _ x).mpr h)
  obtain ⟨a, hya, hna⟩ := hy
  obtain ⟨b, hxb, hnb⟩ := hx
  have hxa : R x a := by
    have h := hxy a hya
    rw [union_snoc] at h
    exact h.resolve_left hna
  rw [union_snoc] at hnb
  have hnyb : ¬ R y b := fun h => hnb (Or.inr h)
  have hnb' : ¬ union R s b := fun h => hnb (Or.inl h)
  obtain ⟨c, hcy, hcx, hsub⟩ := hstrong a b x y
    ((hsym y a).mp hya) (fun h => hnyb ((hsym b y).mp h))
    ((hsym x a).mp hxa) ((hsym x b).mp hxb)
  have hnc : ¬ union R s c := by
    intro h
    obtain ⟨z, hz, hr⟩ := (union_mem R s c).mp h
    rcases hsub z ((hsym z c).mp hr) with ha | hb
    · exact hna ((union_mem R s a).mpr ⟨z, hz, (hsym a z).mp ha⟩)
    · exact hnb' ((union_mem R s b).mpr ⟨z, hz, (hsym b z).mp hb⟩)
  have h := hxy c ((hsym c y).mp hcy)
  rw [union_snoc] at h
  exact h.elim hnc (fun hx => hcx ((hsym x c).mp hx))

/-- Full neighborhood circuit criterion, independently derived from the
    exact closure-exchange definition. -/
theorem exchange_iff_weak_elimination (R : Row E E) (all : List E)
    (henum : ∀ x, x ∈ all) (hsym : ∀ x y, R x y ↔ R y x)
    (hnonempty : ∀ a, ∃ z, R a z) :
    exchange R ↔ antichain R ∧ weakElimination R := by
  constructor
  · intro he
    refine ⟨exchange_antichain R he hnonempty, ?_⟩
    have h := exchange_strong_elimination R all henum hsym he
    intro a b e ⟨f, haf, hbf⟩ hae hbe
    obtain ⟨c, _, hc, hsub⟩ := h a b e f haf hbf hae hbe
    exact ⟨c, hc, hsub⟩
  · intro ⟨ha, hw⟩
    exact strong_elimination_exchange R hsym (weak_to_strong R all henum ha hw)

#print axioms weak_to_strong
#print axioms exchange_iff_weak_elimination

abbrev asRel (B : E → U → Bool) : Row E U := fun a z => B a z = true

def rowLeB (B : E → U → Bool) (all : List U) (a b : E) : Bool :=
  all.all (fun z => !B a z || B b z)

def rowLeUnionB (B : E → U → Bool) (all : List U) (c a b : E) : Bool :=
  all.all (fun z => !B c z || (B a z || B b z))

theorem rowLeB_correct (B : E → U → Bool) (all : List U) (henum : ∀ z, z ∈ all)
    (a b : E) : rowLeB B all a b = true ↔ rowLe (asRel B) a b := by
  simp only [rowLeB, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', Bool.eq_false_iff, rowLe, asRel]
  constructor
  · intro h z hz
    exact (h z (henum z)).resolve_left (fun hn => hn hz)
  · intro h z _
    by_cases hz : B a z = true
    · exact Or.inr (h z hz)
    · exact Or.inl hz

theorem rowLeUnionB_correct (B : E → U → Bool) (all : List U) (henum : ∀ z, z ∈ all)
    (c a b : E) : rowLeUnionB B all c a b = true ↔ rowLeUnion (asRel B) c a b := by
  simp only [rowLeUnionB, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', Bool.eq_false_iff, rowLeUnion, asRel]
  constructor
  · intro h z hz
    exact (h z (henum z)).resolve_left (fun hn => hn hz)
  · intro h z _
    by_cases hz : B c z = true
    · exact Or.inr (h z hz)
    · exact Or.inl hz

/-- The eligible rows are computed once for each pair, rather than once
    for every candidate eliminated element. This is the quartic algorithm. -/
def pairOK (B : E → E → Bool) (all : List E) (a b : E) : Bool :=
  let eligible := all.filter (fun c => rowLeUnionB B all c a b)
  all.all (fun e => !(B a e && B b e) || eligible.any (fun c => !B c e))

theorem pairOK_correct (B : E → E → Bool) (all : List E) (henum : ∀ x, x ∈ all)
    (a b : E) : pairOK B all a b = true ↔
    ∀ e, asRel B a e → asRel B b e → ∃ c, ¬ asRel B c e ∧ rowLeUnion (asRel B) c a b := by
  classical
  simp only [pairOK, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', Bool.eq_false_iff,
    List.any_eq_true, List.mem_filter, asRel]
  constructor
  · intro h e hae hbe
    obtain ⟨c, ⟨_, hc⟩, hce⟩ := (h e (henum e)).resolve_left (fun hn => hn (Bool.and_eq_true_iff.mpr ⟨hae, hbe⟩))
    exact ⟨c, hce, (rowLeUnionB_correct B all henum c a b).mp hc⟩
  · intro h e _
    by_cases he : B a e = true ∧ B b e = true
    · obtain ⟨c, hce, hc⟩ := h e he.1 he.2
      exact Or.inr ⟨c, ⟨henum c, (rowLeUnionB_correct B all henum c a b).mpr hc⟩, hce⟩
    · exact Or.inl (fun h => he (Bool.and_eq_true_iff.mp h))

/-- Boolean test for graph total uniformity, including the no-isolates
    check. Pair scans are over the enumerated vertices, so duplicated row
    neighborhoods need not be explicitly deduplicated. -/
def recognizeB (B : E → E → Bool) (all : List E) : Bool :=
  (all.all (fun a => all.any (fun z => B a z))) &&
  (all.all (fun a => all.all (fun b => !rowLeB B all a b || rowLeB B all b a))) &&
  (all.all (fun a => all.all (fun b => rowLeB B all a b || pairOK B all a b)))

theorem recognizeB_local (B : E → E → Bool) (all : List E) (henum : ∀ x, x ∈ all) :
    recognizeB B all = true ↔
    (∀ a, ∃ z, asRel B a z) ∧ antichain (asRel B) ∧ weakElimination (asRel B) := by
  classical
  simp only [recognizeB, Bool.and_eq_true, List.all_eq_true, List.any_eq_true,
    Bool.or_eq_true, Bool.not_eq_true', Bool.eq_false_iff]
  constructor
  · intro ⟨⟨hn, ha⟩, hw⟩
    refine ⟨?_, ?_, ?_⟩
    · intro a; obtain ⟨z, _, hz⟩ := hn a (henum a); exact ⟨z, hz⟩
    · intro a b hab
      apply (rowLeB_correct B all henum b a).mp
      exact (ha a (henum a) b (henum b)).resolve_left
        (fun hn => hn ((rowLeB_correct B all henum a b).mpr hab))
    · intro a b e ⟨f, haf, hbf⟩ hae hbe
      have hp := (hw a (henum a) b (henum b)).resolve_left
        (fun h => hbf ((rowLeB_correct B all henum a b).mp h f haf))
      exact (pairOK_correct B all henum a b).mp hp e hae hbe
  · intro ⟨hn, ha, hw⟩
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · intro a _; obtain ⟨z, hz⟩ := hn a; exact ⟨z, henum z, hz⟩
    · intro a _ b _
      by_cases h : rowLeB B all a b = true
      · exact Or.inr ((rowLeB_correct B all henum b a).mpr
          (ha a b ((rowLeB_correct B all henum a b).mp h)))
      · exact Or.inl h
    · intro a _ b _
      by_cases h : rowLeB B all a b = true
      · exact Or.inl h
      · apply Or.inr
        apply (pairOK_correct B all henum a b).mpr
        intro e hae hbe
        have hd : ∃ f, asRel B a f ∧ ¬ asRel B b f := by
          apply Classical.byContradiction
          intro hn
          apply h
          apply (rowLeB_correct B all henum a b).mpr
          intro f haf
          apply Classical.byContradiction
          intro hbf
          exact hn ⟨f, haf, hbf⟩
        exact hw a b e hd hae hbe

/-- End-to-end exact source recognition theorem. Every Boolean matrix
    entry is interpreted as the literal adjacency predicate; symmetry and
    irreflexivity are explicit source hypotheses, not hidden assumptions. -/
theorem recognizeB_correct (B : E → E → Bool) (all : List E)
    (henum : ∀ x, x ∈ all) (hsym : ∀ x y, B x y = B y x)
    (hloop : ∀ x, B x x = false) :
    recognizeB B all = true ↔
    (∀ a, ∃ z, asRel B a z) ∧
      ∃ k, isMinTotal (asRel B) k ∧ isMaxTotal (asRel B) k := by
  have hsym' : ∀ x y, asRel B x y ↔ asRel B y x := by
    intro x y; change (B x y = true) ↔ (B y x = true); rw [hsym x y]
  have hloop' : ∀ x, ¬ asRel B x x := by
    intro x; simp [asRel, hloop x]
  have h := recognizeB_local B all henum
  constructor
  · intro hr
    obtain ⟨hn, ha, hw⟩ := h.mp hr
    have he := (exchange_iff_weak_elimination (asRel B) all henum hsym' hn).mpr ⟨ha, hw⟩
    exact ⟨hn, (finite_graph_equivalence (asRel B) all henum hsym' hloop'
      (fun z => by obtain ⟨a, ha⟩ := hn z; exact ⟨a, (hsym' z a).mp ha⟩)).mp he⟩
  · intro ⟨hn, hk⟩
    have he := (finite_graph_equivalence (asRel B) all henum hsym' hloop'
      (fun z => by obtain ⟨a, ha⟩ := hn z; exact ⟨a, (hsym' z a).mp ha⟩)).mpr hk
    have hc := (exchange_iff_weak_elimination (asRel B) all henum hsym' hn).mp he
    exact h.mpr ⟨hn, hc.1, hc.2⟩

#print axioms recognizeB_correct

/-- A certificate of nonuniformity consists of two explicitly legal,
    total-dominating lists of unequal lengths. -/
def nonuniformWitness (R : Row E U) : Prop :=
  ∃ s t : List E, legal R empty s ∧ full (union R s) ∧
    legal R empty t ∧ full (union R t) ∧ s.length < t.length

/-- A strict row containment immediately gives a pair of legal full covers
    differing in length by one, using a common greedily generated suffix. -/
theorem containment_counterexample (R : Row E U) (all : List E)
    (hf : full (union R all)) (a b : E) (hab : rowLe R a b)
    (ha : ∃ z, R a z) (hb : ∃ z, R b z ∧ ¬ R a z) : nonuniformWitness R := by
  obtain ⟨x, hax⟩ := ha
  obtain ⟨y, hby, hny⟩ := hb
  have h1 : legal R empty [b] := ⟨⟨y, hby, fun h => h⟩, trivial⟩
  have h2 : legal R empty [a,b] :=
    ⟨⟨x, hax, fun h => h⟩, ⟨y, hby, fun h => h.elim (fun h => h) hny⟩, trivial⟩
  have hc : union R [b] = union R [a,b] := by
    funext z; apply propext
    constructor
    · intro h
      obtain ⟨w, hw, hr⟩ := (union_mem R [b] z).mp h
      have he : w = b := by simpa using hw
      subst w; exact (union_mem R [a,b] z).mpr ⟨b, by simp, hr⟩
    · intro h
      obtain ⟨w, hw, hr⟩ := (union_mem R [a,b] z).mp h
      have he : w = a ∨ w = b := by simpa using hw
      rcases he with he | he
      · subst w; exact (union_mem R [b] z).mpr ⟨b, by simp, hab z hr⟩
      · subst w; exact (union_mem R [b] z).mpr ⟨b, by simp, hr⟩
  obtain ⟨t, ht, h1t, hfull⟩ := completion R all [b] hf h1
  have ht' : legal R (union R [a,b]) t := hc ▸ ht
  have h2t := (legal_append R empty [a,b] t).mpr ⟨h2, ht'⟩
  refine ⟨[b] ++ t, [a,b] ++ t, h1t, hfull, h2t, ?_, by simp⟩
  unfold union at hfull ⊢
  rw [run_append] at hfull ⊢
  change full (run R (union R [a,b]) t)
  rw [← hc]
  exact hfull

/-- A failed weak-elimination pair has a direct countercertificate. No
    search over all sequences or matroid theorem is required. Greedily
    scan the common nonneighbors; append e for the short full cover, or
    two reversed private witnesses of a,b and a greedy completion for
    the longer full cover. -/
theorem elimination_counterexample (R : Row E E) (all : List E)
    (henum : ∀ x, x ∈ all) (hf : full (union R all))
    (hsym : ∀ x y, R x y ↔ R y x)
    (a b e : E) (ha : ∃ z, R a z) (hb : ∃ z, R b z ∧ ¬ R a z)
    (hfail : ∀ c, rowLeUnion R c a b → R c e) : nonuniformWitness R := by
  classical
  letI : DecidablePred (fun z : E => ¬ (R a z ∨ R b z)) := fun _ => Classical.propDecidable _
  let u := all.filter (fun z => decide (¬ (R a z ∨ R b z)))
  have hu : ∀ z, z ∈ u ↔ ¬ (R a z ∨ R b z) := by
    intro z; simp [u, henum z]
  obtain ⟨t, ht, hcov, _⟩ := prune R empty u
  have hcov' : union R t = union R u := hcov
  have hL : ∀ c, ¬ union R t c ↔ rowLeUnion R c a b := by
    intro c; rw [hcov']
    constructor
    · intro hn z hr
      apply Classical.byContradiction
      intro hnot
      exact hn ((union_mem R u c).mpr ⟨z, (hu z).mpr hnot, (hsym c z).mp hr⟩)
    · intro hsub hc
      obtain ⟨z, hz, hr⟩ := (union_mem R u c).mp hc
      exact (hu z).mp hz (hsub z ((hsym z c).mp hr))
  have hna := (hL a).mpr (fun z hz => Or.inl hz)
  have hnb := (hL b).mpr (fun z hz => Or.inr hz)
  have hea : R e a := (hsym a e).mp (hfail a (fun z hz => Or.inl hz))
  have hs : legal R empty (t ++ [e]) :=
    (legal_append R empty t [e]).mpr ⟨ht, ⟨⟨a, hea, hna⟩, trivial⟩⟩
  have hfull : full (union R (t ++ [e])) := by
    intro z; rw [union_snoc]
    by_cases hz : union R t z
    · exact Or.inl hz
    · exact Or.inr ((hsym z e).mp (hfail z ((hL z).mp hz)))
  obtain ⟨x, hx⟩ := ha
  obtain ⟨y, hy, hny⟩ := hb
  have h2 : legal R (union R t) [y,x] := by
    refine ⟨⟨b, (hsym b y).mp hy, hnb⟩, ⟨a, (hsym a x).mp hx, ?_⟩, trivial⟩
    intro h
    exact h.elim hna (fun hr => hny ((hsym y a).mp hr))
  have hlong := (legal_append R empty t [y,x]).mpr ⟨ht, h2⟩
  obtain ⟨v, _, hlt, hfl⟩ := completion R all (t ++ [y,x]) hf hlong
  exact ⟨t ++ [e], t ++ [y,x] ++ v, hs, hfull, hlt, hfl, by simp⟩

/-- The recognizer never rejects an isolate-free simple graph without
    there being two fully explicit unequal-length total sequences. -/
theorem rejected_has_counterexample (B : E → E → Bool) (all : List E)
    (henum : ∀ x, x ∈ all) (hsym : ∀ x y, B x y = B y x)
    (hn : ∀ a, ∃ z, asRel B a z) (hrej : recognizeB B all = false) :
    nonuniformWitness (asRel B) := by
  classical
  let R := asRel B
  have hs : ∀ x y, R x y ↔ R y x := by
    intro x y; change (B x y = true) ↔ (B y x = true); rw [hsym x y]
  have hf : full (union R all) := by
    intro z; obtain ⟨a, ha⟩ := hn z
    exact (union_mem R all z).mpr ⟨a, henum a, (hs z a).mp ha⟩
  have hlocal : ¬ (antichain R ∧ weakElimination R) := by
    intro h
    have ht := (recognizeB_local B all henum).mpr ⟨hn, h.1, h.2⟩
    rw [hrej] at ht; contradiction
  by_cases ha : antichain R
  · have hw : ¬ weakElimination R := fun h => hlocal ⟨ha,h⟩
    have he : ∃ a b e, (∃ f, R a f ∧ ¬ R b f) ∧ R a e ∧ R b e ∧
        (∀ c, rowLeUnion R c a b → R c e) := by
      apply Classical.byContradiction
      intro hne
      apply hw
      intro a b e hab hae hbe
      apply Classical.byContradiction
      intro hnot
      apply hne
      refine ⟨a,b,e,hab,hae,hbe,?_⟩
      intro c hc
      apply Classical.byContradiction
      intro hce
      exact hnot ⟨c,hce,hc⟩
    obtain ⟨a,b,e,⟨f,haf,hbf⟩,_,_,hfail⟩ := he
    have hb : ∃ z, R b z ∧ ¬ R a z := by
      apply Classical.byContradiction
      intro hnot
      have hba : rowLe R b a := by
        intro z hz
        apply Classical.byContradiction
        intro hnz
        exact hnot ⟨z,hz,hnz⟩
      exact hbf (ha b a hba f haf)
    exact elimination_counterexample R all henum hf hs a b e (hn a) hb hfail
  · have hcont : ∃ a b, rowLe R a b ∧ ¬ rowLe R b a := by
      apply Classical.byContradiction
      intro hnot; apply ha
      intro a b hab
      apply Classical.byContradiction
      intro hba
      exact hnot ⟨a,b,hab,hba⟩
    obtain ⟨a,b,hab,hba⟩ := hcont
    have hb : ∃ z, R b z ∧ ¬ R a z := by
      apply Classical.byContradiction
      intro hnot; apply hba
      intro z hz
      apply Classical.byContradiction
      intro hna
      exact hnot ⟨z,hz,hna⟩
    exact containment_counterexample R all hf a b hab (hn a) hb

#print axioms containment_counterexample
#print axioms elimination_counterexample
#print axioms rejected_has_counterexample
end TotalUniformAgent22
