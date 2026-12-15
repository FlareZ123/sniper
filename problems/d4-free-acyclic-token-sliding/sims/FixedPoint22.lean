import Std

/-! Abstract finite monotone descent and explicit local-wrap fixed points.
The graph-independent theorem is instantiated by the ordered lifted tuples in
the companion manuscript. All order and rank assumptions are explicit. -/
namespace FixedPoint22

universe u

inductive Iter {V : Type u} (f : V → V) : V → V → Prop where
  | refl (a : V) : Iter f a a
  | cons {a b : V} : Iter f (f a) b → Iter f a b

structure Model (V : Type u) where
  le : V → V → Prop
  le_refl : ∀ a, le a a
  le_trans : ∀ {a b c}, le a b → le b c → le a c
  le_antisymm : ∀ {a b}, le a b → le b a → a = b
  rank : V → Nat
  rank_strict : ∀ {a b}, le a b → a ≠ b → rank a < rank b
  donor : V → Int
  limit : Int
  step : V → V
  seed : Int → V
  fixedDonor : Int → Prop
  donor_mono : ∀ {a b}, le a b → donor a ≤ donor b
  step_mono : ∀ {a b}, donor b ≤ limit → le a b → le (step a) (step b)
  donor_noninc : ∀ a, donor a ≤ limit → donor (step a) ≤ donor a
  descends_after : ∀ a, donor a ≤ limit → le (step (step a)) (step a)
  seed_mono : ∀ {d e}, d ≤ e → le (seed d) (seed e)
  seed_below : ∀ a, donor a ≤ limit → le (seed (donor a)) (step a)
  fixed_seed : ∀ d, fixedDonor d → donor (seed d) = d ∧ step (seed d) = seed d
  classify_fixed : ∀ a, donor a ≤ limit → step a = a →
    fixedDonor (donor a) ∧ a = seed (donor a)

namespace Model
variable {V : Type u} (M : Model V)

/-- Starting at a decreasing state, iteration terminates at a fixed point. -/
theorem exists_terminal (a : V) (ha : M.donor a ≤ M.limit)
    (hd : M.le (M.step a) a) :
    ∃ b, Iter M.step a b ∧ M.step b = b := by
  have aux : ∀ n : Nat, ∀ x : V, M.rank x = n →
      M.donor x ≤ M.limit → M.le (M.step x) x →
      ∃ b, Iter M.step x b ∧ M.step b = b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x hx hdom hdown
      by_cases heq : M.step x = x
      · exact ⟨x, Iter.refl x, heq⟩
      · have hr : M.rank (M.step x) < n := by
          rw [← hx]
          exact M.rank_strict hdown heq
        obtain ⟨b,hpath,hfix⟩ := ih (M.rank (M.step x)) hr (M.step x) rfl
          (Int.le_trans (M.donor_noninc x hdom) hdom) (M.descends_after x hdom)
        exact ⟨b, Iter.cons hpath,hfix⟩
  exact aux (M.rank a) a rfl ha hd

/-- Every iterated state remains within the donor limit and below initial donor. -/
theorem donor_along {a b : V} (ha : M.donor a ≤ M.limit)
    (h : Iter M.step a b) : M.donor b ≤ M.donor a := by
  induction h with
  | refl => exact Int.le_refl _
  | @cons a b path ih =>
    exact Int.le_trans (ih (Int.le_trans (M.donor_noninc a ha) ha))
      (M.donor_noninc a ha)

/-- A fixed seed below the first state stays below every iterated state. -/
theorem fixed_lower_along {a b t : V} (ha : M.donor a ≤ M.limit)
    (ht : M.step t = t) (hle : M.le t a)
    (h : Iter M.step a b) : M.le t b := by
  induction h with
  | refl => exact hle
  | @cons a b path ih =>
    have hd := M.donor_noninc a ha
    have hb : M.le t (M.step a) := by
      have z := M.step_mono ha hle
      rwa [ht] at z
    exact ih (Int.le_trans hd ha) hb

/-- Largest fixed donor no greater than the initial donor is exactly the terminal.
This includes arbitrary starts whose first step is not yet a decrease. -/
theorem terminal_formula (a : V) (e : Int)
    (ha : M.donor a ≤ M.limit) (he : M.fixedDonor e)
    (hle : e ≤ M.donor a)
    (hmax : ∀ d, M.fixedDonor d → d ≤ M.donor a → d ≤ e) :
    Iter M.step (M.step a) (M.seed e) ∧ M.step (M.seed e) = M.seed e ∧
    ∀ b, Iter M.step (M.step a) b → M.step b = b → b = M.seed e := by
  have hdom : M.donor (M.step a) ≤ M.limit :=
    Int.le_trans (M.donor_noninc a ha) ha
  have hs := M.fixed_seed e he
  have hlow : M.le (M.seed e) (M.step a) :=
    M.le_trans (M.seed_mono hle) (M.seed_below a ha)
  have unique : ∀ b, Iter M.step (M.step a) b → M.step b = b → b = M.seed e := by
    intro b hpath hfix
    have hdb : M.donor b ≤ M.donor a :=
      Int.le_trans (M.donor_along hdom hpath) (M.donor_noninc a ha)
    obtain ⟨hfd,hshape⟩ := M.classify_fixed b (Int.le_trans hdb ha) hfix
    have hl := M.fixed_lower_along hdom hs.2 hlow hpath
    have hde : e ≤ M.donor b := by
      have z := M.donor_mono hl
      rwa [hs.1] at z
    have hbd : M.donor b ≤ e := hmax _ hfd hdb
    have heq : M.donor b = e := by omega
    rwa [heq] at hshape
  obtain ⟨b,hpath,hfix⟩ := M.exists_terminal (M.step a) hdom (M.descends_after a ha)
  have hb := unique b hpath hfix
  exact ⟨hb ▸ hpath, hs.2, unique⟩

end Model

section TupleScalars

/-- Strict increase forces the fixed wrapped prefix to be consecutive. -/
theorem fixed_tail {k : Nat} {A : Nat → Int} {h : Int}
    (inc : ∀ i, i+1 < k → A i < A (i+1))
    (fixed : ∀ i, i+1 < k → A (i+1) = max (A i) (h + (i : Int))) :
    ∀ i, i+1 < k → A (i+1) = h + (i : Int) := by
  intro i hi
  have hlt := inc i hi
  have heq := fixed i hi
  by_cases hm : A i ≤ h + (i : Int)
  · rwa [Int.max_eq_right hm] at heq
  · have hh : h + (i : Int) ≤ A i := by omega
    rw [Int.max_eq_left hh] at heq
    omega

/-- The nonminimal fixed donor condition is exactly a short block-sum bound.
The final two retained positions are in the preceding block iff the
penultimate is at or beyond its start. The k=2 first position is exceptional. -/
theorem fixed_donor_iff (b p : Int → Int) (d dmin r h y : Int) (k : Nat)
    (hk : 2 ≤ k) (hr : 1 ≤ r) (hd : dmin ≤ d)
    (index : ∀ x j, b x < j ↔ x < p j)
    (hy : y < p (d-r))
    (hlast : h + (k : Int) - 2 < p d)
    (hpen : (if k = 2 then y else h + (k : Int) - 3) < p d) :
    max (b (h + (k : Int) - 2))
      (max (b (if k = 2 then y else h + (k : Int) - 3) + 1) dmin) = d ↔
    d = dmin ∨ (3 ≤ k ∧ p (d-1) ≤ h + (k : Int) - 3) := by
  have hbLast := (index _ _).mpr hlast
  have hbPen := (index _ _).mpr hpen
  have hbY := (index _ _).mpr hy
  constructor
  · intro hm
    by_cases hdm : d = dmin
    · exact Or.inl hdm
    · right
      have hpenEq : b (if k = 2 then y else h + (k : Int) - 3) = d-1 := by
        omega
      have hk3 : 3 ≤ k := by
        by_cases hk2 : k = 2
        · simp [hk2] at hpenEq
          omega
        · omega
      have hne : k ≠ 2 := by omega
      rw [ite_eq_right hne] at hpenEq
      have hnot : ¬ h + (k : Int) - 3 < p (d-1) := by
        intro hh
        have z := (index _ _).mpr hh
        omega
      exact ⟨hk3, by omega⟩
  · intro hcase
    rcases hcase with hEq | ⟨hk3,hp⟩
    · omega
    · have hne : k ≠ 2 := by omega
      have hb : ¬ b (h + (k : Int) - 3) < d-1 := by
        intro hb
        have hh := (index _ _).mp hb
        omega
      simp only [ite_eq_right hne] at hbPen ⊢
      omega

/-- If h is a block start in the interior of a region, the preceding
position has width > k, forcing all clipped retained positions below p_d. -/
theorem clipped_capacity (k : Int) (h pd oldLast : Int)
    (hwidth : pd - h + 1 > k) (hold : oldLast < pd) :
    max oldLast (h+k-2) < pd := by omega

end TupleScalars

#print axioms Model.terminal_formula
#print axioms fixed_tail
#print axioms fixed_donor_iff
#print axioms clipped_capacity
end FixedPoint22
