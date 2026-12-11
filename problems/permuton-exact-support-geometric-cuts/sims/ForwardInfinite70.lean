import Std

/-! Logical core of the unbounded positive-jump transport theorem.
    Predicates stand for Borel sets; `NullIdeal` axiomatizes only the
    countable-union and monotonicity laws of finite-measure null sets.
    The manuscript proves the Radon--Nikodym and measure constructions. -/
namespace ForwardInfinite70

universe u
variable {X : Type u}

def it (T : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => it T n (T x)

@[simp] theorem it_zero (T : X → X) (x : X) : it T 0 x = x := rfl
@[simp] theorem it_succ (T : X → X) (n : Nat) (x : X) :
    it T (n+1) x = it T n (T x) := rfl

theorem it_add (T : X → X) (m n : Nat) (x : X) :
    it T (m+n) x = it T m (it T n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    change it T (m+n) (T x) = it T m (it T n (T x))
    exact ih (T x)

def sweep (T : X → X) (B : X → Prop) (x : X) : Prop :=
  ∃ n : Nat, B (it T n x)

def lastVisit (T : X → X) (B : X → Prop) (x : X) : Prop :=
  B x ∧ ∀ n : Nat, 0 < n → ¬ B (it T n x)

def lateHit (T : X → X) (B : X → Prop) (a : Nat) (x : X) : Prop :=
  ∃ n : Nat, a ≤ n ∧ B (it T n x)

theorem backward_sweep (T : X → X) (B : X → Prop) (x : X)
    (h : sweep T B (T x)) : sweep T B x := by
  obtain ⟨n, hn⟩ := h
  exact ⟨n+1, hn⟩

theorem sweep_boundary (T : X → X) (B : X → Prop) (x : X) :
    (sweep T B x ∧ ¬ sweep T B (T x)) ↔ lastVisit T B x := by
  constructor
  · rintro ⟨⟨n, hn⟩, hno⟩
    have hb : B x := by
      cases n with
      | zero => exact hn
      | succ n => exact False.elim (hno ⟨n, hn⟩)
    refine ⟨hb, ?_⟩
    intro n hp hn
    cases n with
    | zero => omega
    | succ n => exact hno ⟨n, hn⟩
  · rintro ⟨hb, hn⟩
    refine ⟨⟨0,hb⟩, ?_⟩
    rintro ⟨n,h⟩
    exact hn (n+1) (by omega) h

theorem last_visit_wandering (T : X → X) (B : X → Prop) (x : X)
    (m n : Nat) (h : m < n) (hm : lastVisit T B (it T m x)) :
    ¬ lastVisit T B (it T n x) := by
  intro hn
  have hpos : 0 < n-m := by omega
  have heq : n-m+m = n := by omega
  have hbad : B (it T (n-m) (it T m x)) := by
    rw [← it_add, heq]
    exact hn.1
  exact hm.2 (n-m) hpos hbad

theorem late_hit_decreases (T : X → X) (W : X → Prop) (n j : Nat)
    (hj : 0 < j) (x : X) (h : lateHit T W n (it T j x)) :
    lateHit T W (n+1) x := by
  obtain ⟨k,hk,hW⟩ := h
  refine ⟨k+j, by omega, ?_⟩
  rw [it_add]
  exact hW

theorem no_late_hits_forever (T : X → X) (W : X → Prop) (x : X)
    (hw : ∀ m n : Nat, m < n → W (it T m x) → ¬ W (it T n x)) :
    ¬ ∀ a : Nat, lateHit T W a x := by
  intro h
  obtain ⟨m,_,hm⟩ := h 0
  obtain ⟨n,hn,hnW⟩ := h (m+1)
  exact hw m n (by omega) hm hnW

-- A set with no returns at positive multiples of g has at most one hit
-- in each residue class along any orbit. The argument is for arbitrary g.
theorem power_residue_obstruction (T : X → X) (B : X → Prop)
    (g m n : Nat) (_hg : 0 < g) (hmn : m < n)
    (hmod : m % g = n % g) (x : X)
    (hw : ∀ y, B y → ∀ k : Nat, 0 < k → ¬ B (it T (g*k) y))
    (hm : B (it T m x)) : ¬ B (it T n x) := by
  intro hn
  have hd : n-m = g*(n/g-m/g) := by
    have h1 := Nat.mod_add_div m g
    have h2 := Nat.mod_add_div n g
    have hq : m/g ≤ n/g := Nat.div_le_div_right (Nat.le_of_lt hmn)
    rw [Nat.mul_sub_left_distrib]
    omega
  have hk : 0 < n/g-m/g := by
    apply Classical.byContradiction
    intro h
    have hh : n/g-m/g = 0 := by omega
    rw [hh, Nat.mul_zero] at hd
    omega
  have heq : g*(n/g-m/g)+m = n := by omega
  apply hw (it T m x) hm (n/g-m/g) hk
  rw [← it_add, heq]
  exact hn

structure NullIdeal (X : Type u) where
  null : (X → Prop) → Prop
  mono : ∀ {A B}, (∀ x, A x → B x) → null B → null A
  union : ∀ (A : Nat → X → Prop), (∀ n, null (A n)) → null (fun x => ∃ n, A n x)

def nonsingular (L : NullIdeal X) (T : X → X) : Prop :=
  ∀ B, L.null B → L.null (fun x => B (T x))

def invariantAE (L : NullIdeal X) (T : X → X) (B : X → Prop) : Prop :=
  L.null (fun x => ¬ (B x ↔ B (T x)))

theorem sweep_invariant (L : NullIdeal X) (T : X → X) (B : X → Prop)
    (h : L.null (lastVisit T B)) : invariantAE L T (sweep T B) := by
  classical
  apply L.mono _ h
  intro x hx
  have hback : sweep T B (T x) → sweep T B x := backward_sweep T B x
  have hpair : sweep T B x ∧ ¬ sweep T B (T x) := by
    by_cases h1 : sweep T B x
    · refine ⟨h1, ?_⟩
      intro h2
      exact hx ⟨fun _ => h2, hback⟩
    · exact False.elim (hx ⟨fun hh => False.elim (h1 hh), hback⟩)
  exact (sweep_boundary T B x).mp hpair

theorem preimage_iter_null (L : NullIdeal X) (T : X → X)
    (hs : nonsingular L T) (B : X → Prop) (h : L.null B) (n : Nat) :
    L.null (fun x => B (it T n x)) := by
  induction n with
  | zero => exact h
  | succ n ih => exact hs _ ih

-- All sweep points outside the preimages of the no-return set have
-- arbitrarily late hits. This is the core of tail-jump completeness.
theorem arbitrarily_late (T : X → X) (B : X → Prop) (x : X)
    (h : sweep T B x) (hgood : ∀ k : Nat, ¬ lastVisit T B (it T k x)) :
    ∀ a : Nat, lateHit T B a x := by
  classical
  intro a
  induction a with
  | zero =>
    obtain ⟨n,hn⟩ := h
    exact ⟨n, Nat.zero_le n, hn⟩
  | succ a ih =>
    obtain ⟨n,hn,hB⟩ := ih
    by_cases hh : a < n
    · exact ⟨n, by omega, hB⟩
    · have hnext : ∃ k : Nat, 0 < k ∧ B (it T k (it T n x)) := by
        apply Classical.byContradiction
        intro hnone
        apply hgood n
        refine ⟨hB, ?_⟩
        intro k hk hBk
        exact hnone ⟨k,hk,hBk⟩
      obtain ⟨k,hk,hBk⟩ := hnext
      refine ⟨k+n, by omega, ?_⟩
      rw [it_add]
      exact hBk

theorem sweep_tail_gap_null (L : NullIdeal X) (T : X → X)
    (hs : nonsingular L T) (B : X → Prop)
    (h : L.null (lastVisit T B)) (a : Nat) :
    L.null (fun x => sweep T B x ∧ ¬ lateHit T B a x) := by
  classical
  have hbad : L.null (fun x => ∃ k : Nat, lastVisit T B (it T k x)) :=
    L.union _ (fun k => preimage_iter_null L T hs _ h k)
  apply L.mono _ hbad
  intro x hx
  apply Classical.byContradiction
  intro hnone
  apply hx.2
  apply arbitrarily_late T B x hx.1 _ a
  intro k hk
  exact hnone ⟨k,hk⟩

-- The residual contradiction: if target mass is concentrated on B,
-- no remaining tail jump reaches B, and residuals agree on invariant
-- sets, then target mass is zero. All assumptions are precise null-set
-- consequences of the RN greedy matching construction in the manuscript.
theorem greedy_residual_zero (L R S : NullIdeal X) (T : X → X)
    (hs : nonsingular L T) (B : X → Prop) (a : Nat)
    (hrec : L.null (lastVisit T B))
    (hdom : ∀ A, L.null A → R.null A)
    (hno : ∀ n : Nat, a ≤ n → R.null (fun x => B (it T n x)))
    (hbal : ∀ A, invariantAE L T A → R.null A → S.null A)
    (hsupp : S.null (fun x => ¬ B x)) : S.null (fun _ => True) := by
  classical
  have hlate : R.null (lateHit T B a) := by
    apply R.mono (B := fun x => ∃ k : Nat, B (it T (a+k) x))
    · intro x hx
      obtain ⟨n,hn,hBn⟩ := hx
      refine ⟨n-a, ?_⟩
      have heq : a+(n-a) = n := by omega
      simpa [heq] using hBn
    · exact R.union _ (fun k => hno (a+k) (by omega))
  have hgap : R.null (fun x => sweep T B x ∧ ¬ lateHit T B a x) :=
    hdom _ (sweep_tail_gap_null L T hs B hrec a)
  have hD : R.null (sweep T B) := by
    apply R.mono (B := fun x => ∃ n : Nat,
      (if n = 0 then lateHit T B a x else sweep T B x ∧ ¬ lateHit T B a x))
    · intro x hx
      by_cases h : lateHit T B a x
      · exact ⟨0, by simpa using h⟩
      · exact ⟨1, by simpa using And.intro hx h⟩
    · apply R.union
      intro n
      by_cases hn : n=0
      · simpa [hn] using hlate
      · simpa [hn] using hgap
  have hSD : S.null (sweep T B) := hbal _ (sweep_invariant L T B hrec) hD
  apply S.mono (B := fun x => ∃ n : Nat,
      (if n = 0 then sweep T B x else ¬ B x))
  · intro x _
    by_cases h : B x
    · exact ⟨0, by simpa using (show sweep T B x from ⟨0,h⟩)⟩
    · exact ⟨1, by simpa using h⟩
  · apply S.union
    intro n
    by_cases hn : n=0
    · simpa [hn] using hSD
    · simpa [hn] using hsupp

#print axioms it_add
#print axioms sweep_boundary
#print axioms last_visit_wandering
#print axioms late_hit_decreases
#print axioms no_late_hits_forever
#print axioms power_residue_obstruction
#print axioms sweep_invariant
#print axioms arbitrarily_late
#print axioms sweep_tail_gap_null
#print axioms greedy_residual_zero

end ForwardInfinite70
