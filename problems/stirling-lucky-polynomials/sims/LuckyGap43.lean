
import Std
set_option linter.unusedSimpArgs false
namespace LuckyGap43

inductive Color where
  | L | U | H
  deriving DecidableEq, BEq, Repr

open Color
instance : LawfulBEq Color where
  rfl := by intro a; cases a <;> decide
  eq_of_beq := by intro a b h; cases a <;> cases b <;> first | rfl | contradiction


inductive State where
  | start | gap (odd seenH : Bool) | good | bad
  deriving DecidableEq, Repr

open State

def step : State → Color → State
  | start, L => gap false false
  | start, _ => bad
  | gap p h, L => if p || !h then good else bad
  | gap p h, U => gap (!p) h
  | gap p _, H => gap (!p) true
  | good, _ => good
  | bad, _ => bad

def scan (s : State) : List Color → State
  | [] => s
  | c :: w => scan (step s c) w

@[simp] theorem scan_nil (s : State) : scan s [] = s := rfl
@[simp] theorem scan_cons (s : State) (c : Color) (w : List Color) :
    scan s (c :: w) = scan (step s c) w := rfl

theorem scan_append (s : State) (u v : List Color) :
    scan s (u ++ v) = scan (scan s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons c u ih => simpa [scan] using ih (step s c)

@[simp] theorem scan_good (w : List Color) : scan good w = good := by
  induction w with
  | nil => rfl
  | cons c w ih => simpa [scan, step] using ih

@[simp] theorem scan_bad (w : List Color) : scan bad w = bad := by
  induction w with
  | nil => rfl
  | cons c w ih => simpa [scan, step] using ih

def NoHState : State → Prop
  | gap _ h => h = false
  | _ => True

theorem step_noH {s : State} {c : Color} (hs : NoHState s) (hc : c ≠ H) :
    NoHState (step s c) := by
  cases s <;> cases c <;> simp [NoHState, step] at *
  case gap.L p h => cases p <;> cases h <;> simp [NoHState, step] at *
  case gap.U p h => exact hs

theorem scan_noH {s : State} {w : List Color} (hs : NoHState s) (hw : H ∉ w) :
    NoHState (scan s w) := by
  induction w generalizing s with
  | nil => exact hs
  | cons c w ih =>
    simp at hw
    exact ih (step_noH hs (Ne.symm hw.1)) hw.2

inductive Refines : State → State → Prop
  | same (s : State) : Refines s s
  | improve : Refines good bad
  | clear (p : Bool) : Refines (gap p false) (gap p true)

theorem refine_step {s t : State} (h : Refines s t) (c : Color) :
    Refines (step s c) (step t c) := by
  cases h with
  | same s => exact .same _
  | improve => cases c <;> exact .improve
  | clear p =>
    cases c with
    | L => cases p <;> first | exact .improve | exact .same _
    | U => exact .clear _
    | H => exact .same _

theorem refine_scan {s t : State} (h : Refines s t) (w : List Color) :
    Refines (scan s w) (scan t w) := by
  induction w generalizing s t with
  | nil => exact h
  | cons c w ih => exact ih (refine_step h c)

theorem refine_safe {s t : State} (h : Refines s t) (ht : t ≠ bad) : s ≠ bad := by
  cases h <;> simp_all

def HasHState : State → Prop
  | gap _ h => h = true
  | good | bad => True
  | start => False

theorem step_hasH {s : State} (h : HasHState s) (c : Color) :
    HasHState (step s c) := by
  cases s <;> cases c <;> simp [HasHState, step] at *
  case gap.L p b => cases p <;> cases b <;> simp [HasHState, step] at *
  case gap.U p b => exact h

theorem scan_hasH {s : State} (h : HasHState s) (w : List Color) :
    HasHState (scan s w) := by
  induction w generalizing s with
  | nil => exact h
  | cons c w ih => exact ih (step_hasH h c)

theorem refine_insertHH {s t : State} (h : Refines s t) (ht : HasHState t) :
    Refines (scan s [H,H]) t := by
  cases h with
  | same s =>
    cases s <;> simp [HasHState] at ht
    · case gap p h =>
        subst h
        cases p <;> exact .same _
    · exact .same _
    · exact .same _
  | improve => exact .improve
  | clear p => cases p <;> exact .same _


theorem scan_not_start (s : State) (w : List Color) (hs : s ≠ start) :
    scan s w ≠ start := by
  induction w generalizing s with
  | nil => exact hs
  | cons c w ih =>
    apply ih
    cases s <;> cases c <;> simp [step] at *
    case gap.L p h => cases p <;> cases h <;> simp [step]

theorem scan_start_eq_start (w : List Color) : scan start w = start ↔ w = [] := by
  constructor
  · intro h
    cases w with
    | nil => rfl
    | cons c w =>
      have h' : step start c ≠ start := by cases c <;> decide
      exact False.elim (scan_not_start _ w h' h)
  · rintro rfl; rfl

theorem insertA_safe (pre suf : List Color) (hn : H ∉ pre)
    (hs : scan start (pre ++ suf) ≠ bad) :
    scan start (pre ++ [L,H] ++ suf) ≠ bad := by
  have hh : NoHState (scan start pre) := scan_noH (by trivial) hn
  rw [scan_append] at hs
  rw [scan_append, scan_append]
  cases he : scan start pre with
  | start =>
    have hp := (scan_start_eq_start pre).mp he
    subst pre
    cases suf with
    | nil => decide
    | cons c w =>
      cases c <;> simp [step, scan] at hs ⊢
  | gap p b =>
    rw [he] at hh
    simp [NoHState] at hh
    subst b
    cases p <;> simp [step]
  | good => simp [step]
  | bad => rw [he] at hs; simp at hs

theorem insertB_safe (pre mid suf : List Color) (hn : H ∉ pre)
    (hs : scan start (pre ++ [H] ++ mid ++ suf) ≠ bad) :
    scan start (pre ++ [U] ++ mid ++ [H,H] ++ suf) ≠ bad := by
  have hh : NoHState (scan start pre) := scan_noH (by trivial) hn
  simp only [scan_append, scan_cons, scan_nil] at hs ⊢
  cases he : scan start pre with
  | start => rw [he] at hs; simp [step] at hs
  | good => simp [step]
  | bad => rw [he] at hs; simp [step] at hs
  | gap p b =>
    rw [he] at hh hs
    simp [NoHState] at hh
    subst b
    simp only [step] at hs ⊢
    have hr : Refines (scan (gap (!p) false) mid) (scan (gap (!p) true) mid) :=
      refine_scan (.clear _) mid
    have ht : HasHState (scan (gap (!p) true) mid) := scan_hasH (by trivial) mid
    have hr2 := refine_insertHH hr ht
    exact refine_safe (refine_scan hr2 suf) hs

inductive Reach : List Color → Prop
  | empty : Reach []
  | A (pre suf : List Color) : H ∉ pre → Reach (pre ++ suf) →
      Reach (pre ++ [L,H] ++ suf)
  | B (pre mid suf : List Color) : H ∉ pre → Reach (pre ++ [H] ++ mid ++ suf) →
      Reach (pre ++ [U] ++ mid ++ [H,H] ++ suf)

theorem reach_safe {w : List Color} (h : Reach w) : scan start w ≠ bad := by
  induction h with
  | empty => decide
  | A pre suf hn _ ih => exact insertA_safe pre suf hn ih
  | B pre mid suf hn _ ih => exact insertB_safe pre mid suf hn ih


def parity : Nat → Bool
  | 0 => false
  | n+1 => !parity n

theorem parity_spec (n : Nat) : parity n = decide (n % 2 = 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [parity, ih]
    by_cases h : n % 2 = 1
    · have h' : (n+1) % 2 ≠ 1 := by omega
      simp [h, h']
    · have h' : (n+1) % 2 = 1 := by omega
      simp [h, h']

theorem scan_gap (xs : List Color) (p h : Bool) (hl : L ∉ xs) :
    scan (gap p h) xs =
      gap (if parity xs.length then !p else p) (h || xs.contains H) := by
  induction xs generalizing p h with
  | nil => simp [parity]
  | cons c xs ih =>
    simp only [List.mem_cons, not_or] at hl
    cases c with
    | L => exact False.elim (hl.1 rfl)
    | U =>
      simp only [scan, step, List.length_cons, parity, List.contains_cons]
      rw [ih _ _ hl.2]
      have hu : (H == U) = false := by decide
      have hh : (H == H) = true := by decide
      cases he : parity xs.length <;> cases p <;> cases h <;> simp_all
    | H =>
      simp only [scan, step, List.length_cons, parity, List.contains_cons]
      rw [ih _ _ hl.2]
      have hu : (H == U) = false := by decide
      have hh : (H == H) = true := by decide
      cases he : parity xs.length <;> cases p <;> cases h <;> simp_all

theorem first_symbol_lucky {c : Color} {w : List Color} (hr : Reach (c :: w)) :
    c = L := by
  have hs := reach_safe hr
  cases c <;> simp [step] at hs ⊢

theorem even_leading_gap {xs tail : List Color} (hr : Reach (L :: (xs ++ L :: tail)))
    (hl : L ∉ xs) (he : xs.length % 2 = 0) : H ∉ xs := by
  intro hh
  have hs := reach_safe hr
  rw [scan_cons, scan_append] at hs
  simp only [step] at hs
  rw [scan_gap xs false false hl] at hs
  have hp : parity xs.length = false := by simp [parity_spec, he]
  have hc : xs.contains H = true := List.contains_iff_mem.mpr hh
  simp [hp, hc, hh, step] at hs

theorem even_leading_allU {xs tail : List Color} (hr : Reach (L :: (xs ++ L :: tail)))
    (hl : L ∉ xs) (he : xs.length % 2 = 0) :
    ∀ c ∈ xs, c = U := by
  intro c hc
  have hh := even_leading_gap hr hl he
  cases c with
  | L => exact False.elim (hl hc)
  | H => exact False.elim (hh hc)
  | U => rfl

#print axioms reach_safe
#print axioms first_symbol_lucky
#print axioms even_leading_allU


end LuckyGap43
