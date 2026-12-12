import Std

namespace TightLift87

/-- Equality of an unordered pair, with repetitions retained. -/
def PairEq (a b c d : Nat) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

/-- At a first-supported unit axis, each unit lift of a two-gap block
    has one of the three displayed eigenvalue pairs. -/
inductive LiftShape where
  | early   -- (j,j+1)
  | scalar  -- (j+1,j+1)
  | late    -- (j+1,j+2)
  deriving DecidableEq

def labels (a b c : Nat) : LiftShape → Nat × Nat
  | .early => (a,b)
  | .scalar => (b,b)
  | .late => (b,c)

theorem middle_collision {a b c : Nat} {s : LiftShape}
    (h : PairEq a c (labels a b c s).1 (labels a b c s).2) :
    a = b ∨ b = c := by
  cases s <;> simp [labels, PairEq] at h <;> omega

theorem separated_forces_early {a b c : Nat} {s : LiftShape}
    (h : PairEq a c (labels a b c s).1 (labels a b c s).2)
    (ne : a ≠ b) : s = .early := by
  cases s <;> simp [labels, PairEq] at h ⊢ <;> omega

theorem separated_forces_next_equal {a b c : Nat} {s : LiftShape}
    (h : PairEq a c (labels a b c s).1 (labels a b c s).2)
    (ne : a ≠ b) : b = c := by
  rcases middle_collision h with h | h
  · exact False.elim (ne h)
  · exact h

/-- The two Boolean entries indicate nonzero projections at the tight grade. -/
structure Proj where
  zero : Bool
  one : Bool
  deriving DecidableEq

def nonempty (p : Proj) : Prop := p.zero = true ∨ p.one = true

def disjoint (p q : Proj) : Prop :=
  ¬ (p.zero = true ∧ q.zero = true) ∧
  ¬ (p.one = true ∧ q.one = true)

theorem three_not_disjoint (p q r : Proj)
    (hp : nonempty p) (hq : nonempty q) (hr : nonempty r) :
    ¬ (disjoint p q ∧ disjoint p r ∧ disjoint q r) := by
  cases p with | mk a b =>
  cases q with | mk c d =>
  cases r with | mk e f =>
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp_all [nonempty, disjoint]

/-- Nonempty disjoint projections of two lifted subwords are opposite pure lines. -/
theorem opposite_pure (p q : Proj) (hp : nonempty p) (hq : nonempty q)
    (h : disjoint p q) :
    (p.zero = true ∧ p.one = false ∧ q.zero = false ∧ q.one = true) ∨
    (p.zero = false ∧ p.one = true ∧ q.zero = true ∧ q.one = false) := by
  cases p with | mk a b =>
  cases q with | mk c d =>
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [nonempty, disjoint]

/-- A common tight sheet for two disjoint subwords is impossible by the product
    argument.  The pure axis case has a fixed opposite sheet; the mixed case
    has both sheets and is included. -/
theorem fixed_sheet_collision (a b c : Nat) (s t : LiftShape)
    (hs : PairEq a c (labels a b c s).1 (labels a b c s).2)
    (ht : PairEq a c (labels a b c t).1 (labels a b c t).2)
    (noTwoEarly : ¬ (s = .early ∧ t = .early)) : a = b := by
  by_cases h : a = b
  · exact h
  · exact False.elim (noTwoEarly ⟨separated_forces_early hs h, separated_forces_early ht h⟩)

/-- The prefix equality forced by two disjoint singleton and two disjoint
    length-two subwords in a four-factor gap-two terminal. -/
theorem terminal_prefix (f : Nat → Nat) (s₁ t₁ s₂ t₂ : LiftShape)
    (h₁ : PairEq (f 1) (f 3) (labels (f 1) (f 2) (f 3) s₁).1
      (labels (f 1) (f 2) (f 3) s₁).2)
    (k₁ : PairEq (f 1) (f 3) (labels (f 1) (f 2) (f 3) t₁).1
      (labels (f 1) (f 2) (f 3) t₁).2)
    (h₂ : PairEq (f 2) (f 4) (labels (f 2) (f 3) (f 4) s₂).1
      (labels (f 2) (f 3) (f 4) s₂).2)
    (k₂ : PairEq (f 2) (f 4) (labels (f 2) (f 3) (f 4) t₂).1
      (labels (f 2) (f 3) (f 4) t₂).2)
    (n₁ : ¬ (s₁ = .early ∧ t₁ = .early))
    (n₂ : ¬ (s₂ = .early ∧ t₂ = .early)) :
    f 1 = f 2 ∧ f 2 = f 3 :=
  ⟨fixed_sheet_collision _ _ _ _ _ h₁ k₁ n₁,
   fixed_sheet_collision _ _ _ _ _ h₂ k₂ n₂⟩

/-- If a lift's eigenvalue pair lies in [j,j+k], and the residue of grade j
    is separated from all later grades in that interval, the lift is tight. -/
theorem isolated_residue_tight (f : Nat → Nat) (j k l h : Nat)
    (lo : j ≤ l) (ord : l ≤ h) (hi : h ≤ j+k)
    (sep : ∀ i, j < i → i ≤ j+k → f i ≠ f j)
    (eq : PairEq (f j) (f (j+2)) (f l) (f h)) : l = j := by
  by_cases hn : l = j
  · exact hn
  · have jl : j < l := by omega
    have jh : j < h := by omega
    have hl : l ≤ j+k := by omega
    rcases eq with ⟨e,_⟩ | ⟨e,_⟩
    · exact False.elim (sep l jl hl e.symm)
    · exact False.elim (sep h jh hi e.symm)

theorem terminal_scalar_collision {a b : Nat} (h : PairEq a b a a) : b = a := by
  rcases h with ⟨_,h⟩ | ⟨_,h⟩ <;> exact h

#print axioms middle_collision
#print axioms separated_forces_early
#print axioms separated_forces_next_equal
#print axioms three_not_disjoint
#print axioms opposite_pure
#print axioms fixed_sheet_collision
#print axioms terminal_prefix
#print axioms isolated_residue_tight
#print axioms terminal_scalar_collision

end TightLift87
