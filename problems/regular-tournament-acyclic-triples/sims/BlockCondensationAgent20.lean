import Std

namespace BlockCondensationAgent20

-- The six quotient classes are named by (double block, singleton block).
inductive Class
  | AB | BA | BC | CB | CA | AC
  deriving DecidableEq, Repr

-- A directed edge represents a possible change of class. Self-loops stand
-- for moves internal to a class and do not affect the condensation.
def step : Class → Class → Prop
  | .AB, .BA => True
  | .AB, .AC => True
  | .BC, .CB => True
  | .BC, .BA => True
  | .CA, .AC => True
  | .CA, .CB => True
  | x, y => x = y

def sink : Class → Prop
  | .BA | .CB | .AC => True
  | _ => False

inductive Reach : Class → Class → Prop
  | refl (x) : Reach x x
  | step {x y z} : step x y → Reach y z → Reach x z

theorem sink_closed : ∀ x y, sink x → step x y → sink y := by
  intro x y hs hxy
  cases x <;> cases y <;> simp [sink, step] at *

theorem sink_invariant : ∀ x y, sink x → Reach x y → sink y := by
  intro x y hs hreach
  induction hreach with
  | refl => exact hs
  | step hxy hyz ih => exact ih (sink_closed _ _ hs hxy)

theorem no_reach_BA_to_AB : ¬ Reach .BA .AB := by
  intro h
  have hs : sink .BA := by simp [sink]
  have ht := sink_invariant .BA .AB hs h
  simp [sink] at ht

end BlockCondensationAgent20
