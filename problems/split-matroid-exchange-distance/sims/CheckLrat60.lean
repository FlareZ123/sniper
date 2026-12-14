import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF

open Std.Sat Std.Tactic.BVDecide

/-- Parse the strict DIMACS subset emitted by the certificate generator.
    Literals are zero-based in Lean, one-based in DIMACS. -/
def readCNF (path : System.FilePath) : IO (CNF Nat) := do
  let raw ← IO.FS.readFile path
  let lines := raw.splitOn "\n"
  let header := lines.head!.splitOn " "
  match header with
  | ["p", "cnf", nv, nc] =>
    let some vars := nv.toNat? | throw (IO.userError "bad variable count")
    let some count := nc.toNat? | throw (IO.userError "bad clause count")
    let mut cnf := CNF.emptyWithCapacity count
    for ln in lines.tail do
      if !ln.isEmpty then
        let mut clause := CNF.Clause.empty
        let mut ended := false
        for token in ln.splitOn " " do
          if ended then throw (IO.userError "after terminal zero")
          let some lit := token.toInt? | throw (IO.userError "bad literal")
          if lit == 0 then ended := true
          else
            if lit.natAbs > vars then throw (IO.userError "variable outside header")
            clause := clause.add (lit.natAbs - 1) (lit > 0)
        unless ended do throw (IO.userError "unterminated clause")
        cnf := cnf.add clause
    unless cnf.clauses.size == count do throw (IO.userError "wrong clause count")
    return cnf
  | _ => throw (IO.userError "bad DIMACS header")

/-- The executable check invokes the same proved-sound LRAT checker as bv_decide.
    Its file parsing and execution are distinct from a closed kernel theorem. -/
def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfPath, proofPath] =>
    let cnf ← readCNF cnfPath
    IO.println s!"clauses {cnf.clauses.size}"
    let bytes ← IO.FS.readBinFile proofPath
    match LRAT.parseLRATProof bytes with
    | .error e => throw (IO.userError s!"LRAT parse failed: {e}")
    | .ok proof =>
      IO.println s!"actions {proof.size}"
      if LRAT.check proof cnf then
        IO.println "PASS: verified LRAT.check (check_sound)"
        return 0
      else
        IO.println "FAIL"
        return 1
  | _ => throw (IO.userError "usage: CheckLrat60 CNF LRAT")

#print axioms LRAT.check_sound
