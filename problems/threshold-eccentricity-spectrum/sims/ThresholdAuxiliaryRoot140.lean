import Lean

/-! Core-only Lean audit of the zero-evaluation recurrence for the alternate
    auxiliary column. Here `a` and `b` are the two unnormalized column entries
    evaluated at x=0. A zero step gives (0,2a); a one step gives
    (2a-2b,2b). The initial special zero run has (0,0) at x=0. -/
namespace ThresholdAuxiliaryRoot140

def step (one : Bool) (v : Int × Int) : Int × Int :=
  if one then (2*v.1 - 2*v.2, 2*v.2) else (0, 2*v.1)

def advance (word : List Bool) (v : Int × Int) : Int × Int :=
  word.foldl (fun p one => step one p) v

theorem step_vanishes (one : Bool) : step one (0,0) = (0,0) := by
  cases one <;> decide

theorem advance_vanishes (word : List Bool) : advance word (0,0) = (0,0) := by
  induction word with
  | nil => rfl
  | cons h t ih =>
      simp only [advance, List.foldl_cons, step_vanishes]
      exact ih

theorem auxiliary_at_one (word : List Bool) (t : Int) :
  let p := advance word (0,0)
  (2-t)*p.1 - t*p.2 = 0 := by
  simp [advance_vanishes]

#print axioms advance_vanishes
#print axioms auxiliary_at_one
end ThresholdAuxiliaryRoot140
