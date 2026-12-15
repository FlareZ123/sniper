import Std

namespace CoatomConnectivity83

variable {O P : Type}

/-- An occurrence omits a position when it does not use it. -/
def Omits (avoid : O → P → Prop) (o : O) (p : P) : Prop := avoid o p

/-- Two deleted positions share a rank-two lower pattern when one occurrence
    omits both of them. -/
def CoatomAdj (avoid : O → P → Prop) (p q : P) : Prop :=
  p ≠ q ∧ ∃ o, avoid o p ∧ avoid o q

inductive OccPath (step : O → O → Prop) : O → O → Prop where
  | refl (o : O) : OccPath step o o
  | cons {a b c : O} : step a b → OccPath step b c → OccPath step a c

inductive CoatomPath (adj : P → P → Prop) : P → P → Prop where
  | refl (p : P) : CoatomPath adj p p
  | cons {p q r : P} : adj p q → CoatomPath adj q r → CoatomPath adj p r

/-- If every adjacent pair of occurrences has a common omitted position,
    then the graph of deletions preserving the represented pattern is
    connected. -/
theorem connected_of_occurrence_path
    {step : O → O → Prop} {avoid : O → P → Prop}
    (hcommon : ∀ {a b}, step a b → ∃ z, avoid a z ∧ avoid b z)
    {a b : O} (hpath : OccPath step a b)
    {p q : P} (ha : avoid a p) (hb : avoid b q) :
    CoatomPath (CoatomAdj avoid) p q := by
  induction hpath generalizing p with
  | refl o =>
      by_cases hpq : p = q
      · subst q
        exact CoatomPath.refl p
      · exact CoatomPath.cons ⟨hpq, o, ha, hb⟩ (CoatomPath.refl q)
  | @cons a b c hab hbc ih =>
      by_cases hbp : avoid b p
      · exact ih hbp hb
      · obtain ⟨z, haz, hbz⟩ := hcommon hab
        have hpz : p ≠ z := by
          intro h
          subst z
          exact hbp hbz
        exact CoatomPath.cons ⟨hpz, a, ha, haz⟩ (ih hbz hb)

#print axioms connected_of_occurrence_path
end CoatomConnectivity83
