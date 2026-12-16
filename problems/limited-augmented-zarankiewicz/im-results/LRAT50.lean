import Std.Tactic.BVDecide.LRAT.Parser
import Std.Tactic.BVDecide.LRAT.Checker
open Std.Sat Std.Tactic.BVDecide

def parseCNF (s : String) : IO (CNF Nat) := do
  let mut clauses := #[]
  for line in s.splitOn "\n" do
    let ws := (line.splitOn " ").filter (· != "")
    if ws.isEmpty || ws.head! == "p" || ws.head! == "c" then continue
    let mut lits : List (Nat × Bool) := []
    for w in ws do
      let some i := w.toInt? | throw (IO.userError s!"Bad DIMACS literal {w}")
      if i != 0 then lits := (i.natAbs - 1, i > 0) :: lits
    clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  return ⟨clauses⟩

-- The checker is verified in Lean; this theorem exposes its proof obligation.
theorem certificate_sound (cnf : CNF Nat) (p : Array LRAT.IntAction)
    (h : LRAT.check p cnf = true) : cnf.Unsat := LRAT.check_sound p cnf h
#print axioms certificate_sound

def main (args : List String) : IO Unit := do
  let [cf, pf] := args | throw (IO.userError "usage: LRAT50 CNF LRAT")
  let cnf ← parseCNF (← IO.FS.readFile cf)
  let prf ← match LRAT.parseLRATProof (← IO.FS.readBinFile pf) with
    | .ok p => pure p
    | .error e => throw (IO.userError e)
  IO.println s!"clauses={cnf.clauses.size} actions={prf.size}"
  if LRAT.check prf cnf then IO.println "Lean verified LRAT checker: PASS"
  else throw (IO.userError "certificate rejected")
