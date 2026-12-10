import Std.Tactic.BVDecide.LRAT
import Std.Tactic.BVDecide.LRAT.Internal.Add
import Std.Tactic.BVDecide.LRAT.Internal.Delete
import Std.Tactic.BVDecide.LRAT.Internal.Empty
import Std.Tactic.BVDecide.LRAT.Internal.Rup
import Std.Tactic.BVDecide.LRAT.Internal.Rat
import Std.Sat.CNF.Dimacs

open Std.Sat
open Std.Tactic.BVDecide.LRAT
open Std.Tactic.BVDecide.LRAT.Internal

namespace MedicoLRATStream7

def words (s : String) : List String := (s.splitOn " ").filter (· != "")
def parseDimacs (s : String) : Except String (CNF Nat) := do
  let ls := (s.splitOn "\n").filter (· != "")
  let header :: body := ls | throw "empty DIMACS"
  let ["p", "cnf", nv, nc] := words header | throw "bad header"
  let some nv := nv.toNat? | throw "bad variable count"
  let some nc := nc.toNat? | throw "bad clause count"
  if body.length != nc then throw "clause count mismatch"
  let mut cs := #[]
  for line in body do
    let "0" :: rev := (words line).reverse | throw "bad terminator"
    let mut lits : List (Literal Nat) := []
    for tok in rev do
      let some i := tok.toInt? | throw "bad literal"
      if i == 0 || i.natAbs > nv then throw "out of range literal"
      lits := (i.natAbs - 1, i > 0) :: lits
    cs := cs.push (CNF.Clause.ofLiterals lits)
  return ⟨cs⟩

def convertClause (clause : Array Int) : CNF.Clause Nat :=
  .ofLiterals <| clause.toList.filterMap fun int =>
    if int > 0 then some (int.natAbs - 1, true)
    else if int < 0 then some (int.natAbs - 1, false)
    else none

inductive StepResult where
  | failed
  | solved
  | more (s : State)

def step (s : State) (a : IntAction) : StepResult :=
  match a with
  | .addEmpty _ hints => if s.checkEmpty hints then .solved else .failed
  | .addRup _ c hints =>
    let c := convertClause c
    if s.checkRup c hints then .more (s.add c) else .failed
  | .addRat _ c p rh ah =>
    let c := convertClause c
    if s.checkRat c ⟨p.1 - 1, p.2⟩ rh ah then .more (s.add c) else .failed
  | .del ids => .more (s.deleteMany ids)

def good (s : State) : StepResult → Prop
  | .failed => True
  | .solved => s.toCNF.Unsat
  | .more t => t.toCNF.Unsat → s.toCNF.Unsat

theorem step_sound (s : State) (a : IntAction) : good s (step s a) := by
  cases a with
  | addEmpty id hints =>
    simp only [step]
    split
    · apply CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
      apply State.entails_clause_empty_of_checkEmpty
      assumption
    · trivial
  | addRup id c hints =>
    simp only [step]
    split
    · intro h
      apply CNF.unsat_of_entails_unsat (h1 := h)
      apply State.entails_add_of_entails_clause
      apply State.entails_clause_of_checkRup
      assumption
    · trivial
  | addRat id c p rh ah =>
    simp only [step]
    split
    · next h =>
      intro hu
      apply CNF.unsat_of_forall_exists
      intro a ha
      apply State.unsat_of_unsat_of_checkRat h ha
      exact hu
    · trivial
  | del ids =>
    intro h
    apply CNF.unsat_of_entails_unsat (h1 := h)
    apply State.entails_deleteMany

def replay (s : State) (actions : List IntAction) : Bool :=
  match actions with
  | [] => false
  | a :: as => match step s a with
    | .failed => false
    | .solved => true
    | .more t => replay t as

theorem replay_sound (s : State) (actions : List IntAction) :
    replay s actions = true → s.toCNF.Unsat := by
  induction actions generalizing s with
  | nil => simp [replay]
  | cons a as ih =>
    intro h
    have hs := step_sound s a
    cases he : step s a with
    | failed => simp [replay, he] at h
    | solved => simpa [he, good] using hs
    | more t =>
      simp only [he, good] at hs
      exact hs (ih t (by simpa [replay, he] using h))

theorem initial_sound (cnf : CNF Nat) (actions : List IntAction)
    (ok : replay (State.ofCNF cnf) actions = true) : cnf.Unsat := by
  simpa using replay_sound (State.ofCNF cnf) actions ok

#print axioms step_sound
#print axioms replay_sound
#print axioms initial_sound

-- Use the very same binary action parser as Std's bulk checker. Retain
-- only its input byte array, current action, and current clause database.
-- The executed step is exactly the kernel-verified function above.
def stream (s : State) (proof : ByteArray) : IO Bool := do
  let mut it := proof.iter
  let mut state := s
  let mut count := 0
  while it.hasNext do
    match Parser.Binary.parseAction it with
    | .error j err => throw (IO.userError s!"LRAT byte offset {j.pos}: {err}")
    | .success j a =>
      it := j
      count := count + 1
      match step state a with
      | .failed => IO.println s!"REJECTED at action {count}"; return false
      | .solved => IO.println s!"VERIFIED: streamed LRAT, actions={count}"; return true
      | .more t => state := t
  IO.println "REJECTED: no checked empty clause"
  return false

end MedicoLRATStream7

open MedicoLRATStream7 in
def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfPath, proofPath] =>
    let cnf ← match parseDimacs (← IO.FS.readFile cnfPath) with
      | .ok c => pure c
      | .error e => throw (IO.userError e)
    IO.println s!"clauses={cnf.clauses.size}"
    if ← stream (State.ofCNF cnf) (← IO.FS.readBinFile proofPath) then return 0
    else return 1
  | _ => throw (IO.userError "usage: CheckMedicoLRATStream7 CNF BINARY_LRAT")
