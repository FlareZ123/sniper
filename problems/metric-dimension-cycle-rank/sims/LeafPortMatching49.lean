import Std

namespace Agent49

/-- The alternating-reachability count behind the leaf-port lemma.
    s is the reachable left set, t its right neighborhood, and u
    the unmatched left vertices in that set. -/
theorem alternating_reachability_cycle_rank
    (s t u e components cycleRank : Nat)
    (hpartition : t + u = s)
    (hleftDegree : 2 * s <= e)
    (hcycleRank : e + components = s + t + cycleRank)
    (hcomponents : 1 <= components) :
    u + 1 <= cycleRank := by
  omega

/-- The matching deficiency is zero in the acyclic case and at most
    cycleRank-1 in the cyclic case. -/
theorem leaf_port_matching_deficiency
    (deficiency cycleRank : Nat)
    (hpositive : 0 < deficiency -> deficiency + 1 <= cycleRank) :
    deficiency <= max 0 (cycleRank - 1) := by
  by_cases h : deficiency = 0
  · simp [h]
  · have hp : 0 < deficiency := Nat.pos_of_ne_zero h
    have hbound := hpositive hp
    omega

end Agent49
