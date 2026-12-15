import Std

/-!
Arithmetic budget for rooted radius-two DRS with repeated parent types.
Each list entry is (parent-set size, multiplicity). baseEdges counts the
collapsed graph's branch edges, type edges, and incidences. cycleRank
counts branch edges, repeated sink incidences, and all actual sink edges.
-/
namespace RadiusTwoMultitypeDRS85

def debt (xs : List (Nat × Nat)) : Nat :=
  (xs.map fun p => p.2 - 1).sum

def baseEdges (branchEdges typeEdges : Nat) (xs : List (Nat × Nat)) : Nat :=
  branchEdges + typeEdges + (xs.map fun p => p.1 - 1).sum + xs.length

def cycleRank (branchEdges sinkEdges : Nat) (xs : List (Nat × Nat)) : Nat :=
  branchEdges + (xs.map fun p => p.2 * (p.1 - 1)).sum + sinkEdges

theorem per_type_budget (k t : Nat) (hk : 2 ≤ k) (ht : 1 ≤ t) :
    (t - 1) + (k - 1) ≤ t * (k - 1) := by
  have hk' : 1 ≤ k - 1 := by omega
  have ht' : t = (t - 1) + 1 := by omega
  have hm : (t - 1) * 1 ≤ (t - 1) * (k - 1) :=
    Nat.mul_le_mul_left (t - 1) hk'
  calc
    (t - 1) + (k - 1) ≤ (t - 1) * (k - 1) + (k - 1) := by
      simpa using Nat.add_le_add_right hm (k - 1)
    _ = t * (k - 1) := by rw [ht']; simp [Nat.add_mul]

theorem sum_type_budget (xs : List (Nat × Nat))
    (hsize : ∀ p ∈ xs, 2 ≤ p.1) (hmult : ∀ p ∈ xs, 1 ≤ p.2) :
    debt xs + (xs.map fun p => p.1 - 1).sum ≤
      (xs.map fun p => p.2 * (p.1 - 1)).sum := by
  induction xs with
  | nil => simp [debt]
  | cons p ps ih =>
    have hpSize := hsize p (by simp)
    have hpMult := hmult p (by simp)
    have hpsSize : ∀ q ∈ ps, 2 ≤ q.1 := by
      intro q hq; exact hsize q (by simp [hq])
    have hpsMult : ∀ q ∈ ps, 1 ≤ q.2 := by
      intro q hq; exact hmult q (by simp [hq])
    have hp := per_type_budget p.1 p.2 hpSize hpMult
    have ht := ih hpsSize hpsMult
    simp only [debt, List.map_cons, List.sum_cons] at *
    omega

theorem connected_budget (n branchEdges typeEdges sinkEdges : Nat)
    (xs : List (Nat × Nat))
    (hsize : ∀ p ∈ xs, 2 ≤ p.1) (hmult : ∀ p ∈ xs, 1 ≤ p.2)
    (htype : typeEdges ≤ sinkEdges)
    (hconnected : n + xs.length ≤ baseEdges branchEdges typeEdges xs + 1) :
    n - 1 + debt xs ≤ cycleRank branchEdges sinkEdges xs := by
  have hsum := sum_type_budget xs hsize hmult
  have hbase : n - 1 ≤ branchEdges + typeEdges +
      (xs.map fun p => p.1 - 1).sum := by
    unfold baseEdges at hconnected
    omega
  unfold cycleRank
  omega

end RadiusTwoMultitypeDRS85

#print axioms RadiusTwoMultitypeDRS85.per_type_budget
#print axioms RadiusTwoMultitypeDRS85.sum_type_budget
#print axioms RadiusTwoMultitypeDRS85.connected_budget


namespace RadiusTwoMultitypeDRS85

theorem outer_layer_budget (outerVertices newEdges : Nat)
    (hparents : 2 * outerVertices ≤ newEdges) :
    outerVertices ≤ newEdges - outerVertices := by
  omega

theorem lifted_cycle_budget (baseMarks baseRank outerVertices newEdges : Nat)
    (hbase : baseMarks ≤ baseRank)
    (hparents : 2 * outerVertices ≤ newEdges) :
    baseMarks + outerVertices ≤ baseRank + newEdges - outerVertices := by
  have houter := outer_layer_budget outerVertices newEdges hparents
  omega

end RadiusTwoMultitypeDRS85

#print axioms RadiusTwoMultitypeDRS85.outer_layer_budget
#print axioms RadiusTwoMultitypeDRS85.lifted_cycle_budget
