import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Dimacs

open Std.Sat Std.Tactic.BVDecide.LRAT

/-- The checker used here has a kernel-checked soundness theorem.  DIMACS
variables are converted from positive 1-based identifiers to 0-based Nat. -/
def parseCNF (s : String) : Except String (CNF Nat) := do
  let mut clauses : Array (CNF.Clause Nat) := #[]
  let mut header : Option (Nat × Nat) := none
  for l in s.splitOn "\n" do
    let toks := (l.splitOn " ").filter (· != "")
    match toks with
    | [] => pure ()
    | "c" :: _ => pure ()
    | ["p", "cnf", n, m] =>
      if header.isSome then throw "duplicate header"
      let some nv := n.toNat? | throw "bad variable count"
      let some nc := m.toNat? | throw "bad clause count"
      header := some (nv,nc)
    | _ =>
      let some (nv, _) := header | throw "clause before header"
      let mut cl : CNF.Clause Nat := .empty
      let mut ended := false
      for t in toks do
        if ended then throw "data after clause terminator"
        let some v := t.toInt? | throw "invalid literal"
        if v == 0 then ended := true
        else
          if v.natAbs > nv then throw "literal beyond header"
          cl := cl.add (v.natAbs - 1) (v > 0)
      if !ended then throw "unterminated clause"
      clauses := clauses.push cl
  let some (_, nc) := header | throw "missing header"
  if clauses.size != nc then throw "clause count mismatch"
  return ⟨clauses⟩

-- Audit the theorem of the standard checker, not a native_decide proposition.
#print axioms Std.Tactic.BVDecide.LRAT.check_sound

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfPath, proofPath] =>
    let input ← IO.FS.readFile cnfPath
    let cnf ← match parseCNF input with
      | .ok x => pure x
      | .error e => throw (IO.userError e)
    let proof ← loadLRATProof proofPath
    if check proof cnf then
      IO.println s!"PASS {cnf.clauses.size} clauses; {proof.size} LRAT actions"
      return 0
    else
      IO.eprintln "FAIL LRAT"
      return 1
  | _ => throw (IO.userError "usage: VerifyCover96.cnf <dimacs> <lrat>")
