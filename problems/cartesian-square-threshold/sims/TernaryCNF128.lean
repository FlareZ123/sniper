import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF.Dimacs
import Std.Sat.CNF.Unit

open Std.Sat
open Std.Tactic.BVDecide
namespace TernaryCNF128

-- This finite arithmetic is base-three digitwise addition.
def addVec (d x y : Nat) : Nat :=
  (List.range d).foldl (fun a i => a + ((x / 3^i % 3 + y / 3^i % 3) % 3) * 3^i) 0

def rectangle (d x s t : Nat) : List Nat :=
  [x, addVec d x s, addVec d x t, addVec d (addVec d x s) t]

def selectedQuads (d : Nat) (shifts : List Nat) : List (List Nat) :=
  shifts.flatMap fun s => shifts.flatMap fun t =>
    if s > t then [] else (List.range (3^d)).filterMap fun x =>
      let q := rectangle d x s t
      if s == t && !(x < addVec d x s && x < addVec d (addVec d x s) t)
      then none else some q.eraseDups

def goodQuad (f : Nat → Bool) (q : List Nat) : Prop :=
  (∃ x ∈ q, f x = true) ∧ (∃ x ∈ q, f x = false)

def clause (q : List Nat) (pol : Bool) : CNF.Clause Nat :=
  .ofLiterals (q.map fun x => (x, pol))

def formula (qs : List (List Nat)) : CNF Nat :=
  ⟨([CNF.Clause.unit 0 true, CNF.Clause.unit 1 true, CNF.Clause.unit 2 false] ++
      qs.flatMap (fun q => [clause q true, clause q false])).toArray⟩

theorem clause_sat_of_witness {f : Nat → Bool} {q : List Nat} {p : Bool}
    (h : ∃ x ∈ q, f x = p) : (clause q p).Sat f := by
  obtain ⟨x, hx, hp⟩ := h
  apply CNF.Clause.sat_of_mem_of_eq (lit := (x,p))
  · change (x,p) ∈ (clause q p).literals
    simp [clause, List.mem_map, hx]
  · exact hp

theorem formula_sat_of_good {f : Nat → Bool} {qs : List (List Nat)}
    (h0 : f 0 = true) (h1 : f 1 = true) (h2 : f 2 = false)
    (h : ∀ q ∈ qs, goodQuad f q) : (formula qs).Sat f := by
  apply CNF.sat_of_all_mem_sat
  intro c hc
  change c ∈ ([CNF.Clause.unit 0 true, CNF.Clause.unit 1 true, CNF.Clause.unit 2 false] ++
      qs.flatMap (fun q => [clause q true, clause q false])).toArray at hc
  simp only [List.mem_toArray, List.mem_append, List.mem_cons, List.not_mem_nil, or_false,
    List.mem_flatMap] at hc
  rcases hc with (rfl | rfl | rfl) | ⟨q,hq,rfl | rfl⟩
  · simpa using h0
  · simpa using h1
  · simpa using h2
  · exact clause_sat_of_witness (h q hq).1
  · exact clause_sat_of_witness (h q hq).2

theorem selected_good_of_all {f : Nat → Bool} {d : Nat} {ss : List Nat}
    (h : ∀ x, x < 3^d → ∀ s ∈ ss, ∀ t ∈ ss, goodQuad f (rectangle d x s t)) :
    ∀ q ∈ selectedQuads d ss, goodQuad f q := by
  intro q hq
  unfold selectedQuads at hq
  simp only [List.mem_flatMap] at hq
  obtain ⟨s,hs,t,ht,hq⟩ := hq
  split at hq
  · simp at hq
  · rw [List.mem_filterMap] at hq
    obtain ⟨x,hx,hq⟩ := hq
    have hx' : x < 3^d := List.mem_range.mp hx
    split at hq
    · contradiction
    · simp only [Option.some.injEq] at hq
      subst q
      simpa [goodQuad, List.mem_eraseDups] using h x hx' s hs t ht

theorem lrat_excludes_template (proof : Array LRAT.IntAction) (d : Nat) (ss : List Nat)
    (checked : LRAT.check proof (formula (selectedQuads d ss)) = true)
    (f : Nat → Bool) (h0 : f 0 = true) (h1 : f 1 = true) (h2 : f 2 = false) :
    ¬ (∀ x, x < 3^d → ∀ s ∈ ss, ∀ t ∈ ss, goodQuad f (rectangle d x s t)) := by
  intro h
  exact (CNF.unsat_iff_not_sat.mp (LRAT.check_sound proof _ checked)) f
    (formula_sat_of_good h0 h1 h2 (selected_good_of_all h))

-- Columns of a 5 by d coefficient matrix are encoded as base-three integers.
def shiftsFromCols (cols : List Nat) : List Nat :=
  let d := cols.length
  (List.range d).map (fun i => 3^i) ++ (List.range 5).map (fun i =>
    (cols.zipIdx).foldl (fun a (c,j) => a + (c / 3^i % 3) * 3^j) 0)

#print axioms clause_sat_of_witness
#print axioms formula_sat_of_good
#print axioms selected_good_of_all
#print axioms lrat_excludes_template

end TernaryCNF128

def main (args : List String) : IO UInt32 := do
  match args with
  | mode :: path :: cols =>
    let cs ← cols.mapM fun c => match c.toNat? with
      | some n => pure n
      | none => throw (IO.userError s!"bad column {c}")
    if cs.isEmpty || cs.length > 8 || cs.any (· >= 243) then
      throw (IO.userError "expected nonempty list of at most eight base-three columns")
    let ss := TernaryCNF128.shiftsFromCols cs
    let f := TernaryCNF128.formula (TernaryCNF128.selectedQuads cs.length ss)
    if mode == "cnf" then
      IO.FS.writeFile path f.dimacs
      IO.println s!"CNF vars {3^cs.length} clauses {f.clauses.size}"
    else if mode == "check" then
      let proof ← LRAT.loadLRATProof path
      unless LRAT.check proof f do throw (IO.userError "LRAT check failed")
      IO.println s!"LRAT VERIFIED: {f.clauses.size} clauses, {proof.size} steps"
    else throw (IO.userError "mode must be cnf or check")
    return 0
  | _ => throw (IO.userError "usage: ternary-cnf (cnf|check) PATH COLUMNS...")
