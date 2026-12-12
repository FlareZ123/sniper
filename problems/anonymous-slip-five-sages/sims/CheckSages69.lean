import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

def parseCNF69 (path : System.FilePath) : IO (CNF Nat) := do
  let h ← IO.FS.Handle.mk path .read
  let header ← h.getLine
  let hs := (header.trimAscii.toString.splitOn " ").filter (· != "")
  let ["p", "cnf", nv, nc] := hs | throw (IO.userError "bad DIMACS header")
  let some nv := nv.toNat? | throw (IO.userError "bad variable count")
  let some nc := nc.toNat? | throw (IO.userError "bad clause count")
  let mut cs : Array (CNF.Clause Nat) := #[]
  for _ in [:nc] do
    let line ← h.getLine
    let tokens := (line.trimAscii.toString.splitOn " ").filter (· != "")
    let mut clause : CNF.Clause Nat := .empty
    let mut ended := false
    for tok in tokens do
      let some i := tok.toInt? | throw (IO.userError "bad literal")
      if ended then throw (IO.userError "after zero")
      if i == 0 then ended := true
      else
        if i.natAbs > nv then throw (IO.userError "out of range")
        clause := clause.add (i.natAbs - 1) (i > 0)
    if !ended then throw (IO.userError "missing zero")
    cs := cs.push clause
  let tail ← h.getLine
  if tail != "" then throw (IO.userError "trailing data")
  return ⟨cs⟩

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage checker cnf lrat")
  let cnf ← parseCNF69 cnfPath
  let proof ← LRAT.loadLRATProof proofPath
  IO.println s!"clauses={cnf.clauses.size} actions={proof.size}"
  if LRAT.check proof cnf then
    IO.println "PASS: verified LRAT checker accepted"
    return 0
  else
    IO.eprintln "FAIL: LRAT rejected"
    return 1

#print axioms LRAT.check_sound
