import Std

/-! Core ordered-pair pivot and sharp hole-span depth. Row indices here enumerate
    only the active rows in increasing original order. Column coordinates may
    be any naturals; the hypothesis bounds the number of active rows in a column.
    The geometric biclique and dyadic interval constructions remain analytic. -/
namespace CloneSpansAgent14

theorem leastWitness {P : Nat → Prop} (hex : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, m < n → ¬ P m := by
  obtain ⟨n, hn⟩ := hex
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ m, m < n ∧ P m
    · obtain ⟨m, hm, hp⟩ := h
      exact ih m hm hp
    · exact ⟨n, hn, fun m hm hp => h ⟨m, hm, hp⟩⟩

-- Two forward transitive relations cover every ordered pair.
-- There is a pivot with an entire left predecessor set in L and
-- an entire right successor set in R.
theorem orderedPivot (n : Nat) (L R : Nat → Nat → Prop) (hn : 0 < n)
    (cover : ∀ i j, i < j → j < n → L i j ∨ R i j)
    (ltrans : ∀ i j k, i < j → j < k → k < n → L i j → L j k → L i k)
    (rtrans : ∀ i j k, i < j → j < k → k < n → R i j → R j k → R i k) :
    ∃ k, k < n ∧ (∀ i, i < k → L i k) ∧
      (∀ j, k < j → j < n → R k j) := by
  classical
  have advance : ∀ fuel k, n - k ≤ fuel → k < n → (∀ i, i < k → L i k) →
      ∃ p, p < n ∧ (∀ i, i < p → L i p) ∧
        (∀ j, p < j → j < n → R p j) := by
    intro fuel
    induction fuel with
    | zero =>
      intro k hf hk hl
      omega
    | succ fuel ih =>
      intro k hf hk hl
      by_cases good : ∀ j, k < j → j < n → R k j
      · exact ⟨k, hk, hl, good⟩
      · have hb : ∃ j, k < j ∧ j < n ∧ ¬ R k j := by
          apply Classical.byContradiction
          intro habs
          apply good
          intro j hkj hj
          apply Classical.byContradiction
          intro hr
          exact habs ⟨j, hkj, hj, hr⟩
        obtain ⟨j, ⟨hkj, hj, hbad⟩, hmin⟩ := leastWitness hb
        have hL : L k j := (cover k j hkj hj).resolve_right hbad
        have hgoodj : ∀ i, i < j → L i j := by
          intro i hij
          rcases Nat.lt_trichotomy i k with hik | hik | hki
          · exact ltrans i k j hik hkj hj (hl i hik) hL
          · subst i
            exact hL
          · have hRi : R k i := by
              apply Classical.byContradiction
              intro hnot
              exact hmin i hij ⟨hki, by omega, hnot⟩
            have hnR : ¬ R i j := fun hr => hbad (rtrans k i j hki hij hj hRi hr)
            exact (cover i j hij hj).resolve_right hnR
        exact ih j (by omega) hj hgoodj
  exact advance n 0 (by omega) hn (by omega)

def LeftIncl (H : Nat → Nat → Bool) (c i j : Nat) : Prop :=
  ∀ x, x ≤ c → H j x = true → H i x = true

def RightIncl (H : Nat → Nat → Bool) (c i j : Nat) : Prop :=
  ∀ x, c ≤ x → H i x = true → H j x = true

def NoInversion (H : Nat → Nat → Bool) (n : Nat) : Prop :=
  ∀ i j l r, i < j → j < n → l < r → H i r = true → H j l = true →
    H i l = true ∨ H j r = true

theorem spanPairCover (H : Nat → Nat → Bool) (c n : Nat)
    (hsep : NoInversion H n) (i j : Nat) (hij : i < j) (hj : j < n) :
    LeftIncl H c i j ∨ RightIncl H c i j := by
  classical
  by_cases hL : LeftIncl H c i j
  · exact Or.inl hL
  · right
    intro r hcr hir
    apply Classical.byContradiction
    intro hjr
    have hl : ∃ l, l ≤ c ∧ H j l = true ∧ H i l ≠ true := by
      apply Classical.byContradiction
      intro habs
      apply hL
      intro l hl hjl
      apply Classical.byContradiction
      intro hil
      exact habs ⟨l, hl, hjl, hil⟩
    obtain ⟨l, hl, hjl, hil⟩ := hl
    have hlr : l < r := by
      apply Classical.byContradiction
      intro hnlt
      have heq : l = r := by omega
      subst l
      exact hil hir
    exact (hsep i j l r hij hj hlr hir hjl).elim hil hjr

-- All active rows have a hole on either side of the inclusive coordinate c.
-- Two actual witness columns cover the active rows, sharing the pivot row.
theorem spanTwoColumns (H : Nat → Nat → Bool) (c n : Nat) (hn : 0 < n)
    (hsep : NoInversion H n)
    (active : ∀ i, i < n → (∃ l, l ≤ c ∧ H i l = true) ∧
      (∃ r, c ≤ r ∧ H i r = true)) :
    ∃ k l r, k < n ∧ l ≤ c ∧ c ≤ r ∧
      (∀ i, i ≤ k → H i l = true) ∧
      (∀ i, k ≤ i → i < n → H i r = true) := by
  obtain ⟨k, hk, hL, hR⟩ := orderedPivot n (LeftIncl H c) (RightIncl H c) hn
    (fun i j hij hj => spanPairCover H c n hsep i j hij hj)
    (fun i j k _ _ _ hij hjk x hx h => hij x hx (hjk x hx h))
    (fun i j k _ _ _ hij hjk x hx h => hjk x hx (hij x hx h))
  obtain ⟨⟨l, hl, hkl⟩, ⟨r, hr, hkr⟩⟩ := active k hk
  refine ⟨k, l, r, hk, hl, hr, ?_, ?_⟩
  · intro i hi
    by_cases heq : i = k
    · subst i; exact hkl
    · exact hL i (by omega) l hl hkl
  · intro i hi hin
    by_cases heq : i = k
    · subst i; exact hkr
    · exact hR i (by omega) hin r hr hkr

-- The capacity hypothesis counts any set of distinct active row indices
-- whose entries are holes at the named column. This is implied by the usual
-- bound on the number of holes in that column of the entire row group.
theorem sharpSpanDepth (H : Nat → Nat → Bool) (c n h : Nat) (hn : 0 < n)
    (hsep : NoInversion H n)
    (active : ∀ i, i < n → (∃ l, l ≤ c ∧ H i l = true) ∧
      (∃ r, c ≤ r ∧ H i r = true))
    (cap : ∀ (col : Nat) (rows : List Nat), rows.Nodup →
      (∀ i, i ∈ rows → i < n ∧ H i col = true) → rows.length ≤ h) :
    n + 1 ≤ 2 * h := by
  obtain ⟨k, l, r, hk, _, _, hL, hR⟩ := spanTwoColumns H c n hn hsep active
  have hp := cap l (List.range (k+1)) List.nodup_range (by
    intro i hi
    have hi' := List.mem_range.mp hi
    exact ⟨by omega, hL i (by omega)⟩)
  have hs := cap r (List.range' k (n-k)) (List.nodup_range' 1) (by
    intro i hi
    obtain ⟨j, hj, heq⟩ := List.mem_range'.mp hi
    simp at heq
    have hik : k ≤ i := by omega
    have hin : i < n := by omega
    exact ⟨hin, hR i hik hin⟩)
  rw [List.length_range] at hp
  rw [List.length_range'] at hs
  omega

-- Ordered OR compression of actual rows preserves the forbidden diagonal.
-- Here the group witnesses are supplied with their original order.
theorem orderedOrCompression (M : Nat → Nat → Bool) (G : Nat → Nat → Prop)
    (A : Nat → Nat → Bool)
    (diagFree : ∀ i j l r, i < j → l < r → M i l = true → M i r = false →
      M j l = false → M j r = true → False)
    (gorder : ∀ a b i j, a < b → G a i → G b j → i < j)
    (positive : ∀ a c, A a c = true → ∃ i, G a i ∧ M i c = true)
    (negative : ∀ a c, A a c = false → ∀ i, G a i → M i c = false) :
    ∀ a b l r, a < b → l < r → A a l = true → A a r = false →
      A b l = false → A b r = true → False := by
  intro a b l r hab hlr h1 h2 h3 h4
  obtain ⟨i, hi, hli⟩ := positive a l h1
  obtain ⟨j, hj, hrj⟩ := positive b r h4
  exact diagFree i j l r (gorder a b i j hab hi hj) hlr hli
    (negative a r h2 i hi) (negative b l h3 j hj) hrj

-- In a group, restrict to columns whose OR is positive; an absent bit of M
-- is then a hole. Distinct exclusive holes in inverted order are forbidden.
theorem positiveHoleNoInversion (M : Nat → Nat → Bool) (A : Nat → Bool)
    (diagFree : ∀ i j l r, i < j → l < r → M i l = true → M i r = false →
      M j l = false → M j r = true → False) (n : Nat) :
    NoInversion (fun i c => A c && !M i c) n := by
  intro i j l r hij _ hlr hir hjl
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at hir hjl ⊢
  by_cases hil : M i l = false
  · exact Or.inl ⟨hjl.1, hil⟩
  · have hil' : M i l = true := by cases h : M i l <;> simp_all
    right
    refine ⟨hir.1, ?_⟩
    cases hjr : M j r with
    | false => rfl
    | true => exact False.elim (diagFree i j l r hij hlr hil' hir.2 hjl.2 hjr)

-- The span is empty for a hole-free row. In every other case, both an actual
-- hole to its left and one to its right witness each covered coordinate.
def InSpan (H : Nat → Nat → Bool) (i c : Nat) : Prop :=
  (∃ l, l ≤ c ∧ H i l = true) ∧ (∃ r, c ≤ r ∧ H i r = true)

theorem holeInSpan (H : Nat → Nat → Bool) (i c : Nat) (h : H i c = true) :
    InSpan H i c := ⟨⟨c, Nat.le_refl _, h⟩, ⟨c, Nat.le_refl _, h⟩⟩

-- Outside the span the actual bit agrees with the OR baseline.
theorem outsideSpanAgrees (M : Nat → Nat → Bool) (A : Nat → Bool)
    (i c : Nat) (baseline : M i c = true → A c = true)
    (outside : ¬ InSpan (fun r x => A x && !M r x) i c) : M i c = A c := by
  cases hA : A c <;> cases hM : M i c <;> simp_all
  · exact False.elim (outside (holeInSpan (fun r x => A x && !M r x) i c (by simp [hA, hM])))

#print axioms leastWitness
#print axioms orderedPivot
#print axioms spanPairCover
#print axioms spanTwoColumns
#print axioms sharpSpanDepth
#print axioms orderedOrCompression
#print axioms positiveHoleNoInversion
#print axioms holeInSpan
#print axioms outsideSpanAgrees
end CloneSpansAgent14
