import Std

namespace JointDegree112

/-- The monomial exponent cost of simultaneous linear and cubic
annihilators. Here s counts short variables, l long variables in the
linear annihilator, and c the rank of the cubic annihilator. -/
theorem joint_cost (s l c t : Nat) (hl : l ≤ c)
    (ht : 2*s + 8*l + 6*(c-l) ≤ t) :
    2*(s+l) + 6*c ≤ t := by omega

/-- The observed minimum ranks Z and C force a non-annihilating
factor when the available degree is below their joint cost. -/
theorem game_gate (s l c b t Z C : Nat)
    (hs : s ≤ b) (hl : l ≤ c) (hZ : Z ≤ s+l) (hC : C ≤ c)
    (ht : 2*s + 8*l + 6*(c-l) ≤ t) :
    2*Z + 6*max C (Z-b) ≤ t := by
  have h1 : Z-b ≤ c := by omega
  have h2 : max C (Z-b) ≤ c := by omega
  have h3 := joint_cost s l c t hl ht
  omega

/-- Abstract backward induction, with a state-dependent successor gate.
The winning test is sound whenever every nonzero dual vector admits a
nonzero multiplication into a winning successor. No assumptions about
finite-field geometry or actual candidate counts are encoded here. -/
theorem backward_sound {State Vector : Type} (remaining : State → Nat)
    (win : State → Prop) (nz : Vector → Prop)
    (step : State → Vector → State → Vector → Prop)
    (reach : State → Vector → Prop)
    (terminal : ∀ s v, remaining s = 0 → nz v → reach s v)
    (extend : ∀ s v s' v', step s v s' v' → reach s' v' → reach s v)
    (gate : ∀ s v, win s → nz v → remaining s > 0 →
        ∃ s' v', remaining s' < remaining s ∧ win s' ∧ nz v' ∧ step s v s' v') :
    ∀ s v, win s → nz v → reach s v := by
  intro s
  induction h : remaining s using Nat.strongRecOn generalizing s with
  | ind n ih =>
    intro v hw hn
    by_cases hz : n = 0
    · exact terminal s v (by omega) hn
    · obtain ⟨s',v',hdec,hw',hn',hst⟩ := gate s v hw hn (by omega)
      exact extend s v s' v' hst (ih (remaining s') (by omega) s' rfl v' hw' hn')

#print axioms joint_cost
#print axioms game_gate
#print axioms backward_sound
end JointDegree112
