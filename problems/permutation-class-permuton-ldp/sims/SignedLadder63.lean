import Std

/-! Abstract finite component-type parser for signed layered/colayered sums.
The analytic permuton LDP and the graph interpretation are not formalized. -/
namespace SignedLadder63

inductive Atom where
  | single | dec | other
  deriving DecidableEq, Repr

inductive Mode where
  | plus | fresh | run
  deriving DecidableEq, Repr

open Atom Mode

def budget : List Mode → Nat
  | [] => 0
  | fresh :: ms => 2 + budget ms
  | _ :: ms => 1 + budget ms

/-- `fresh` consumes either one nonsingleton component or a run of singleton
components; `run` is the state after the first singleton of that run. -/
def step : List Mode → Atom → Option (List Mode)
  | [], _ => none
  | plus :: ms, single => some (plus :: ms)
  | plus :: ms, dec => some (plus :: ms)
  | plus :: ms, other => step ms other
  | fresh :: ms, single => some (run :: ms)
  | fresh :: ms, dec => some ms
  | fresh :: ms, other => some ms
  | run :: ms, single => some (run :: ms)
  | run :: ms, dec => step ms dec
  | run :: ms, other => step ms other

def accepts (ms : List Mode) : List Atom → Bool
  | [] => true
  | x :: xs => match step ms x with
    | none => false
    | some ns => accepts ns xs

/-- A nondeterministic specification, permitting empty slots and arbitrary
skips. `plus` is a string of singleton or decreasing components. -/
inductive Parses : List Mode → List Atom → Prop where
  | nil (ms) : Parses ms []
  | skip {m ms xs} : Parses ms xs → Parses (m :: ms) xs
  | plusS {ms xs} : Parses (plus :: ms) xs → Parses (plus :: ms) (single :: xs)
  | plusD {ms xs} : Parses (plus :: ms) xs → Parses (plus :: ms) (dec :: xs)
  | freshS {ms xs} : Parses (run :: ms) xs → Parses (fresh :: ms) (single :: xs)
  | freshD {ms xs} : Parses ms xs → Parses (fresh :: ms) (dec :: xs)
  | freshO {ms xs} : Parses ms xs → Parses (fresh :: ms) (other :: xs)
  | runS {ms xs} : Parses (run :: ms) xs → Parses (run :: ms) (single :: xs)

/-- A minus slot before its first singleton accepts everything its run state does. -/
theorem run_subset_fresh {ms xs} (h : Parses (run :: ms) xs) :
    Parses (fresh :: ms) xs := by
  cases h with
  | nil => exact Parses.nil _
  | skip h => exact Parses.skip h
  | runS h => exact Parses.freshS h

/-- Deleting the first component of a valid parse preserves validity. -/
theorem parses_tail {ms x xs} (h : Parses ms (x :: xs)) : Parses ms xs := by
  generalize he : x :: xs = ys at h
  induction h generalizing x xs with
  | nil => contradiction
  | skip h ih => exact Parses.skip (ih he)
  | plusS h => cases he; exact h
  | plusD h => cases he; exact h
  | freshS h => cases he; exact run_subset_fresh h
  | freshD h => cases he; exact Parses.skip h
  | freshO h => cases he; exact Parses.skip h
  | runS h => cases he; exact h

/-- The earliest admissible consuming transition is as powerful as every
nondeterministic choice. This proves the literal parser specification. -/
theorem step_correct (ms : List Mode) (x : Atom) (xs : List Atom) :
    Parses ms (x :: xs) ↔
    (match step ms x with | none => False | some ns => Parses ns xs) := by
  induction ms with
  | nil => simp [step]; intro h; cases h
  | cons m ms ih =>
    cases m <;> cases x <;> simp only [step]
    case plus.single =>
      constructor
      · intro h; cases h with
        | skip h => exact Parses.skip (parses_tail h)
        | plusS h => exact h
      · exact Parses.plusS
    case plus.dec =>
      constructor
      · intro h; cases h with
        | skip h => exact Parses.skip (parses_tail h)
        | plusD h => exact h
      · exact Parses.plusD
    case plus.other =>
      rw [← ih]; constructor
      · intro h; cases h with | skip h => exact h
      · exact Parses.skip
    case fresh.single =>
      constructor
      · intro h; cases h with
        | skip h => exact Parses.skip (parses_tail h)
        | freshS h => exact h
      · exact Parses.freshS
    case fresh.dec =>
      constructor
      · intro h; cases h with
        | skip h => exact parses_tail h
        | freshD h => exact h
      · exact Parses.freshD
    case fresh.other =>
      constructor
      · intro h; cases h with
        | skip h => exact parses_tail h
        | freshO h => exact h
      · exact Parses.freshO
    case run.single =>
      constructor
      · intro h; cases h with
        | skip h => exact Parses.skip (parses_tail h)
        | runS h => exact h
      · exact Parses.runS
    case run.dec =>
      rw [← ih]; constructor
      · intro h; cases h with | skip h => exact h
      · exact Parses.skip
    case run.other =>
      rw [← ih]; constructor
      · intro h; cases h with | skip h => exact h
      · exact Parses.skip

theorem accepts_correct (ms : List Mode) (xs : List Atom) :
    accepts ms xs = true ↔ Parses ms xs := by
  induction xs generalizing ms with
  | nil => simp [accepts]; exact Parses.nil _
  | cons x xs ih =>
    rw [step_correct]
    cases h : step ms x with
    | none => simp [accepts, h]
    | some ns => simp [accepts, h, ih]

theorem step_budget (ms ns : List Mode) (x : Atom)
    (h : step ms x = some ns) : ns = ms ∨ budget ns < budget ms := by
  induction ms generalizing ns with
  | nil => simp [step] at h
  | cons m ms ih =>
    cases m <;> cases x <;> simp only [step] at h
    all_goals
      first
      | (cases h; left; rfl)
      | (cases h; right; simp [budget] <;> omega)
      | (right; have hh := ih ns h; simp [budget]; rcases hh with hh | hh <;> subst_vars <;> omega)

/-- A rejected component word contains a rejected subsequence of length at
most the remaining cursor budget plus one. No finite search is involved. -/
theorem short_bad_subword (ms : List Mode) (xs : List Atom)
    (h : accepts ms xs = false) :
    ∃ ys, ys.Sublist xs ∧ accepts ms ys = false ∧ ys.length ≤ budget ms + 1 := by
  induction xs generalizing ms with
  | nil => simp [accepts] at h
  | cons x xs ih =>
    cases hs : step ms x with
    | none =>
      refine ⟨[x], ?_, ?_, by simp⟩
      · exact List.Sublist.cons_cons x (List.nil_sublist _)
      · simp [accepts, hs]
    | some ns =>
      have hn : accepts ns xs = false := by simpa [accepts, hs] using h
      obtain ⟨ys, hsub, hbad, hlen⟩ := ih ns hn
      rcases step_budget ms ns x hs with heq | hlt
      · subst ns
        exact ⟨ys, List.Sublist.cons x hsub, hbad, hlen⟩
      · refine ⟨x :: ys, List.Sublist.cons_cons x hsub, ?_, ?_⟩
        · simp [accepts, hs, hbad]
        · simp; omega

#print axioms run_subset_fresh
#print axioms parses_tail
#print axioms step_correct
#print axioms accepts_correct
#print axioms step_budget
#print axioms short_bad_subword
end SignedLadder63
