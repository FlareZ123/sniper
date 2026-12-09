import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Basic

open Std.Sat Std.Tactic.BVDecide.LRAT

-- DIMACS input emitted by the certificate generator has one clause per line.
def readCNF (path : System.FilePath) : IO (CNF Nat) := do
  let s ← IO.FS.readFile path
  let mut clauses : Array (CNF.Clause Nat) := #[]
  let mut header : Option (Nat × Nat) := none
  for raw in s.splitOn "\n" do
    let line := raw.trimAscii.toString
    if line.isEmpty || line.startsWith "c " then continue
    let fields := (line.splitOn " ").filter (· != "")
    if line.startsWith "p " then
      match fields with
      | ["p", "cnf", n, k] =>
        if header.isSome then throw (IO.userError "duplicate header")
        match n.toNat?, k.toNat? with
        | some n, some k => header := some (n,k)
        | _,_ => throw (IO.userError "invalid header")
      | _ => throw (IO.userError "invalid header")
    else
      let some (n,_) := header | throw (IO.userError "missing header")
      let mut lits : List (Literal Nat) := []
      let mut ended := false
      for f in fields do
        if ended then throw (IO.userError "trailing token")
        let some v := f.toInt? | throw (IO.userError "invalid literal")
        if v == 0 then ended := true
        else
          if v.natAbs > n then throw (IO.userError "literal out of range")
          lits := (v.natAbs-1, v>0)::lits
      if !ended then throw (IO.userError "unterminated clause")
      clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  let some (_,k) := header | throw (IO.userError "missing header")
  if clauses.size != k then throw (IO.userError "wrong clause count")
  return ⟨clauses⟩

-- The library proves the implication below. Runtime replay evaluates its checker;
-- this is not a kernel reduction of the entire external CNF / LRAT file.
#print axioms check_sound

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfFile, proofFile] =>
    let cnf ← readCNF cnfFile
    let proof ← loadLRATProof proofFile
    if check proof cnf then
      IO.println s!"PASS {cnf.clauses.size} clauses, {proof.size} steps"
      return 0
    else
      IO.eprintln "FAIL LRAT"
      return 1
  | _ =>
    IO.eprintln "usage: CheckLRAT76 CNF LRAT"
    return 2
