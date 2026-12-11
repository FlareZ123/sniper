import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

-- Strict DIMACS reader; no silent dropping of malformed data.
def readCNF84 (path : String) : IO (CNF Nat) := do
  let s ← IO.FS.readFile path
  let mut cs : Array (CNF.Clause Nat) := #[]
  let mut hdr : Option (Nat × Nat) := none
  for raw in s.splitOn "\n" do
    let line := raw.trimAscii.toString
    if line.isEmpty || line.startsWith "c" then continue
    let toks := (line.splitOn " ").filter (· != "")
    if line.startsWith "p" then
      unless hdr.isNone do throw (IO.userError "duplicate header")
      let ["p", "cnf", nv, nc] := toks | throw (IO.userError "bad header")
      let some nv := nv.toNat? | throw (IO.userError "bad variable count")
      let some nc := nc.toNat? | throw (IO.userError "bad clause count")
      hdr := some (nv,nc)
      continue
    let some (nv,_) := hdr | throw (IO.userError "missing header")
    unless toks.getLast? = some "0" do throw (IO.userError "missing clause terminator")
    let mut clause : List (Nat × Bool) := []
    for tok in toks.dropLast do
      let some i := tok.toInt? | throw (IO.userError "bad literal")
      unless i != 0 && i.natAbs <= nv do throw (IO.userError "literal out of range")
      clause := clause ++ [(i.natAbs - 1, decide (i > 0))]
    cs := cs.push (CNF.Clause.ofLiterals clause)
  let some (_,nc) := hdr | throw (IO.userError "missing header")
  unless nc = cs.size do throw (IO.userError "clause count mismatch")
  return ⟨cs⟩

-- Std's check_sound is the theorem that converts accepted LRAT to UNSAT.
theorem checkedUnsat84 (p : Array LRAT.IntAction) (f : CNF Nat)
    (h : LRAT.check p f = true) : f.Unsat := LRAT.check_sound p f h

def main (args : List String) : IO Unit := do
  let [cnfPath,proofPath] := args | throw (IO.userError "usage: CNF LRAT")
  let cnf ← readCNF84 cnfPath
  let bytes ← IO.FS.readBinFile proofPath
  let .ok actions := LRAT.parseLRATProof bytes | throw (IO.userError "LRAT parse failure")
  unless LRAT.check actions cnf do throw (IO.userError "LRAT check failure")
  IO.println s!"PASS {cnf.clauses.size} clauses {actions.size} actions"
#print axioms checkedUnsat84
