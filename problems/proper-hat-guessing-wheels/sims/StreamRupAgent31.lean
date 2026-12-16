import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Tactic.BVDecide.LRAT.Internal.Add
import Std.Tactic.BVDecide.LRAT.Internal.Delete
import Std.Tactic.BVDecide.LRAT.Internal.Empty
open Std.Sat Std.Tactic.BVDecide
open LRAT.Internal
namespace StreamRup31

def convert (c : Array Int) : CNF.Clause Nat :=
  CNF.Clause.ofLiterals (c.toList.filterMap fun i =>
    if i > 0 then some (i.natAbs - 1, true) else
    if i < 0 then some (i.natAbs - 1, false) else none)

inductive Result where
  | reject
  | accept
  | next (s : State)

def advance (s : State) (a : LRAT.IntAction) : Result :=
  match a with
  | .addEmpty id hs => if id == s.formula.size + 1 && s.checkEmpty hs then .accept else .reject
  | .addRup id c hs =>
    let c' := convert c
    if id == s.formula.size + 1 && s.checkRup c' hs then .next (s.add c') else .reject
  | .addRat .. => .reject
  | .del ids => .next (s.deleteMany ids)

theorem advance_sound (s : State) (a : LRAT.IntAction) :
    match advance s a with
    | .reject => True
    | .accept => s.toCNF.Unsat
    | .next t => s.toCNF.Entails t.toCNF := by
  cases a with
  | addEmpty id hs =>
    by_cases h : (id == s.formula.size + 1 && s.checkEmpty hs) = true
    · simp only [advance, h, ite_true]
      apply CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
      exact State.entails_clause_empty_of_checkEmpty (Bool.and_eq_true_iff.mp h).2
    · simp [advance,h]
  | addRup id c hs =>
    by_cases h : (id == s.formula.size + 1 && s.checkRup (convert c) hs) = true
    · simp only [advance,h,ite_true]
      exact State.entails_add_of_entails_clause (State.entails_clause_of_checkRup (Bool.and_eq_true_iff.mp h).2)
    · simp [advance,h]
  | addRat => trivial
  | del ids => exact State.entails_deleteMany

def checkActions (s : State) : List LRAT.IntAction → Bool
  | [] => false
  | a :: as => match advance s a with
    | .reject => false
    | .accept => true
    | .next t => checkActions t as

theorem checkActions_sound (s : State) (as : List LRAT.IntAction)
    (h : checkActions s as = true) : s.toCNF.Unsat := by
  induction as generalizing s with
  | nil => simp [checkActions] at h
  | cons a as ih =>
    have hs := advance_sound s a
    simp only [checkActions] at h
    split at h
    · contradiction
    · rename_i he
      simpa [he] using hs
    · rename_i t he
      have he' : s.toCNF.Entails t.toCNF := by simpa [he] using hs
      exact CNF.unsat_of_entails_unsat (h1 := ih t h) he'

theorem check_sound (cnf : CNF Nat) (as : List LRAT.IntAction)
    (h : checkActions (.ofCNF cnf) as = true) : cnf.Unsat := by
  simpa using checkActions_sound (.ofCNF cnf) as h

#print axioms advance_sound
#print axioms check_sound

-- The parser reads one line at a time; the only retained proof state is the live CNF.
def parseAction (line : String) : IO LRAT.IntAction := do
  IO.ofExcept (LRAT.Parser.Text.parseAction.run line.toUTF8)

def checkFile (cnf : CNF Nat) (file : String) : IO Unit := do
  let fh ← IO.FS.Handle.mk file .read
  let mut state := State.ofCNF cnf
  let mut count := 0
  repeat
    let line ← fh.getLine
    if line.isEmpty then throw (IO.userError "proof ended before empty clause")
    if line.startsWith "c" then continue
    let act ← parseAction line
    count := count + 1
    match advance state act with
    | .reject => throw (IO.userError s!"rejected action {count}")
    | .accept =>
      IO.println s!"Lean streaming RUP ACCEPT: {count} actions"
      return
    | .next s => state := s
    if count % 1000000 == 0 then IO.println s!"checked {count} actions"

-- Input DIMACS written by the repository generators (one clause per line).
def loadCNF (file : String) : IO (CNF Nat) := do
  let fh ← IO.FS.Handle.mk file .read
  let mut clauses := #[]
  let mut count : Option Nat := none
  repeat
    let line ← fh.getLine
    if line.isEmpty then break
    let words := (line.trimAscii.toString.splitOn " ").filter (· != "")
    match words with
    | ["p", "cnf", _n, m] => count := m.toNat?
    | "c" :: _ => pure ()
    | _ =>
      let ints ← IO.ofExcept (words.mapM fun w => match w.toInt? with
        | some i => .ok i | none => .error s!"bad literal {w}")
      unless ints.getLast? == some 0 do throw (IO.userError "unterminated clause")
      let lits := ints.dropLast
      if lits.contains 0 then throw (IO.userError "internal zero")
      clauses := clauses.push (convert lits.toArray)
  unless count == some clauses.size do throw (IO.userError "wrong clause count")
  return ⟨clauses⟩

end StreamRup31

def main (args : List String) : IO Unit := do
  let [cnf, proof] := args | throw (IO.userError "usage: CNF LRAT")
  let c ← StreamRup31.loadCNF cnf
  StreamRup31.checkFile c proof
