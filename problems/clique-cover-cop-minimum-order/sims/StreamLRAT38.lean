import Std.Tactic.BVDecide.LRAT
import Std.Tactic.BVDecide.LRAT.Internal.Add
import Std.Tactic.BVDecide.LRAT.Internal.Delete
import Std.Tactic.BVDecide.LRAT.Internal.Rup
import Std.Tactic.BVDecide.LRAT.Internal.Empty
import Std.Tactic.BVDecide.LRAT.Internal.Rat
open Std.Sat Std.Tactic.BVDecide
open Std.Tactic.BVDecide.LRAT.Internal

-- A proof-carrying state relative to the ORIGINAL input, using entailment
-- for RUP and deletion. RAT additions are rejected by this streaming checker.
structure CertifiedState (f : CNF Nat) where
  state : State
  entails : CNF.Entails f state.toCNF

inductive Result (f : CNF Nat) where
  | next : CertifiedState f → Result f
  | unsat : f.Unsat → Result f
  | invalid : Result f

def start (f : CNF Nat) : CertifiedState f :=
  ⟨State.ofCNF f, State.entails_ofCNF_toCNF⟩

def convertClause (clause : Array Int) : CNF.Clause Nat :=
  .ofLiterals <| clause.toList.filterMap fun int =>
    if int > 0 then some (int.natAbs - 1, true)
    else if int < 0 then some (int.natAbs - 1, false)
    else none

def advance {f : CNF Nat} (cs : CertifiedState f) (step : LRAT.IntAction) : Result f :=
  let ⟨s, hs⟩ := cs
  match step with
  | .addEmpty id hints =>
    if id != s.formula.size + 1 then .invalid else
    if h : s.checkRup .empty hints then
      .unsat (CNF.unsat_of_entails_unsat
        (CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
          (State.entails_clause_of_checkRup h)) hs)
    else .invalid
  | .addRup id clause hints =>
    let c := convertClause clause
    if id != s.formula.size + 1 then .invalid else
    if h : s.checkRup c hints then
      .next ⟨s.add c, CNF.entails_trans hs
        (State.entails_add_of_entails_clause (State.entails_clause_of_checkRup h))⟩
    else .invalid
  | .del ids => .next ⟨s.deleteMany ids, CNF.entails_trans hs State.entails_deleteMany⟩
  | .addRat .. => .invalid

-- A parser is untrusted: even an arbitrary parsed action sequence cannot
-- produce Result.unsat without an actual proof of f.Unsat.
def runChunk {f : CNF Nat} (r : Result f) (steps : Array LRAT.IntAction) : Result f :=
  steps.foldl (fun r step => match r with
    | .next s => advance s step
    | .unsat h => .unsat h
    | .invalid => .invalid) r

theorem accepts_sound {f : CNF Nat} {s : CertifiedState f} {steps : Array LRAT.IntAction}
    (h : ∃ h', runChunk (.next s) steps = .unsat h') : f.Unsat := by
  obtain ⟨h', _⟩ := h
  exact h'
#print axioms advance
#print axioms runChunk
#print axioms accepts_sound

def parseCNF (s : String) : Except String (CNF Nat) := do
  let lines := (s.splitOn "\n").filter (fun l => !l.trimAscii.toString.isEmpty)
  let header :: rest := lines | throw "empty input"
  let ["p", "cnf", nv, nc] := (header.splitOn " ").filter (!·.isEmpty) | throw "bad header"
  let some nv := nv.toNat? | throw "bad variable count"
  let some nc := nc.toNat? | throw "bad clause count"
  if rest.length != nc then throw "clause count mismatch"
  let mut clauses := #[]
  for line in rest do
    let toks := (line.splitOn " ").filter (!·.isEmpty)
    let "0" :: body := toks.reverse | throw "missing clause terminator"
    let mut clause : CNF.Clause Nat := .empty
    for tok in body.reverse do
      let some i := tok.toInt? | throw "bad integer"
      if i == 0 || i.natAbs > nv then throw "literal outside header range"
      clause := clause.add (i.natAbs - 1) (i > 0)
    clauses := clauses.push clause
  return ⟨clauses⟩

def main (args : List String) : IO Unit := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: StreamLRAT38 CNF LRAT")
  let cnf ← IO.ofExcept (parseCNF (← IO.FS.readFile cnfPath))
  let handle ← IO.FS.Handle.mk proofPath .read
  let mut result : Result cnf := .next (start cnf)
  let mut pending : ByteArray := ByteArray.empty
  let mut n : Nat := 0
  let mut bytes : Nat := 0
  repeat
    let b ← handle.read (4 * 1024 * 1024)
    if b.isEmpty then
      if !pending.isEmpty then throw (IO.userError "unfinished LRAT line")
      break
    bytes := bytes + b.size
    let all := pending ++ b
    let mut k := all.size
    while k > 0 && all[k-1]! != 10 do k := k - 1
    if k == 0 then
      pending := all
      continue
    let chunk := all.extract 0 k
    pending := all.extract k all.size
    let cert ← IO.ofExcept (LRAT.parseLRATProof chunk)
    n := n + cert.size
    result := runChunk result cert
    match result with
    | .invalid => throw (IO.userError s!"LRAT invalid after {n} actions")
    | .unsat _ =>
      IO.println s!"Lean proof-carrying RUP checker: UNSAT; clauses={cnf.clauses.size} actions={n} bytesRead={bytes}"
      return
    | .next _ => pure ()
  throw (IO.userError "LRAT ended without checked contradiction")
