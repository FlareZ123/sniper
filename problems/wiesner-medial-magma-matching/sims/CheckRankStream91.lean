import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Tactic.BVDecide.LRAT.Internal.Add
import Std.Tactic.BVDecide.LRAT.Internal.Delete
import Std.Tactic.BVDecide.LRAT.Internal.Rup
import Std.Tactic.BVDecide.LRAT.Internal.Empty
import Std.Tactic.BVDecide.LRAT.Internal.Rat
open Std.Sat
open Std.Tactic.BVDecide.LRAT
open Std.Tactic.BVDecide.LRAT.Internal

namespace StreamLRAT91
inductive Result where
  | failed
  | done
  | next (s : State)

def convertClause (clause : Array Int) : CNF.Clause Nat :=
  .ofLiterals <| clause.toList.filterMap fun i =>
    if i > 0 then some (i.natAbs - 1, true)
    else if i < 0 then some (i.natAbs - 1, false) else none

@[inline] def advance (s : State) (a : IntAction) : Result :=
  match a with
  | .addEmpty _ hints => if s.checkEmpty hints then .done else .failed
  | .addRup _ clause hints =>
    let c := convertClause clause
    if s.checkRup c hints then .next (s.add c) else .failed
  | .addRat _ clause pivot rup rat =>
    let c := convertClause clause
    if s.checkRat c (pivot.1 - 1, pivot.2) rup rat then .next (s.add c) else .failed
  | .del ids => .next (s.deleteMany ids)

theorem advance_done_sound (s : State) (a : IntAction)
    (h : advance s a = .done) : s.toCNF.Unsat := by
  cases a <;> simp [advance] at h
  case addEmpty id hints =>
    apply CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
    exact State.entails_clause_empty_of_checkEmpty h
  all_goals split at h <;> contradiction

theorem advance_next_sound (s t : State) (a : IntAction)
    (h : advance s a = .next t) (hu : t.toCNF.Unsat) : s.toCNF.Unsat := by
  cases a with
  | addEmpty id hints =>
    simp [advance] at h
    split at h <;> contradiction
  | addRup id clause hints =>
    simp only [advance] at h
    split at h
    next hh =>
      cases h
      apply CNF.unsat_of_entails_unsat (h1 := hu)
      apply State.entails_add_of_entails_clause
      exact State.entails_clause_of_checkRup hh
    next => contradiction
  | addRat id clause pivot rup rat =>
    simp only [advance] at h
    split at h
    next hh =>
      cases h
      apply CNF.unsat_of_forall_exists
      intro assignment ha
      apply State.unsat_of_unsat_of_checkRat hh ha
      exact hu
    next => contradiction
  | del ids =>
    simp [advance] at h
    subst t
    apply CNF.unsat_of_entails_unsat (h1 := hu)
    exact State.entails_deleteMany

def checkList (s : State) : List IntAction → Bool
  | [] => false
  | a :: as => match advance s a with
    | .failed => false
    | .done => true
    | .next t => checkList t as

theorem checkList_sound (s : State) (as : List IntAction)
    (h : checkList s as = true) : s.toCNF.Unsat := by
  induction as generalizing s with
  | nil => simp [checkList] at h
  | cons a as ih =>
    simp only [checkList] at h
    split at h
    next => contradiction
    next ha => exact advance_done_sound s a ha
    next t ha => exact advance_next_sound s t a ha (ih t h)

theorem checkCNF_sound (cnf : CNF Nat) (as : List IntAction)
    (h : checkList (State.ofCNF cnf) as = true) : cnf.Unsat := by
  simpa using checkList_sound (State.ofCNF cnf) as h

def readCNF (path : System.FilePath) : IO (CNF Nat) := do
  let str ← IO.FS.readFile path
  let lines := str.splitOn "\n"
  let some header := lines.head? | throw (IO.userError "missing header")
  let ["p", "cnf", nv, nc] := header.splitOn " " | throw (IO.userError "invalid header")
  let some n := nv.toNat? | throw (IO.userError "invalid variable count")
  let some m := nc.toNat? | throw (IO.userError "invalid clause count")
  let mut result := CNF.emptyWithCapacity m
  for line in lines.drop 1 do
    let line := line.trimAscii.toString
    if line.isEmpty then continue
    let mut clause : CNF.Clause Nat := .empty
    let mut ended := false
    for tok in line.splitOn " " do
      let some i := tok.toInt? | throw (IO.userError s!"invalid literal {tok}")
      if ended then throw (IO.userError "extra literal after zero")
      if i == 0 then ended := true
      else
        if i.natAbs > n then throw (IO.userError "literal out of range")
        clause := clause.add (i.natAbs - 1) (i > 0)
    if !ended then throw (IO.userError "missing zero terminator")
    result := result.add clause
  if result.clauses.size != m then throw (IO.userError "clause count mismatch")
  return result

/-- Text LRAT only. No clause is accepted except through the proved transition. -/
def checkStream (file : IO.FS.Handle) (initial : State) : IO (Nat × Bool) := do
  let mut s := initial
  let mut count := 0
  let mut done := false
  repeat
    let line ← file.getLine
    if line.isEmpty then break
    if line.startsWith "c" then continue
    let actions ← IO.ofExcept (parseLRATProof line.toUTF8)
    unless actions.size == 1 do throw (IO.userError "expected one LRAT action per line")
    count := count + 1
    if !done then
      match advance s actions[0]! with
      | .failed => return (count, false)
      | .done => done := true
      | .next t => s := t
  return (count, done)

end StreamLRAT91

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: CheckRankStream91 file.cnf file.lrat")
  let cnf ← StreamLRAT91.readCNF cnfPath
  let m := cnf.clauses.size
  let file ← IO.FS.Handle.mk proofPath .read
  let (count, ok) ← StreamLRAT91.checkStream file (State.ofCNF cnf)
  unless ok do throw (IO.userError s!"LRAT check FAILED after {count} actions")
  IO.println s!"LRAT check PASS: {m} clauses, {count} proof actions"
  return 0

#print axioms StreamLRAT91.advance_done_sound
#print axioms StreamLRAT91.advance_next_sound
#print axioms StreamLRAT91.checkCNF_sound
