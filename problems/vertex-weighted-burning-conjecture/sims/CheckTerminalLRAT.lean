import Std.Tactic.BVDecide.LRAT
open Std.Sat Std.Tactic.BVDecide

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

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: lean --run CheckTerminalLRAT.lean FILE.cnf FILE.lrat")
  let cnf ← IO.ofExcept (parseDIMACS (← IO.FS.readFile cnfPath))
  IO.println s!"CNF clauses: {cnf.clauses.size}"
  let proof ← IO.ofExcept (LRAT.parseLRATProof (← IO.FS.readBinFile proofPath))
  IO.println s!"LRAT actions: {proof.size}"
  if LRAT.check proof cnf then
    IO.println "PASS: Lean Std LRAT checker accepted UNSAT certificate"
    return 0
  else
    IO.eprintln "FAIL: LRAT rejected"
    return 1
