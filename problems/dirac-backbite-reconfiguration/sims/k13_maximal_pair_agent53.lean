import Lean

/-- In an equivalence relation, if (F,T) is a disconnected pair of maximal
common-overlap and S lies in F's component, then S cannot have larger
overlap with T. This is the abstract justification for the exact BFS
improvement-witness predicate. -/
theorem maximal_disconnected_pair_no_improvement
    {State : Type}
    (sameComponent : State -> State -> Prop)
    (overlap : State -> State -> Nat)
    (trans : forall {a b c}, sameComponent a b -> sameComponent b c -> sameComponent a c)
    (F T S : State)
    (maximal : forall A B, not (sameComponent A B) -> overlap A B <= overlap F T)
    (disconnected : not (sameComponent F T))
    (reachableFromF : sameComponent F S) :
    overlap S T <= overlap F T := by
  apply maximal S T
  intro connectedST
  exact disconnected (trans reachableFromF connectedST)

/-- The residual degree count: a deficit of 75 needs at least 38 edges if
one added edge can contribute at most two degree units. -/
theorem k13_required_edges : (75 + 1) / 2 = 38 := by
  decide

theorem k13_conflict_bound_impossible (m : Nat)
    (need : 75 <= 2 * m) (independentBound : m <= 31) : False := by
  omega
