import Std

namespace StrictSeedK33

-- Explicit 3-bit universe: the four masks of cardinality at least two.
abbrev Mask := Fin 8
abbrev Color := Fin 3

def sees (m : Mask) (q : Color) : Prop := m.val / (2 ^ q.val) % 2 = 1

def large (m : Mask) : Prop := m.val = 3 ∨ m.val = 5 ∨ m.val = 6 ∨ m.val = 7

instance (m : Mask) (q : Color) : Decidable (sees m q) := by unfold sees; infer_instance
instance (m : Mask) : Decidable (large m) := by unfold large; infer_instance

def pair (q : Color) : Mask :=
  if q.val = 0 then 6 else if q.val = 1 then 5 else 3

theorem large_classify (m : Mask) (h : large m) :
    m = 7 ∨ ∃ q : Color, m = pair q := by
  rcases h with h | h | h | h
  · right; exact ⟨2, Fin.ext h⟩
  · right; exact ⟨1, Fin.ext h⟩
  · right; exact ⟨0, Fin.ext h⟩
  · left; exact Fin.ext h

theorem full_sees : ∀ q : Color, sees 7 q := by decide

theorem pair_sees : ∀ q r : Color, sees (pair q) r ↔ r ≠ q := by decide

theorem pair_distinct : ∀ q r : Color, pair q = pair r → q = r := by decide

theorem large_two : ∀ m : Mask, large m →
    ∃ p q : Color, p ≠ q ∧ sees m p ∧ sees m q := by decide

-- If no two different proper masks occur, two colors are universal.
theorem common_two {A : Type} (f : A → Mask)
    (hl : ∀ a, large (f a))
    (hone : ∀ a b q r, f a = pair q → f b = pair r → q = r) :
    ∃ p q : Color, p ≠ q ∧ (∀ a, sees (f a) p) ∧ (∀ a, sees (f a) q) := by
  classical
  by_cases h : ∃ a q, f a = pair q
  · obtain ⟨a, r, ha⟩ := h
    have hothers : ∀ r : Color, ∃ p q : Color, p ≠ q ∧ p ≠ r ∧ q ≠ r := by decide
    obtain ⟨p, q, hpq, hpr, hqr⟩ := hothers r
    have hu : ∀ x : A, f x = 7 ∨ f x = pair r := by
      intro x
      rcases large_classify (f x) (hl x) with hf | ⟨s, hs⟩
      · exact Or.inl hf
      · have hrs := hone a x r s ha hs
        exact Or.inr (hrs ▸ hs)
    refine ⟨p, q, hpq, ?_, ?_⟩
    · intro x; rcases hu x with hx | hx
      · rw [hx]; exact full_sees p
      · rw [hx]; exact (pair_sees r p).2 hpr
    · intro x; rcases hu x with hx | hx
      · rw [hx]; exact full_sees q
      · rw [hx]; exact (pair_sees r q).2 hqr
  · refine ⟨0, 1, by decide, ?_, ?_⟩
    · intro a; rcases large_classify (f a) (hl a) with hf | ⟨q,hq⟩
      · rw [hf]; exact full_sees 0
      · exact (h ⟨a,q,hq⟩).elim
    · intro a; rcases large_classify (f a) (hl a) with hf | ⟨q,hq⟩
      · rw [hf]; exact full_sees 1
      · exact (h ⟨a,q,hq⟩).elim

-- If at least one proper pair type is missing, some color is universal.
theorem common_one {B : Type} (f : B → Mask) (hl : ∀ b, large (f b))
    (hmiss : ¬ ∀ q : Color, ∃ b : B, f b = pair q) :
    ∃ q : Color, ∀ b, sees (f b) q := by
  classical
  by_cases hn : ∃ q : Color, ∀ b, sees (f b) q
  · exact hn
  · exfalso
    apply hmiss
    intro q
    by_cases hq : ∃ b : B, f b = pair q
    · exact hq
    · exfalso
      apply hn
      refine ⟨q, ?_⟩
      intro b
      rcases large_classify (f b) (hl b) with hf | ⟨r, hr⟩
      · rw [hf]; exact full_sees q
      · rw [hr]; apply (pair_sees r q).2
        intro eq
        exact hq ⟨b, eq ▸ hr⟩

theorem large_other (m : Mask) (h : large m) (q0 : Color) :
    ∃ q : Color, q ≠ q0 ∧ sees m q := by
  obtain ⟨p,q,hpq,hp,hq⟩ := large_two m h
  by_cases e : p = q0
  · exact ⟨q, fun h' => hpq (e.trans h'.symm), hq⟩
  · exact ⟨p,e,hp⟩

-- The exact mixed case after the graph-theoretic forest/codegree bridges.
theorem mixed_no_small {A B : Type}
    (ap : A → Mask) (bq : B → Mask)
    (aq : A → Option Color) (bp : B → Option Color)
    (hA : ∀ a, large (ap a)) (hB : ∀ b, large (bq b))
    (hone : ∀ a b p r, ap a = pair p → ap b = pair r → p = r)
    (hmiss : ¬ ∀ q : Color, ∃ b : B, bq b = pair q)
    (noMark : ∀ q0, (∀ b, sees (bq b) q0) → ∀ a, aq a ≠ some q0)
    (otherMarks : ∀ q0, (∀ b, sees (bq b) q0) →
      ∀ q, q ≠ q0 → ∃ a, aq a = some q)
    (second : ∀ p q, (∀ a, aq a ≠ some q) → ∃ b, bp b = some p)
    (noK4 : ∀ a b p q, sees (ap a) p → sees (bq b) q →
      aq a = some q → bp b = some p → False) : False := by
  obtain ⟨p, _, _, hp, _⟩ := common_two ap hA hone
  obtain ⟨q0, hq0⟩ := common_one bq hB hmiss
  obtain ⟨b, hb⟩ := second p q0 (noMark q0 hq0)
  obtain ⟨q, hne, hq⟩ := large_other (bq b) (hB b) q0
  obtain ⟨a, ha⟩ := otherMarks q0 hq0 q hne
  exact noK4 a b p q (hp a) hq ha hb

theorem choose_unmarked (p q : Color) (h : p ≠ q) (mark : Option Color) :
    ∃ r : Color, (r = p ∨ r = q) ∧ mark ≠ some r := by
  classical
  by_cases e : mark = some p
  · refine ⟨q, Or.inr rfl, ?_⟩
    intro eq; exact h (Option.some.inj (e.symm.trans eq))
  · exact ⟨p, Or.inl rfl, e⟩

-- One universal small-mask vertex: both large sides are independent.
theorem mixed_one_small {A B : Type}
    (ap : A → Mask) (bq : B → Mask)
    (aq : A → Option Color) (bp : B → Option Color)
    (up uq : Option Color)
    (hA : ∀ a, large (ap a)) (hB : ∀ b, large (bq b))
    (honeA : ∀ a b p r, ap a = pair p → ap b = pair r → p = r)
    (honeB : ∀ a b p r, bq a = pair p → bq b = pair r → p = r)
    (bMark : ∀ p, (∀ a, sees (ap a) p) → up ≠ some p → ∃ b, bp b = some p)
    (aMark : ∀ q, (∀ b, sees (bq b) q) → uq ≠ some q → ∃ a, aq a = some q)
    (noK4 : ∀ a b p q, sees (ap a) p → sees (bq b) q →
      aq a = some q → bp b = some p → False) : False := by
  obtain ⟨p1,p2,hp,hp1,hp2⟩ := common_two ap hA honeA
  obtain ⟨q1,q2,hq,hq1,hq2⟩ := common_two bq hB honeB
  obtain ⟨p,hp',hup⟩ := choose_unmarked p1 p2 hp up
  obtain ⟨q,hq',huq⟩ := choose_unmarked q1 q2 hq uq
  have hpall : ∀ a, sees (ap a) p := by
    intro a; rcases hp' with h|h <;> subst p <;> first | exact hp1 a | exact hp2 a
  have hqall : ∀ b, sees (bq b) q := by
    intro b; rcases hq' with h|h <;> subst q <;> first | exact hq1 b | exact hq2 b
  obtain ⟨b,hb⟩ := bMark p hpall hup
  obtain ⟨a,ha⟩ := aMark q hqall huq
  exact noK4 a b p q (hpall a) (hqall b) ha hb

-- Forest degree sum: at least two external incidences/marks per component.
theorem forest_deficit (n e m : Int) (ht : e = n - 1)
    (hd : 2*n ≤ 2*e + m) : 2 ≤ m := by omega

-- Sum over the three links, each external edge counted twice.
theorem triple_external (u T : Int) (h : 6*u ≤ 2*T) : 3*u ≤ T := by omega

-- Product bound for three positive multiplicities, with no upper bound.
theorem product_lower (a b c : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) :
    a + b + c ≤ a*b*c + 2 := by
  obtain ⟨a', rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨b', rfl⟩ := Nat.exists_eq_add_of_le hb
  obtain ⟨c', rfl⟩ := Nat.exists_eq_add_of_le hc
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem pure_no_small (a b c u T f : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hu : 1 ≤ u)
    (ht : 3*u ≤ T) (hf : a*b*c ≤ f)
    (hr : f+T+2 ≤ a+b+c+2*u) : False := by
  have h := product_lower a b c ha hb hc
  omega

-- Expand the sum of three link cycle ranks and the triangle rank inequality.
theorem rank_assembly (nW u T E N f eW eSum nSum cSum : Int)
    (hw : eW = nW-u) (he : eSum = 3*eW+2*T+E)
    (hn : nSum = 3*nW+2*N) (hc : 3 ≤ cSum)
    (hr : f+eSum-nSum+cSum ≤ eW+T+E-nW-N+1) :
    f+T+2 ≤ N+2*u := by omega

-- One small-mask vertex: local rank lower bounds aggregate to at least M.
theorem pure_one_small (M m0 m1 m2 z0 z1 z2 beta : Int)
    (hm : 2*M ≤ m0+m1+m2)
    (h0 : m0 ≤ 2*z0) (h1 : m1 ≤ 2*z1) (h2 : m2 ≤ 2*z2)
    (hs : z0+z1+z2 ≤ beta) (hb : beta < M) : False := by omega

end StrictSeedK33

#print axioms StrictSeedK33.large_classify
#print axioms StrictSeedK33.full_sees
#print axioms StrictSeedK33.pair_sees
#print axioms StrictSeedK33.pair_distinct
#print axioms StrictSeedK33.large_two
#print axioms StrictSeedK33.common_two
#print axioms StrictSeedK33.common_one
#print axioms StrictSeedK33.large_other
#print axioms StrictSeedK33.mixed_no_small
#print axioms StrictSeedK33.choose_unmarked
#print axioms StrictSeedK33.mixed_one_small
#print axioms StrictSeedK33.forest_deficit
#print axioms StrictSeedK33.triple_external
#print axioms StrictSeedK33.product_lower
#print axioms StrictSeedK33.pure_no_small
#print axioms StrictSeedK33.pure_one_small
#print axioms StrictSeedK33.rank_assembly
