import Std

/-! Independent finite-incidence proof of the canonical difference-support
    theorem. No assumptions of lattice structure or a bottom member. -/
namespace CanonicalDifference37
universe u

def Below {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool)
    (i j : Fin n) : Prop := ∀ x ∈ U, M i x = true → M j x = true

def DistinctRows {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool) : Prop :=
  ∀ i j, (∀ x ∈ U, M i x = M j x) → i = j

def Closed {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool) : Prop :=
  ∀ i j, ∃ k, ∀ x ∈ U, M k x = (M i x || M j x)

def Difference {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool)
    (i j k : Fin n) : Prop :=
  ∀ x ∈ U, M i x = true → M j x = false → M k x = true

def Critical {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool) (b : Fin n) : Prop :=
  ∃ t, ¬ Below U M t b ∧ ∀ c, Below U M b c → ¬ Below U M c b → Below U M t c

theorem below_refl {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool) (i : Fin n) :
    Below U M i i := fun _ _ h => h

theorem below_trans {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool} {i j k : Fin n}
    (hij : Below U M i j) (hjk : Below U M j k) : Below U M i k :=
  fun x hx h => hjk x hx (hij x hx h)

theorem below_antisymm {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool} {i j : Fin n}
    (hs : DistinctRows U M) (hij : Below U M i j) (hji : Below U M j i) : i = j := by
  apply hs i j
  intro x hx
  cases hi : M i x <;> cases hj : M j x <;> try rfl
  · have := hji x hx hj; simp_all
  · have := hij x hx hi; simp_all

theorem not_below_iff {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool} {i j : Fin n} :
    ¬ Below U M i j ↔ ∃ x ∈ U, M i x = true ∧ M j x = false := by
  classical
  constructor
  · intro hn
    apply Classical.byContradiction
    intro he
    apply hn
    intro x hx hi
    cases hj : M j x
    · exact False.elim (he ⟨x, hx, hi, hj⟩)
    · rfl
  · rintro ⟨x, hx, hi, hj⟩ h
    have := h x hx hi
    simp_all

theorem count_mono {a : Type u} (p q : a → Bool) (L : List a)
    (h : ∀ x ∈ L, p x = true → q x = true) : L.countP p ≤ L.countP q := by
  induction L with
  | nil => simp
  | cons x L ih =>
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hh := h x (by simp)
    cases hp : p x <;> cases hq : q x <;> simp_all <;> omega

theorem count_strict {a : Type u} (p q : a → Bool) (L : List a)
    (h : ∀ x ∈ L, p x = true → q x = true)
    (hw : ∃ x ∈ L, p x = false ∧ q x = true) : L.countP p < L.countP q := by
  induction L with
  | nil => simp at hw
  | cons x L ih =>
    have hm : ∀ y ∈ L, p y = true → q y = true := fun y hy => h y (by simp [hy])
    have ht := count_mono p q L hm
    have hh := h x (by simp)
    obtain ⟨y, hy, hp, hq⟩ := hw
    simp only [List.mem_cons] at hy
    rcases hy with rfl | hy
    · simp [hp, hq]; omega
    · have hlt := ih hm ⟨y, hy, hp, hq⟩
      cases hp' : p x <;> cases hq' : q x <;> simp_all <;> omega

theorem rank_strict {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool} {i j : Fin n}
    (h : Below U M i j) (h' : ¬ Below U M j i) : U.countP (M i) < U.countP (M j) := by
  apply count_strict _ _ _ h
  obtain ⟨x, hx, hj, hi⟩ := not_below_iff.mp h'
  exact ⟨x, hx, hi, hj⟩

theorem list_maximal {a : Type u} (P : a → Prop) (r : a → Nat) (L : List a)
    (hex : ∃ x ∈ L, P x) : ∃ x ∈ L, P x ∧ ∀ y ∈ L, P y → r y ≤ r x := by
  classical
  induction L with
  | nil => simp at hex
  | cons x L ih =>
    by_cases h : ∃ y ∈ L, P y
    · obtain ⟨y, hy, hpy, hymax⟩ := ih h
      by_cases hx : P x ∧ r y ≤ r x
      · refine ⟨x, by simp, hx.1, ?_⟩
        intro z hz hp
        simp only [List.mem_cons] at hz
        rcases hz with rfl | hz
        · exact Nat.le_refl _
        · exact Nat.le_trans (hymax z hz hp) hx.2
      · refine ⟨y, by simp [hy], hpy, ?_⟩
        intro z hz hp
        simp only [List.mem_cons] at hz
        rcases hz with rfl | hz
        · apply Classical.byContradiction
          intro hn
          exact hx ⟨hp, by omega⟩
        · exact hymax z hz hp
    · obtain ⟨y, hy, hpy⟩ := hex
      simp only [List.mem_cons] at hy
      rcases hy with rfl | hy
      · refine ⟨y, by simp, hpy, ?_⟩
        intro z hz hp
        simp only [List.mem_cons] at hz
        rcases hz with rfl | hz
        · exact Nat.le_refl _
        · exact False.elim (h ⟨z, hz, hp⟩)
      · exact False.elim (h ⟨y, hy, hpy⟩)

/-- Every failed containment has a canonical critical-row separator. -/
theorem critical_separator {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    {i j : Fin n} (h : ¬ Below U M i j) :
    ∃ b, Below U M j b ∧ ¬ Below U M i b ∧ Critical U M b := by
  let P := fun b => Below U M j b ∧ ¬ Below U M i b
  obtain ⟨b, _, hb, hm⟩ := list_maximal P (fun b => U.countP (M b)) (List.finRange n)
    ⟨j, by simp, below_refl U M j, h⟩
  refine ⟨b, hb.1, hb.2, i, hb.2, ?_⟩
  intro c hbc hcb
  apply Classical.byContradiction
  intro hn
  have hp : P c := ⟨below_trans hb.1 hbc, hn⟩
  have hle := hm c (by simp) hp
  have hlt := rank_strict hbc hcb
  omega

/-- A critical row yields a difference whose support is exactly the
    complement of its principal ideal. The first member contains the second. -/
theorem critical_difference {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    (hc : Closed U M) {b : Fin n} (hb : Critical U M b) :
    ∃ a', Below U M b a' ∧ ¬ Below U M a' b ∧
      ∀ c, Difference U M a' b c ↔ ¬ Below U M c b := by
  obtain ⟨t, htb, hmin⟩ := hb
  obtain ⟨a', ha⟩ := hc t b
  have hba : Below U M b a' := by
    intro x hx h
    simp [ha x hx, h]
  have hta : Below U M t a' := by
    intro x hx h
    simp [ha x hx, h]
  have hab : ¬ Below U M a' b := fun h => htb (below_trans hta h)
  refine ⟨a', hba, hab, ?_⟩
  intro c
  constructor
  · intro hd hcb
    obtain ⟨x, hx, hi, hj⟩ := not_below_iff.mp hab
    have h := hcb x hx (hd x hx hi hj)
    simp_all
  · intro hcb
    obtain ⟨d, hdc⟩ := hc b c
    have hbd : Below U M b d := by
      intro x hx h
      simp [hdc x hx, h]
    have hcd : Below U M c d := by
      intro x hx h
      simp [hdc x hx, h]
    have hdb : ¬ Below U M d b := fun h => hcb (below_trans hcd h)
    have htd := hmin d hbd hdb
    intro x hx hax hbx
    have htx : M t x = true := by simpa [ha x hx, hbx] using hax
    have hdx := htd x hx htx
    simpa [hdc x hx, hbx] using hdx

/-- Every nonempty difference support is contained in some critical-row
    complement, with the original second member below that row. -/
theorem difference_dominated {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    {i j : Fin n} (h : ¬ Below U M i j) :
    ∃ b, Critical U M b ∧ Below U M j b ∧
      ∀ c, Difference U M i j c → ¬ Below U M c b := by
  obtain ⟨b, hjb, hib, hb⟩ := critical_separator h
  refine ⟨b, hb, hjb, ?_⟩
  intro c hd hcb
  obtain ⟨x, hx, hi, hb'⟩ := not_below_iff.mp hib
  have hj : M j x = false := by
    cases h' : M j x
    · rfl
    · have := hjb x hx h'; simp_all
  have := hcb x hx (hd x hx hi hj)
  simp_all

noncomputable def canonicalGround {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool) : List (Fin n) := by
  classical
  exact (List.finRange n).filter (fun b => decide (Critical U M b))

noncomputable def canonicalIncidence {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool) : Fin n → Fin n → Bool := by
  classical
  exact fun c b => decide (¬ Below U M c b)

theorem canonical_mem {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool} {b : Fin n} :
    b ∈ canonicalGround U M ↔ Critical U M b := by
  classical
  simp [canonicalGround]

theorem canonical_true {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool} {c b : Fin n} :
    canonicalIncidence U M c b = true ↔ ¬ Below U M c b := by
  classical
  simp [canonicalIncidence]

theorem canonical_distinct {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    (hs : DistinctRows U M) : DistinctRows (canonicalGround U M) (canonicalIncidence U M) := by
  intro i j h
  apply below_antisymm hs
  · apply Classical.byContradiction
    intro hn
    obtain ⟨b, hj, hi, hb⟩ := critical_separator hn
    have h1 := canonical_true.mpr hi
    have h2 := h b (canonical_mem.mpr hb)
    exact (canonical_true.mp (h2.symm ▸ h1)) hj
  · apply Classical.byContradiction
    intro hn
    obtain ⟨b, hi, hj, hb⟩ := critical_separator hn
    have h1 := canonical_true.mpr hj
    have h2 := h b (canonical_mem.mpr hb)
    exact (canonical_true.mp (h2 ▸ h1)) hi

theorem canonical_closed {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    (hc : Closed U M) : Closed (canonicalGround U M) (canonicalIncidence U M) := by
  intro i j
  obtain ⟨k, hk⟩ := hc i j
  refine ⟨k, ?_⟩
  intro b _
  have h : Below U M k b ↔ Below U M i b ∧ Below U M j b := by
    constructor
    · intro h
      constructor <;> intro x hx hh <;> apply h x hx <;> simp [hk x hx, hh]
    · rintro ⟨hi,hj⟩ x hx hh
      rw [hk x hx] at hh
      rcases Bool.or_eq_true_iff.mp hh with h | h
      · exact hi x hx h
      · exact hj x hx h
  apply Bool.eq_iff_iff.mpr
  rw [canonical_true, Bool.or_eq_true_iff, canonical_true, canonical_true, h]
  classical
  constructor
  · intro hn
    by_cases hi : Below U M i b
    · exact Or.inr (fun hj => hn ⟨hi, hj⟩)
    · exact Or.inl hi
  · rintro (hi | hj) h
    · exact hi h.1
    · exact hj h.2

/-- The support is not merely of a difference: all the difference's
    coordinates have precisely the same membership column. -/
theorem critical_twin_block {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    (hc : Closed U M) {b : Fin n} (hb : Critical U M b) :
    ∃ a', Below U M b a' ∧ ¬ Below U M a' b ∧
      ∀ x ∈ U, (M a' x = true ∧ M b x = false) ↔
        (∀ c, M c x = true ↔ ¬ Below U M c b) := by
  obtain ⟨a', hba, hab, hs⟩ := critical_difference hc hb
  refine ⟨a', hba, hab, ?_⟩
  intro x hx
  constructor
  · rintro ⟨ha, hb'⟩ c
    constructor
    · intro h hc'
      have := hc' x hx h
      simp_all
    · intro h
      exact (hs c).mpr h x hx ha hb'
  · intro h
    refine ⟨(h a').mpr hab, ?_⟩
    cases he : M b x
    · rfl
    · exact False.elim ((h b).mp he (below_refl U M b))

noncomputable def supportCount {a : Type u} {n : Nat} (U : List a) (M : Fin n → a → Bool)
    (i j : Fin n) : Nat := by
  classical
  exact (List.finRange n).countP (fun c => decide (Difference U M i j c))

def freq {a : Type u} {n : Nat} (M : Fin n → a → Bool) (x : a) : Nat :=
  (List.finRange n).countP (fun c => M c x)

theorem canonical_frequency_attained {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    (hc : Closed U M) {b : Fin n} (hb : Critical U M b) :
    ∃ i, Below U M b i ∧ ¬ Below U M i b ∧
      supportCount U M i b = freq (canonicalIncidence U M) b := by
  classical
  obtain ⟨i, hbi, hib, h⟩ := critical_difference hc hb
  refine ⟨i, hbi, hib, ?_⟩
  unfold supportCount freq
  apply List.countP_congr
  intro c _
  simpa [canonical_true] using h c

theorem canonical_frequency_dominates {a : Type u} {n : Nat} {U : List a} {M : Fin n → a → Bool}
    {i j : Fin n} (h : ¬ Below U M i j) :
    ∃ b ∈ canonicalGround U M, supportCount U M i j ≤ freq (canonicalIncidence U M) b := by
  classical
  obtain ⟨b, hb, _, hdom⟩ := difference_dominated h
  refine ⟨b, canonical_mem.mpr hb, ?_⟩
  unfold supportCount freq
  apply count_mono
  intro c _ hh
  exact canonical_true.mpr (hdom c (of_decide_eq_true hh))

-- A universe-parametric statement, independently written in the finite-row model.
def Frankl : Prop :=
  ∀ (n : Nat) (a : Type u) (U : List a) (M : Fin n → a → Bool),
    1 < n → DistinctRows U M → Closed U M → ∃ x ∈ U, n ≤ 2 * freq M x

def DifferenceConjecture : Prop :=
  ∀ (n : Nat) (a : Type u) (U : List a) (M : Fin n → a → Bool),
    1 < n → DistinctRows U M → Closed U M →
    ∃ i j, (∃ x ∈ U, M i x = true ∧ M j x = false) ∧ n ≤ 2 * supportCount U M i j

theorem canonical_frankl_imp_difference : Frankl.{u} → DifferenceConjecture.{u} := by
  intro h n a U M hn hs hc
  let G := (canonicalGround U M).map (fun b => ULift.up.{u} b)
  let N := fun (c : Fin n) (b : ULift.{u} (Fin n)) => canonicalIncidence U M c b.down
  have hG : ∀ b : Fin n, ULift.up.{u} b ∈ G ↔ Critical U M b := by
    intro b
    simp [G, canonical_mem]
  have hsep : DistinctRows G N := by
    intro i j hh
    apply canonical_distinct hs i j
    intro b hb
    exact hh (ULift.up b) ((hG b).mpr (canonical_mem.mp hb))
  have hcl : Closed G N := by
    intro i j
    obtain ⟨k, hk⟩ := canonical_closed hc i j
    refine ⟨k, ?_⟩
    intro b hb
    exact hk b.down (canonical_mem.mpr ((hG b.down).mp hb))
  obtain ⟨b, hb, hf⟩ := h n (ULift.{u} (Fin n)) G N hn hsep hcl
  obtain ⟨i, _, hib, hfreq⟩ := canonical_frequency_attained hc ((hG b.down).mp hb)
  refine ⟨i, b.down, not_below_iff.mp hib, ?_⟩
  rw [hfreq]
  exact hf

theorem canonical_difference_imp_frankl : DifferenceConjecture.{u} → Frankl.{u} := by
  classical
  intro h n a U M hn hs hc
  obtain ⟨i, j, ⟨x, hx, hi, hj⟩, hf⟩ := h n a U M hn hs hc
  refine ⟨x, hx, ?_⟩
  have hle : supportCount U M i j ≤ freq M x := by
    unfold supportCount freq
    apply count_mono
    intro c _ hh
    exact (of_decide_eq_true hh : Difference U M i j c) x hx hi hj
  omega

theorem canonical_equivalence : Frankl.{u} ↔ DifferenceConjecture.{u} :=
  ⟨canonical_frankl_imp_difference, canonical_difference_imp_frankl⟩

#print axioms critical_separator
#print axioms critical_difference
#print axioms difference_dominated
#print axioms critical_twin_block
#print axioms canonical_distinct
#print axioms canonical_closed
#print axioms canonical_frequency_attained
#print axioms canonical_frequency_dominates
#print axioms canonical_equivalence
end CanonicalDifference37
