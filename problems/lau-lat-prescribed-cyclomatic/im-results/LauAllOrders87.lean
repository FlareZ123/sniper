import Std

namespace LauAllOrders87

-- At most two candidate starts are excluded per previously reserved pair.
theorem freshPair (P delta : Nat) (used : List Nat)
    (hsize : 2 * used.length < P - delta) :
    ∃ i : Nat, i + delta < P ∧ i ∉ used ∧ i + delta ∉ used := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range (P-delta) ⊆ used ++ used.map (fun x => x-delta) := by
    intro i hi
    have hir : i < P-delta := List.mem_range.mp hi
    have hij : i+delta<P := by omega
    by_cases hm : i ∈ used
    · exact List.mem_append_left _ hm
    · have hj : i+delta ∈ used := by
        apply Classical.byContradiction
        intro hj
        exact hn ⟨i,hij,hm,hj⟩
      apply List.mem_append_right
      apply List.mem_map.mpr
      exact ⟨i+delta,hj,by omega⟩
  have hlen := (List.nodup_range (n := P-delta)).length_le_of_subset sub
  simp at hlen
  omega

-- Flipping the two distinct labels of a leaf preserves its weight.
theorem flipWeight (M z : Nat) (hz : z ≤ M) :
    z + (2*M+1-z) = 2*M+1 ∧
    (2*M+1-z)+z = 2*M+1 ∧
    z < 2*M+1-z := by omega

-- If z is congruent to M modulo q, the hub increment is 1 modulo q.
theorem flipResidue (M z q t : Int) (h : M-z=q*t) :
    q ∣ (2*M+1-2*z)-1 := by
  refine ⟨2*t, ?_⟩
  calc
    (2*M+1-2*z)-1 = 2*(M-z) := by omega
    _ = 2*(q*t) := by rw [h]
    _ = q*(2*t) := by rw [← Int.mul_assoc, Int.mul_comm 2 q, Int.mul_assoc]

-- Equal-sum pairs: exchanging just the smaller members transfers delta.
theorem pairTransfer (lo hi i j : Int) (h : i ≤ j) :
    (lo+j)+(hi-i) = (lo+hi)+(j-i) ∧
    (lo+i)+(hi-j) = (lo+hi)-(j-i) ∧ 0 ≤ j-i := by omega

-- Exact peripheral/edge+vertex-label ledger, for arbitrary cutoff.
theorem complementRange (B M z : Nat) (hB : B < z) (hz : z ≤ M) :
    M < 2*M+1-z ∧ 2*M+1-z ≤ 2*M-B := by omega

theorem complementInjective (M z w : Nat) (hz : z ≤ M) (hw : w ≤ M)
    (h : 2*M+1-z=2*M+1-w) : z=w := by omega

#print axioms freshPair
#print axioms flipWeight
#print axioms flipResidue
#print axioms pairTransfer
#print axioms complementRange
#print axioms complementInjective
end LauAllOrders87
