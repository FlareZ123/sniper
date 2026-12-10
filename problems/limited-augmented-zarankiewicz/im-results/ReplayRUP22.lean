import Std.Tactic.BVDecide.LRAT
open Std.Sat Std.Tactic.BVDecide.LRAT

def loadCNF (path : System.FilePath) : IO (CNF Nat) := do
  let txt ← IO.FS.readFile path
  let lines := (txt.splitOn "\n").filter (· != "")
  let some header := lines.head? | throw (IO.userError "missing header")
  let ["p", "cnf", ns, ms] := header.splitOn " " | throw (IO.userError "bad header")
  let some n := ns.toNat? | throw (IO.userError "bad variable count")
  let some m := ms.toNat? | throw (IO.userError "bad clause count")
  let mut clauses := #[]
  for line in lines.tail do
    let toks := (line.splitOn " ").filter (· != "")
    let mut clause : List (Literal Nat) := []
    let mut ended := false
    for tok in toks do
      if ended then throw (IO.userError "data after zero")
      let some i := tok.toInt? | throw (IO.userError "bad literal")
      if i == 0 then ended := true
      else
        if i.natAbs > n then throw (IO.userError "literal out of range")
        clause := (i.natAbs - 1, i > 0) :: clause
    if !ended then throw (IO.userError "missing zero")
    clauses := clauses.push (CNF.Clause.ofLiterals clause.reverse)
  if clauses.size != m then throw (IO.userError "clause count mismatch")
  return ⟨clauses⟩

-- The actual replay runs the verified checker through Lean's executable
-- evaluator. It is not a kernel-reduced theorem for this giant certificate.
#print axioms Std.Tactic.BVDecide.LRAT.check_sound

def main (args : List String) : IO Unit := do
  let [cnfFile, proofFile] := args | throw (IO.userError "usage: lean --run ReplayRUP22.lean input.cnf proof.lrat")
  let cnf ← loadCNF cnfFile
  let proof ← loadLRATProof proofFile
  IO.println s!"parsed clauses={cnf.clauses.size} actions={proof.size}"
  if check proof cnf then IO.println "Lean verified LRAT checker PASS"
  else throw (IO.userError "Lean LRAT checker FAIL")
