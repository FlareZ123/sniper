import Std.Tactic.BVDecide.LRAT
import Std.Tactic.BVDecide.LRAT.Internal.Add
import Std.Tactic.BVDecide.LRAT.Internal.Delete
import Std.Tactic.BVDecide.LRAT.Internal.Empty
import Std.Tactic.BVDecide.LRAT.Internal.Rup
import Std.Tactic.BVDecide.LRAT.Internal.Rat
open Std.Sat Std.Tactic.BVDecide
open Std.Tactic.BVDecide.LRAT.Internal

namespace StreamingLRAT

inductive Outcome where
  | bad
  | proved
  | next (s : State)

def convertClause (clause : Array Int) : CNF.Clause Nat :=
  .ofLiterals <| clause.toList.filterMap fun i =>
    if i > 0 then some (i.natAbs - 1, true)
    else if i < 0 then some (i.natAbs - 1, false)
    else none

def step (s : State) (a : LRAT.IntAction) : Outcome :=
  match a with
  | .addEmpty _ hints => if s.checkEmpty hints then .proved else .bad
  | .addRup _ c hints =>
    let c := convertClause c
    if s.checkRup c hints then .next (s.add c) else .bad
  | .addRat _ c pivot hints rat =>
    let c := convertClause c
    if s.checkRat c ⟨pivot.1-1,pivot.2⟩ hints rat then .next (s.add c) else .bad
  | .del ids => .next (s.deleteMany ids)

/-- Every checked step preserves the implication from eventual unsatisfiability
    to unsatisfiability of the preceding state. -/
theorem step_sound (s : State) (a : LRAT.IntAction) :
    match step s a with
    | .bad => True
    | .proved => s.toCNF.Unsat
    | .next s' => s'.toCNF.Unsat → s.toCNF.Unsat := by
  cases a with
  | addEmpty id hints =>
    by_cases h : s.checkEmpty hints = true
    · simp [step,h]
      apply CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
      exact State.entails_clause_empty_of_checkEmpty h
    · simp [step,h]
  | addRup id c hints =>
    by_cases h : s.checkRup (convertClause c) hints = true
    · simp only [step,h,ite_true]
      intro hu
      exact CNF.unsat_of_entails_unsat (h1 := hu)
        (State.entails_add_of_entails_clause (State.entails_clause_of_checkRup h))
    · simp [step,h]
  | addRat id c pivot hints rat =>
    by_cases h : s.checkRat (convertClause c) ⟨pivot.1-1,pivot.2⟩ hints rat = true
    · simp only [step,h,ite_true]
      intro hu
      apply CNF.unsat_of_forall_exists
      intro assignment ha
      apply State.unsat_of_unsat_of_checkRat h ha
      exact hu
    · simp [step,h]
  | del ids =>
    simp only [step]
    intro hu
    exact CNF.unsat_of_entails_unsat (h1 := hu) State.entails_deleteMany

/-- Composition theorem for a finite sequence of streamed actions. -/
def checkList (s : State) : List LRAT.IntAction → Outcome
  | [] => .next s
  | a::as => match step s a with
    | .bad => .bad
    | .proved => .proved
    | .next s' => checkList s' as

theorem checkList_sound (s : State) (as : List LRAT.IntAction) :
    match checkList s as with
    | .bad => True
    | .proved => s.toCNF.Unsat
    | .next s' => s'.toCNF.Unsat → s.toCNF.Unsat := by
  induction as generalizing s with
  | nil => simp [checkList]
  | cons a rest ih =>
    have h := step_sound s a
    cases hs : step s a with
    | bad => simp [checkList,hs]
    | proved => simpa [checkList,hs] using h
    | next s' =>
      have h' : s'.toCNF.Unsat → s.toCNF.Unsat := by simpa [hs] using h
      have hr := ih s'
      cases hs' : checkList s' rest with
      | bad => simp [checkList,hs,hs']
      | proved =>
        simp [checkList,hs,hs']
        exact h' (by simpa [hs'] using hr)
      | next s'' =>
        simp [checkList,hs,hs']
        intro hu
        exact h' ((by simpa [hs'] using hr : s''.toCNF.Unsat → s'.toCNF.Unsat) hu)

#print axioms step_sound
#print axioms checkList_sound

-- DIMACS parser matches the repository's existing terminal LRAT checker.
def requireSome (o : Option α) (err : String) : Except String α :=
  match o with
  | some a => .ok a
  | none => .error err

def parseDIMACS (s : String) : Except String (CNF Nat) := do
  let mut cnf := CNF.empty
  let mut vars := 0
  let mut count := 0
  let mut header := false
  let mut clause := CNF.Clause.empty
  for raw in s.splitOn "\n" do
    let line := raw.trimAscii.toString
    if line.isEmpty || line.startsWith "c " then continue
    let fields := (line.splitOn " ").filter (· != "")
    if line.startsWith "p " then
      if header || fields.length != 4 || fields[1]! != "cnf" then throw "bad header"
      vars ← requireSome fields[2]!.toNat? "bad var count"
      count ← requireSome fields[3]!.toNat? "bad clause count"
      header := true
    else
      if !header then throw "missing header"
      for tok in fields do
        let lit ← requireSome tok.toInt? "bad literal"
        if lit == 0 then
          cnf := cnf.add clause
          clause := CNF.Clause.empty
        else
          if lit.natAbs > vars then throw "variable out of range"
          clause := clause.add (lit.natAbs - 1) (lit > 0)
  if !header || clause.size != 0 || cnf.clauses.size != count then throw "bad clause count or trailing clause"
  return cnf

/-- Parse and verify one binary LRAT action at a time. Input chunks are retained only
    across an incomplete last action, so proof memory is independent of total proof size.
    The soundness of each state operation is step_sound; the parser is Std's parser. -/
partial def runLoop (handle : IO.FS.Handle) (buf : ByteArray) (idx : Nat)
    (s : State) (count consumed : Nat) : IO (Nat × Bool) := do
  let block : USize := 1024*1024
  if idx >= buf.size then
    let more ← handle.read block
    if more.isEmpty then return (count,false)
    runLoop handle more 0 s count (consumed+buf.size)
  else
    match LRAT.Parser.Binary.parseAction ⟨buf,idx⟩ with
    | .success next a =>
      if next.pos <= idx then throw (IO.userError "non-advancing parser")
      let count := count+1
      match step s a with
      | .bad => throw (IO.userError s!"LRAT action {count} rejected (byte {consumed+next.pos})")
      | .proved => return (count,true)
      | .next s' => runLoop handle buf next.pos s' count consumed
    | .error _ err =>
      let more ← handle.read block
      if more.isEmpty then throw (IO.userError s!"LRAT parse at byte {consumed+idx}: {err}")
      runLoop handle (buf.extract idx buf.size ++ more) 0 s count (consumed+idx)

def runFile (cnf : CNF Nat) (path : System.FilePath) : IO (Nat × Bool) := do
  let handle ← IO.FS.Handle.mk path .read
  let buf ← handle.read (1024*1024 : USize)
  runLoop handle buf 0 (State.ofCNF cnf) 0 0

end StreamingLRAT

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: lean --run CheckStreamingLRAT.lean FILE.cnf FILE.lrat")
  let cnf ← IO.ofExcept (StreamingLRAT.parseDIMACS (← IO.FS.readFile cnfPath))
  IO.println s!"CNF clauses: {cnf.clauses.size}"
  let (count,ok) ← StreamingLRAT.runFile cnf proofPath
  IO.println s!"LRAT actions checked: {count}"
  if ok then
    IO.println "PASS: Lean streaming Std LRAT checker accepted UNSAT certificate"
    return 0
  else
    IO.eprintln "FAIL: no accepted empty clause"
    return 1
