import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

open Std.Sat Std.Tactic.BVDecide.LRAT
open Std.Tactic.BVDecide.LRAT.Internal

-- Proof-checking transitions are the library's verified State operations.
-- The streaming frontend is used only to avoid retaining the complete proof.
def asClause (xs : Array Int) : CNF.Clause Nat :=
  CNF.Clause.ofLiterals (xs.toList.filterMap fun v =>
    if v == 0 then none else some (v.natAbs - 1, v > 0))

def checkStep (s : State) (a : IntAction) : Option (State × Bool) :=
  match a with
  | .del ids => some (s.deleteMany ids, false)
  | .addEmpty id hs =>
    if id == s.formula.size + 1 && s.checkEmpty hs then some (s, true) else none
  | .addRup id c hs =>
    let c := asClause c
    if id == s.formula.size + 1 && s.checkRup c hs then some (s.add c, false) else none
  | .addRat .. => none  -- deliberately accept only RUP, as in this certificate

-- The acceptance condition implies unsatisfiability, and every continuing
-- transition preserves logical entailment. These statements are kernel checked.
theorem checkStep_sound (s t : State) (a : IntAction) (done : Bool)
    (h : checkStep s a = some (t, done)) :
    (done = true → s.toCNF.Unsat) ∧ (done = false → CNF.Entails s.toCNF t.toCNF) := by
  cases a with
  | del ids =>
    simp [checkStep] at h
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨by simp, fun _ => State.entails_deleteMany⟩
  | addEmpty id hs =>
    simp only [checkStep] at h
    split at h
    next hh =>
      have hc : s.checkEmpty hs = true := by simp_all
      simp at h
      obtain ⟨rfl, rfl⟩ := h
      refine ⟨?_, by simp⟩
      intro _
      exact CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
        (State.entails_clause_empty_of_checkEmpty hc)
    next => contradiction
  | addRup id c hs =>
    simp only [checkStep] at h
    split at h
    next hh =>
      have hc : s.checkRup (asClause c) hs = true := by simp_all
      simp at h
      obtain ⟨rfl, rfl⟩ := h
      exact ⟨by simp, fun _ => State.entails_add_of_entails_clause (State.entails_clause_of_checkRup hc)⟩
    next => contradiction
  | addRat id c pivot hs rs => simp [checkStep] at h

#print axioms checkStep_sound

def parseDimacsLine (s : String) : IO (CNF.Clause Nat) := do
  let words := (s.trimAscii.toString.splitOn " ").filter (· != "")
  let mut lits : Array Int := #[]
  for w in words do
    match w.toInt? with
    | none => throw (IO.userError s!"invalid DIMACS integer {w}")
    | some n => lits := lits.push n
  if lits.back? != some 0 || (lits.pop.any (· == 0)) then
    throw (IO.userError "invalid clause termination")
  return asClause lits.pop

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "expected CNF LRAT")
  let f ← IO.FS.Handle.mk cnfPath .read
  let header ← f.getLine
  let ["p", "cnf", nv, nc] := header.trimAscii.toString.splitOn " " | throw (IO.userError "bad DIMACS header")
  let some nv := nv.toNat? | throw (IO.userError "bad variable count")
  let some nc := nc.toNat? | throw (IO.userError "bad clause count")
  let mut clauses : Array (Option (CNF.Clause Nat)) := Array.emptyWithCapacity nc
  for _ in [:nc] do
    let line ← f.getLine
    let clause ← parseDimacsLine line
    if clause.atoms.any (· >= nv) then throw (IO.userError "literal outside header range")
    clauses := clauses.push (some clause)
  if !(← f.getLine).isEmpty then throw (IO.userError "trailing DIMACS content")
  IO.println s!"Loaded {clauses.size} clauses"
  let mut st : State := ⟨clauses⟩
  let g ← IO.FS.Handle.mk proofPath .read
  let mut steps := 0
  repeat
    let line ← g.getLine
    if line.isEmpty then throw (IO.userError "no empty clause")
    if line.startsWith "c" then continue
    let .ok acts := parseLRATProof line.toUTF8 | throw (IO.userError s!"parse failure at step {steps}")
    if acts.size != 1 then throw (IO.userError "expected exactly one action per line")
    match checkStep st acts[0]! with
    | none => throw (IO.userError s!"proof check failed at step {steps}")
    | some (s, done) =>
      st := s
      steps := steps+1
      if done then
        IO.println s!"VERIFIED RUP UNSAT after {steps} actions, {st.formula.size} allocated clauses"
        return 0
      if steps % 100000 == 0 then IO.println s!"checked {steps} actions"
  return 1
