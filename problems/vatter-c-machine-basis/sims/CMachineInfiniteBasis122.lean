import Std

/-!
The two-state obstruction is derived from literal three-entry container orders,
zero-based accessible positions < 2, deletion, and restriction to the old pair.
This file proves the obstruction for every length and the reset/continuation
lemmas. The paper supplies the bridge from the explicit permutations and their
single-entry deletions to these full-bag transition words.
-/
namespace CMachineInfiniteBasis122

inductive Kind where
  | p
  | m
  deriving DecidableEq, Repr

def order : Kind → List Nat
  | .p => [1, 3, 2]
  | .m => [2, 1, 3]

def normalize (xs : List Nat) : List Nat :=
  xs.map (fun x => 1 + (xs.filter (fun y => y < x)).length)

def oldPair (k : Kind) : List Nat := (order k).filter (fun x => x ≤ 2)

def canPop (k : Kind) (r : Nat) : Prop := (order k).idxOf r < 2
instance (k : Kind) (r : Nat) : Decidable (canPop k r) := inferInstanceAs (Decidable (_ < _))

/-- Emit rank r from the full old bag, then insert one fresh largest label and
obtain the next full bag. Only the surviving pair's order must be preserved. -/
def Step (r : Nat) (k next : Kind) : Prop :=
  canPop k r ∧ normalize ((order k).erase r) = oldPair next
instance (r : Nat) (k next : Kind) : Decidable (Step r k next) :=
  inferInstanceAs (Decidable (_ ∧ _))

def flip : Kind → Kind
  | .p => .m
  | .m => .p

theorem flip_twice (k : Kind) : flip (flip k) = k := by cases k <;> rfl

/-- This table is checked from actual list positions and residual lists. -/
theorem smallest_transition (k next : Kind) : Step 1 k next ↔ next = flip k := by
  cases k <;> cases next <;> decide

theorem middle_transition (k next : Kind) :
    Step 2 k next ↔ k = .m ∧ next = .p := by
  cases k <;> cases next <;> decide

theorem largest_transition (k next : Kind) :
    Step 3 k next ↔ k = .p ∧ next = .p := by
  cases k <;> cases next <;> decide

theorem terminal_middle (k : Kind) : canPop k 2 ↔ k = .m := by
  cases k <;> decide

inductive Path : List Nat → Kind → Kind → Prop
  | nil (k : Kind) : Path [] k k
  | cons {r : Nat} {rs : List Nat} {k next last : Kind}
      (step : Step r k next) (rest : Path rs next last) :
      Path (r :: rs) k last

def flips : Nat → Kind → Kind
  | 0, k => k
  | n + 1, k => flips n (flip k)

theorem flips_two_more (n : Nat) (k : Kind) : flips (n + 2) k = flips n k := by
  simp [flips, flip_twice]

theorem flips_even (m : Nat) (k : Kind) : flips (2 * m) k = k := by
  induction m with
  | zero => rfl
  | succ m ih =>
      rw [Nat.mul_succ, flips_two_more, ih]

theorem smallest_path_destination {n : Nat} {k last : Kind}
    (run : Path (List.replicate n 1) k last) : last = flips n k := by
  induction n generalizing k last with
  | zero =>
      cases run
      rfl
  | succ n ih =>
      simp only [List.replicate_succ] at run
      cases run with
      | @cons _ _ _ next _ hstep hrest =>
          have hn : next = flip k := (smallest_transition k next).mp hstep
          subst next
          exact ih hrest

theorem smallest_path_exists (n : Nat) (k : Kind) :
    ∃ last, Path (List.replicate n 1) k last := by
  induction n generalizing k with
  | zero => exact ⟨k, Path.nil k⟩
  | succ n ih =>
      obtain ⟨last, h⟩ := ih (flip k)
      refine ⟨last, ?_⟩
      simpa only [List.replicate_succ] using
        Path.cons ((smallest_transition k (flip k)).mpr rfl) h

/-- After a reset, either full state can be selected. A legal continuation
exists through any number of smallest deletions followed by a middle pop. -/
theorem reset_accepts_every_length (n : Nat) :
    ∃ first last, Path (List.replicate n 1) first last ∧ canPop last 2 := by
  induction n with
  | zero => exact ⟨.m, .m, Path.nil .m, by decide⟩
  | succ n ih =>
      obtain ⟨first, last, hrun, hend⟩ := ih
      refine ⟨flip first, last, ?_, hend⟩
      have hs : Step 1 (flip first) first :=
        (smallest_transition (flip first) first).mpr (flip_twice first).symm
      simpa only [List.replicate_succ] using Path.cons hs hrun

/-- The family word is: middle, an even number of smallest replacements,
then a terminal middle pop. It is rejected for every natural parameter. -/
theorem family_word_rejected (m : Nat) :
    ¬ ∃ first afterMiddle last,
      Step 2 first afterMiddle ∧
      Path (List.replicate (2 * m) 1) afterMiddle last ∧ canPop last 2 := by
  rintro ⟨first, afterMiddle, last, hstart, hpath, hend⟩
  have hp : afterMiddle = .p := ((middle_transition first afterMiddle).mp hstart).2
  subst afterMiddle
  have hl : last = .p := by
    simpa [flips_even] using smallest_path_destination hpath
  subst last
  exact (by decide : ¬ canPop Kind.p 2) hend

def blockedRank : Kind → Nat
  | .p => 2
  | .m => 3

theorem blocked_rank_inaccessible (k : Kind) : ¬ canPop k (blockedRank k) := by
  cases k <;> decide

theorem forcing_leaves_p {r : Nat} {first next : Kind}
    (hr : r = 2 ∨ r = 3) (hs : Step r first next) : next = .p := by
  rcases hr with rfl | rfl
  · exact ((middle_transition first next).mp hs).2
  · exact ((largest_transition first next).mp hs).2

theorem forcing_step_exists {r : Nat} (hr : r = 2 ∨ r = 3) :
    ∃ first, Step r first .p := by
  rcases hr with rfl | rfl
  · exact ⟨.m, by decide⟩
  · exact ⟨.p, by decide⟩

theorem flips_odd (m : Nat) (k : Kind) : flips (2 * m + 1) k = flip k := by
  simpa only [flips] using flips_even m (flip k)

theorem terminal_rank_even (m : Nat) : blockedRank (flips (2 * m) .p) = 2 := by
  simp [flips_even, blockedRank]

theorem terminal_rank_odd (m : Nat) : blockedRank (flips (2 * m + 1) .p) = 3 := by
  simp [flips_odd, flip, blockedRank]

/-- All four canonical obstruction families: either initial forcing rank,
any number of smallest replacements, and the rank inaccessible at its end. -/
theorem every_family_word_rejected (n r : Nat) (hr : r = 2 ∨ r = 3) :
    ¬ ∃ first afterForcing last,
      Step r first afterForcing ∧
      Path (List.replicate n 1) afterForcing last ∧
      canPop last (blockedRank (flips n .p)) := by
  rintro ⟨first, afterForcing, last, hstart, hpath, hend⟩
  have hp := forcing_leaves_p hr hstart
  subst afterForcing
  have hl := smallest_path_destination hpath
  subst last
  exact blocked_rank_inaccessible _ hend

/-- Reset freedom permits either possible terminal rank after any number of
smallest replacements; this is the uniform continuation used for deletions. -/
theorem reset_accepts_either_terminal (n r : Nat) (hr : r = 2 ∨ r = 3) :
    ∃ first last, Path (List.replicate n 1) first last ∧ canPop last r := by
  induction n with
  | zero =>
      rcases hr with rfl | rfl
      · exact ⟨.m, .m, Path.nil .m, by decide⟩
      · exact ⟨.p, .p, Path.nil .p, by decide⟩
  | succ n ih =>
      obtain ⟨first, last, hrun, hend⟩ := ih
      refine ⟨flip first, last, ?_, hend⟩
      have hs : Step 1 (flip first) first :=
        (smallest_transition (flip first) first).mpr (flip_twice first).symm
      simpa only [List.replicate_succ] using Path.cons hs hrun

/-- Both full orders extend the same singleton, as required at a reset. -/
theorem full_reset_from_singleton (k : Kind) :
    (order k).filter (fun x => x = 1) = [1] := by
  cases k <;> decide

/-- Every present entry of a container of size at most two is accessible. -/
theorem all_small_container_pops {xs : List Nat} {x : Nat}
    (hsize : xs.length ≤ 2) (hx : x ∈ xs) : xs.idxOf x < 2 := by
  exact Nat.lt_of_lt_of_le (List.idxOf_lt_length_iff.mpr hx) hsize

#print axioms smallest_transition
#print axioms middle_transition
#print axioms largest_transition
#print axioms terminal_middle
#print axioms flips_even
#print axioms smallest_path_destination
#print axioms smallest_path_exists
#print axioms reset_accepts_every_length
#print axioms family_word_rejected
#print axioms forcing_leaves_p
#print axioms forcing_step_exists
#print axioms flips_odd
#print axioms terminal_rank_even
#print axioms terminal_rank_odd
#print axioms every_family_word_rejected
#print axioms reset_accepts_either_terminal
#print axioms full_reset_from_singleton
#print axioms all_small_container_pops

end CMachineInfiniteBasis122
