import Lean

/- Independent rational certificate for survey Problem 24. The hypotheses on P
   are consequences of the literal real subsum definition of T (see manuscript).
   A concrete all-depths closed-hull predicate is supplied below.
   This file proves the rational membership assertions unconditionally; real
   topology and convergence of the infinite series are analytic. -/
namespace IntervalGerms92

structure Tile (P : Rat → Prop) : Prop where
  hull : ∀ x, P x → 0 ≤ x ∧ x ≤ 5/3
  split : ∀ x, P x ↔ P (4*x) ∨ P (4*x-2) ∨ P (4*x-3) ∨ P (4*x-5)
  zero : P 0


-- Literal finite closed hull approximants of the digit-set attractor.
-- At rational x, the real achievement set equals their intersection:
-- every expansion gives a path; conversely depth-n paths give finite sums
-- within (5/3)*4^(-n), hence the compact achievement set contains x.
def Approx : Nat → Rat → Prop
  | 0, x => 0 ≤ x ∧ x ≤ 5/3
  | n+1, x => Approx n (4*x) ∨ Approx n (4*x-2) ∨
             Approx n (4*x-3) ∨ Approx n (4*x-5)

def Member (x : Rat) : Prop := ∀ n, Approx n x

theorem approxNested (n : Nat) (x : Rat) : Approx (n+1) x → Approx n x := by
  induction n generalizing x with
  | zero =>
    intro h
    change 0 ≤ x ∧ x ≤ 5/3
    rcases h with h | h | h | h <;>
      change 0 ≤ _ ∧ _ ≤ 5/3 at h <;> grind
  | succ n ih =>
    intro h
    rcases h with h | h | h | h
    · exact Or.inl (ih _ h)
    · exact Or.inr (Or.inl (ih _ h))
    · exact Or.inr (Or.inr (Or.inl (ih _ h)))
    · exact Or.inr (Or.inr (Or.inr (ih _ h)))

theorem approxAntitone (m n : Nat) (h : m ≤ n) (x : Rat) :
    Approx n x → Approx m x := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact id
  | succ n ih =>
    intro ha
    by_cases hm : m = n+1
    · subst m; exact ha
    · exact ih (by omega) (approxNested n x ha)

theorem approxHull (n : Nat) (x : Rat) (h : Approx n x) : 0 ≤ x ∧ x ≤ 5/3 :=
  approxAntitone 0 n (Nat.zero_le n) x h

theorem approxZero (n : Nat) : Approx n 0 := by
  induction n with
  | zero => change 0 ≤ (0:Rat) ∧ (0:Rat) ≤ 5/3; grind
  | succ n ih =>
    apply Or.inl
    have he : (4*0:Rat) = 0 := by grind
    rwa [he]

theorem memberSplit (x : Rat) : Member x ↔ Member (4*x) ∨ Member (4*x-2) ∨
    Member (4*x-3) ∨ Member (4*x-5) := by
  constructor
  · intro hm
    classical
    apply Classical.byContradiction
    intro hn
    have h0 : ¬ Member (4*x) := fun h => hn (Or.inl h)
    have h2 : ¬ Member (4*x-2) := fun h => hn (Or.inr (Or.inl h))
    have h3 : ¬ Member (4*x-3) := fun h => hn (Or.inr (Or.inr (Or.inl h)))
    have h5 : ¬ Member (4*x-5) := fun h => hn (Or.inr (Or.inr (Or.inr h)))
    simp only [Member, Classical.not_forall] at h0 h2 h3 h5
    obtain ⟨n0,h0⟩ := h0
    obtain ⟨n2,h2⟩ := h2
    obtain ⟨n3,h3⟩ := h3
    obtain ⟨n5,h5⟩ := h5
    let N := n0+n2+n3+n5
    have h := hm (N+1)
    rcases h with h | h | h | h
    · exact h0 (approxAntitone n0 N (by dsimp [N]; omega) _ h)
    · exact h2 (approxAntitone n2 N (by dsimp [N]; omega) _ h)
    · exact h3 (approxAntitone n3 N (by dsimp [N]; omega) _ h)
    · exact h5 (approxAntitone n5 N (by dsimp [N]; omega) _ h)
  · intro h n
    have hs : Approx 1 x := by
      rcases h with h | h | h | h
      · exact Or.inl (h 0)
      · exact Or.inr (Or.inl (h 0))
      · exact Or.inr (Or.inr (Or.inl (h 0)))
      · exact Or.inr (Or.inr (Or.inr (h 0)))
    cases n with
    | zero => exact approxNested 0 x hs
    | succ n =>
      rcases h with h | h | h | h
      · exact Or.inl (h n)
      · exact Or.inr (Or.inl (h n))
      · exact Or.inr (Or.inr (Or.inl (h n)))
      · exact Or.inr (Or.inr (Or.inr (h n)))

-- A concrete inhabitant of the Tile interface; the theorem is not conditional
-- on any additional unproved rational membership assumptions.
theorem actualTile : Tile Member where
  hull := fun _ h => h 0
  split := memberSplit
  zero := approxZero

-- At least one of the two integer parts is present in every finite hull.
theorem coverApprox (n : Nat) (x : Rat) (hl : 0 ≤ x) (hu : x ≤ 1) :
    Approx n x ∨ Approx n (1+x) := by
  induction n generalizing x with
  | zero => left; change 0 ≤ x ∧ x ≤ 5/3; grind
  | succ n ih =>
    by_cases h1 : x < 1/4
    · have h := ih (4*x) (by grind) (by grind)
      rcases h with h | h
      · exact Or.inl (Or.inl h)
      · right; apply Or.inr; apply Or.inr; apply Or.inl
        have he : 4*(1+x)-3 = 1+4*x := by grind
        rwa [he]
    · by_cases h2 : x < 1/2
      · have h := ih (4*x-1) (by grind) (by grind)
        rcases h with h | h
        · right; apply Or.inr; apply Or.inr; apply Or.inr
          have he : 4*(1+x)-5 = 4*x-1 := by grind
          rwa [he]
        · left; apply Or.inl
          have he : 1+(4*x-1) = 4*x := by grind
          rwa [he] at h
      · by_cases h3 : x < 3/4
        · have h := ih (4*x-2) (by grind) (by grind)
          rcases h with h | h
          · exact Or.inl (Or.inr (Or.inl h))
          · right; apply Or.inr; apply Or.inr; apply Or.inr
            have he : 4*(1+x)-5 = 1+(4*x-2) := by grind
            rwa [he]
        · have h := ih (4*x-3) (by grind) (by grind)
          rcases h with h | h
          · exact Or.inl (Or.inr (Or.inr (Or.inl h)))
          · left; apply Or.inr; apply Or.inl
            have he : 1+(4*x-3) = 4*x-2 := by grind
            rwa [he] at h

theorem rApprox (n : Nat) : Approx n (2/3) := by
  induction n with
  | zero => change 0 ≤ (2/3:Rat) ∧ (2/3:Rat) ≤ 5/3; grind
  | succ n ih =>
    apply Or.inr; apply Or.inl
    have he : (4*(2/3)-2:Rat) = 2/3 := by grind
    rwa [he]

theorem centralInterval (x : Rat) (hl : 2/3 ≤ x) (hu : x ≤ 1) : Member x := by
  intro n
  by_cases he : x = 2/3
  · rw [he]; exact rApprox n
  · rcases coverApprox n x (by grind) hu with h | h
    · exact h
    · have h' := (approxHull n _ h).2; grind

namespace Tile

variable {P : Rat → Prop} (T : Tile P)
include T

-- Only the first block digit 0 is possible below 1/2.
theorem first0 (x : Rat) (hx : x < 1/2) : P x ↔ P (4*x) := by
  rw [T.split x]
  constructor
  · intro h
    rcases h with h | h | h | h
    · exact h
    · have h' := (T.hull _ h).1; grind
    · have h' := (T.hull _ h).1; grind
    · have h' := (T.hull _ h).1; grind
  · exact Or.inl

-- Only digit 2 is possible strictly between 5/12 and 3/4.
theorem first2 (x : Rat) (hl : 5/12 < x) (hu : x < 3/4) : P x ↔ P (4*x-2) := by
  rw [T.split x]
  constructor
  · intro h
    rcases h with h | h | h | h
    · have h' := (T.hull _ h).2; grind
    · exact h
    · have h' := (T.hull _ h).1; grind
    · have h' := (T.hull _ h).1; grind
  · exact fun h => Or.inr (Or.inl h)

-- Only digit 5 can occur above the upper hull of digit 3.
theorem first5 (x : Rat) (hx : 7/6 < x) : P x ↔ P (4*x-5) := by
  rw [T.split x]
  constructor
  · intro h
    rcases h with h | h | h | h
    · have h' := (T.hull _ h).2; grind
    · have h' := (T.hull _ h).2; grind
    · have h' := (T.hull _ h).2; grind
    · exact h
  · exact fun h => Or.inr (Or.inr (Or.inr h))

theorem centralGap (x : Rat) (hl : 5/12 < x) (hu : x < 1/2) : ¬ P x := by
  intro h
  have h' := (T.hull _ ((T.first0 x hu).mp h)).2
  grind

theorem rStep (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (2/3-z/4) ↔ P (2/3-z) := by
  have h := T.first2 (2/3-z/4) (by grind) (by grind)
  have heq : 4*(2/3-z/4)-2 = 2/3-z := by grind
  rwa [heq] at h

theorem bStep (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (1/3-z/16) ↔ P (1/3-z) := by
  have h0 := T.first0 (1/3-z/16) (by grind)
  have h5 := T.first5 (4*(1/3-z/16)) (by grind)
  have heq : 4*(4*(1/3-z/16))-5 = 1/3-z := by grind
  rw [heq] at h5
  exact h0.trans h5

theorem leftSmall (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (1/6-z/4) ↔ P (2/3-z) := by
  have h := T.first0 (1/6-z/4) (by grind)
  have heq : 4*(1/6-z/4) = 2/3-z := by grind
  rwa [heq] at h

theorem leftLarge (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (17/12-z/4) ↔ P (2/3-z) := by
  have h := T.first5 (17/12-z/4) (by grind)
  have heq : 4*(17/12-z/4)-5 = 2/3-z := by grind
  rwa [heq] at h

omit T

-- Exact repeated division, avoiding approximations or fixed-depth checking.
def quarter : Nat → Rat → Rat
  | 0, z => z
  | n+1, z => quarter n z / 4

theorem quarterBounds (n : Nat) (z : Rat) (hz : 0 < z) :
    0 < quarter n z ∧ quarter n z ≤ z := by
  induction n with
  | zero => simp [quarter, hz]
  | succ n ih =>
    simp only [quarter]
    obtain ⟨hp, hb⟩ := ih
    constructor <;> grind

theorem quarterAdd (j n : Nat) (z : Rat) :
    quarter (n+j) z = quarter j (quarter n z) := by
  induction j with
  | zero => simp [quarter]
  | succ j ih =>
    change quarter (n+j) z / 4 = quarter j (quarter n z) / 4
    rw [ih]

theorem quarterSub (j : Nat) (x y : Rat) :
    quarter j (x-y) = quarter j x - quarter j y := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [quarter, ih]; grind

include T

theorem rInvariant (n : Nat) (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (2/3-quarter n z) ↔ P (2/3-z) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hb := quarterBounds n z hz
    have h := T.rStep (quarter n z) hb.1 (by grind)
    exact h.trans ih

theorem bInvariant (n : Nat) (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (1/3-quarter (2*n) z) ↔ P (1/3-z) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hn : 2*(n+1) = 2*n+2 := by omega
    rw [hn]
    have hq : quarter (2*n+2) z = quarter (2*n) z / 16 := by
      simp only [quarter]; grind
    rw [hq]
    have hb := quarterBounds (2*n) z hz
    exact (T.bStep (quarter (2*n) z) hb.1 (by grind)).trans ih

theorem scaledMembership (j : Nat) (x : Rat) (hx : 0 < x) (hu : x ≤ 1/3) :
    P (quarter j x) ↔ P x := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have hb := quarterBounds j x hx
    have h := T.first0 (quarter j x /4) (by grind)
    have heq : 4*(quarter j x/4) = quarter j x := by grind
    rw [heq] at h
    exact h.trans ih

theorem endpointSmall (n : Nat) (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (1/6-quarter (n+1) z) ↔ P (2/3-z) := by
  have hb := quarterBounds n z hz
  exact (T.leftSmall (quarter n z) hb.1 (by grind)).trans (T.rInvariant n z hz hu)

theorem endpointLarge (n : Nat) (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (17/12-quarter (n+1) z) ↔ P (2/3-z) := by
  have hb := quarterBounds n z hz
  exact (T.leftLarge (quarter n z) hb.1 (by grind)).trans (T.rInvariant n z hz hu)

-- Independent rational seed witnesses. 1/8 = 2/4^2 is a literal subsum.
theorem seedHit : P (1/3-5/24) := by
  have hz := T.zero
  have half : P (1/2) := (T.split _).mpr (Or.inr (Or.inl (by
    have he : (4*(1/2)-2 : Rat) = 0 := by grind
    rwa [he])))
  have eighth : P (1/8) := (T.split _).mpr (Or.inl (by
    have he : (4*(1/8) : Rat) = 1/2 := by grind
    rwa [he]))
  have he : (1/3-5/24 : Rat) = 1/8 := by grind
  rwa [he]

theorem seedSmallGap : ¬ P (2/3-5/24) := by
  exact T.centralGap _ (by grind) (by grind)

theorem seedLargeGap : ¬ P (2/3-7/32) := by
  exact T.centralGap _ (by grind) (by grind)

theorem seedShiftGap : ¬ P (1/3-7/32) := by
  intro h
  have hm := (T.first0 (1/3-7/32) (by grind)).mp h
  have he : (4*(1/3-7/32) : Rat) = 11/24 := by grind
  rw [he] at hm
  exact T.centralGap _ (by grind) (by grind) hm

omit T

-- For every j, add one term c_j to the same original sequence.
def shift (j : Nat) : Rat := 17/12-quarter j (1/3)
def E (P : Rat → Prop) (j : Nat) (x : Rat) : Prop := P x ∨ P (x-shift j)
def delta (j n : Nat) (z : Rat) : Rat := quarter j (quarter (2*(n+1)) z)

theorem deltaIndex (j n : Nat) (z : Rat) : delta j n z = quarter (2*(n+1)+j) z := by
  exact (quarterAdd j (2*(n+1)) z).symm

theorem deltaPos (j n : Nat) (z : Rat) (hz : 0 < z) : 0 < delta j n z := by
  exact (quarterBounds j _ (quarterBounds _ _ hz).1).1

include T

theorem smallUnshifted (j n : Nat) (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (1/6-delta j n z) ↔ P (2/3-z) := by
  rw [deltaIndex]
  have hn : 2*(n+1)+j = (2*n+j+1)+1 := by omega
  rw [hn]
  exact T.endpointSmall _ z hz hu

theorem largeUnshifted (j n : Nat) (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (17/12-delta j n z) ↔ P (2/3-z) := by
  rw [deltaIndex]
  have hn : 2*(n+1)+j = (2*n+j+1)+1 := by omega
  rw [hn]
  exact T.endpointLarge _ z hz hu

theorem largeShifted (j n : Nat) (z : Rat) (hz : 0 < z) (hu : z < 1/3) :
    P (17/12-delta j n z-shift j) ↔ P (1/3-z) := by
  have he : 17/12-delta j n z-shift j = quarter j (1/3-quarter (2*(n+1)) z) := by
    simp only [delta, shift, quarterSub]; grind
  rw [he]
  have hb := quarterBounds (2*(n+1)) z hz
  exact (T.scaledMembership j _ (by grind) (by grind)).trans (T.bInvariant (n+1) z hz hu)

theorem smallShiftedAbsent (j n : Nat) (z : Rat) (hz : 0 < z) :
    ¬ P (1/6-delta j n z-shift j) := by
  intro hm
  have hp := deltaPos j n z hz
  have hb := quarterBounds j (1/3) (by grind)
  have h := (T.hull _ hm).1
  unfold shift at h
  grind

-- The exact two families of witnesses, for all j and n, not finite tests.
theorem mismatch (j n : Nat) :
    ¬ E P j (1/6-delta j n (5/24)) ∧ E P j (17/12-delta j n (5/24)) := by
  constructor
  · intro h
    rcases h with h | h
    · exact T.seedSmallGap ((T.smallUnshifted j n _ (by grind) (by grind)).mp h)
    · exact T.smallShiftedAbsent j n _ (by grind) h
  · exact Or.inr ((T.largeShifted j n _ (by grind) (by grind)).mpr T.seedHit)

theorem commonGaps (j n : Nat) :
    ¬ E P j (1/6-delta j n (7/32)) ∧ ¬ E P j (17/12-delta j n (7/32)) := by
  constructor
  · intro h
    rcases h with h | h
    · exact T.seedLargeGap ((T.smallUnshifted j n _ (by grind) (by grind)).mp h)
    · exact T.smallShiftedAbsent j n _ (by grind) h
  · intro h
    rcases h with h | h
    · exact T.seedLargeGap ((T.largeUnshifted j n _ (by grind) (by grind)).mp h)
    · exact T.seedShiftGap ((T.largeShifted j n _ (by grind) (by grind)).mp h)

#print axioms first0
#print axioms first2
#print axioms first5
#print axioms rStep
#print axioms bStep
#print axioms quarterBounds
#print axioms rInvariant
#print axioms bInvariant
#print axioms scaledMembership
#print axioms mismatch
#print axioms commonGaps

end Tile

-- These are unconditional claims about the concrete all-depths predicate.
theorem literalMismatch (j n : Nat) :
    ¬ Tile.E Member j (1/6-Tile.delta j n (5/24)) ∧
       Tile.E Member j (17/12-Tile.delta j n (5/24)) :=
  actualTile.mismatch j n

theorem literalCommonGaps (j n : Nat) :
    ¬ Tile.E Member j (1/6-Tile.delta j n (7/32)) ∧
    ¬ Tile.E Member j (17/12-Tile.delta j n (7/32)) :=
  actualTile.commonGaps j n

#print axioms approxNested
#print axioms approxAntitone
#print axioms memberSplit
#print axioms actualTile
#print axioms coverApprox
#print axioms centralInterval
#print axioms literalMismatch
#print axioms literalCommonGaps

end IntervalGerms92
