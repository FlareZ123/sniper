import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Tactic.BVDecide.LRAT.Internal.Basic
import Std.Tactic.BVDecide.LRAT.Internal.Add
import Std.Tactic.BVDecide.LRAT.Internal.Delete
import Std.Tactic.BVDecide.LRAT.Internal.Rup
import Std.Tactic.BVDecide.LRAT.Internal.Empty
import Std.Tactic.BVDecide.LRAT.Internal.Rat
open Std.Sat Std.Tactic.BVDecide LRAT.Internal

namespace P5Stream110
inductive Result where
 | failed
 | unsat
 | next (s : State)

def convert (clause : Array Int) : CNF.Clause Nat :=
    .ofLiterals <| clause.toList.filterMap fun i =>
      if i > 0 then some (i.natAbs-1,true)
      else if i < 0 then some (i.natAbs-1,false) else none

def step (s : State) (a : LRAT.IntAction) : Result :=
  match a with
  | .addEmpty _ hints => if s.checkEmpty hints then .unsat else .failed
  | .addRup _ c hints => if s.checkRup (convert c) hints then .next (s.add (convert c)) else .failed
  | .addRat _ c p rh ah => if s.checkRat (convert c) (p.1-1,p.2) rh ah then .next (s.add (convert c)) else .failed
  | .del ids => .next (s.deleteMany ids)

def Sound (s : State) : Result → Prop
  | .failed => True
  | .unsat => s.toCNF.Unsat
  | .next t => t.toCNF.Unsat → s.toCNF.Unsat

theorem step_sound (s : State) (a : LRAT.IntAction) : Sound s (step s a) := by
  cases a with
  | addEmpty id h =>
    simp only [step]; split <;> rename_i hh
    · apply CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
      exact State.entails_clause_empty_of_checkEmpty hh
    · trivial
  | addRup id c h =>
    simp only [step]; split <;> rename_i hh
    · intro hu
      apply CNF.unsat_of_entails_unsat (h1 := hu)
      exact State.entails_add_of_entails_clause (State.entails_clause_of_checkRup hh)
    · trivial
  | addRat id c p rh ah =>
    simp only [step]; split <;> rename_i hh
    · intro hu
      apply CNF.unsat_of_forall_exists
      intro a ha
      apply State.unsat_of_unsat_of_checkRat hh ha
      exact hu
    · trivial
  | del ids =>
    intro hu
    apply CNF.unsat_of_entails_unsat (h1 := hu)
    exact State.entails_deleteMany

def chunk (s : State) : List LRAT.IntAction → Result
  | [] => .next s
  | a::as => match step s a with
    | .failed => .failed
    | .unsat => .unsat
    | .next t => chunk t as

theorem chunk_sound (s : State) (as : List LRAT.IntAction) : Sound s (chunk s as) := by
  induction as generalizing s with
  | nil => exact fun h => h
  | cons a as ih =>
    have hs := step_sound s a
    simp only [chunk]
    cases he : step s a with
    | failed => trivial
    | unsat => simpa [he] using hs
    | next t =>
      have ht := ih t
      have hst : t.toCNF.Unsat → s.toCNF.Unsat := by simpa [he,Sound] using hs
      change Sound s (chunk t as)
      cases hres : chunk t as with
      | failed => trivial
      | unsat => exact hst (by simpa [hres,Sound] using ht)
      | next u => change u.toCNF.Unsat → s.toCNF.Unsat; intro hu; exact hst ((by simpa [hres,Sound] using ht : u.toCNF.Unsat → t.toCNF.Unsat) hu)

def allChunks (s : State) : List (List LRAT.IntAction) → Result
  | [] => .next s
  | a::as => match chunk s a with
    | .failed => .failed
    | .unsat => .unsat
    | .next t => allChunks t as

theorem allChunks_sound (s : State) (as : List (List LRAT.IntAction)) : Sound s (allChunks s as) := by
  induction as generalizing s with
  | nil => exact fun h => h
  | cons a as ih =>
    have hs := chunk_sound s a
    simp only [allChunks]
    cases he : chunk s a with
    | failed => trivial
    | unsat => simpa [he] using hs
    | next t =>
      have ht := ih t
      have hst : t.toCNF.Unsat → s.toCNF.Unsat := by simpa [he,Sound] using hs
      change Sound s (allChunks t as)
      cases hres : allChunks t as with
      | failed => trivial
      | unsat => exact hst (by simpa [hres,Sound] using ht)
      | next u => change u.toCNF.Unsat → s.toCNF.Unsat; intro hu; exact hst ((by simpa [hres,Sound] using ht : u.toCNF.Unsat → t.toCNF.Unsat) hu)

theorem check_sound (cnf : CNF Nat) (as : List (List LRAT.IntAction))
    (h : allChunks (State.ofCNF cnf) as = .unsat) : cnf.Unsat := by
  have hs := allChunks_sound (State.ofCNF cnf) as
  rw [h] at hs
  simpa [Sound] using hs
end P5Stream110

def readCNF (path : String) : IO (CNF Nat) := do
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


def main (args : List String) : IO Unit := do
  let cnfPath::proofPaths := args | throw (IO.userError "usage: CNF chunk1 chunk2 ...")
  let cnf ← readCNF cnfPath
  let mut s := State.ofCNF cnf
  let mut n : Nat := 0
  let mut k : Nat := 0
  for path in proofPaths do
    let bytes ← IO.FS.readBinFile path
    let .ok actions := LRAT.parseLRATProof bytes | throw (IO.userError s!"parse failure {path}")
    n := n+actions.size
    k := k+1
    match P5Stream110.chunk s actions.toList with
    | .failed => throw (IO.userError s!"check failed at chunk {k}")
    | .unsat => IO.println s!"PASS {cnf.clauses.size} clauses {n} actions in {k} chunks"; return
    | .next t => s := t
    IO.println s!"checked chunk {k}, {n} actions"
  throw (IO.userError "no checked contradiction")
#print axioms P5Stream110.check_sound
