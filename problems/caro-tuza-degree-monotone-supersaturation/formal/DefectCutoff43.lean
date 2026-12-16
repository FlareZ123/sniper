import Lean
namespace DefectCutoff43

def improvedT (r A B : Nat) : Nat :=
  max (A*B + (r^3+1)/2) (2*r^3)

theorem improvedT_dominates_stability_bound
    (r A B t : Nat)
    (h : 2*t <= 2*A*B+r^3) :
    t <= improvedT r A B := by
  have hceil : r^3 <= 2*((r^3+1)/2) := by omega
  have hab : 2*A*B = 2*(A*B) := by grind
  rw [hab] at h
  have htwice : 2*t <= 2*(A*B+(r^3+1)/2) := by omega
  have ht : t <= A*B+(r^3+1)/2 := by omega
  exact Nat.le_trans ht (Nat.le_max_left _ _)

theorem improvedT_retains_canonical_margin (r A B : Nat) :
    2*r^3 <= improvedT r A B := by
  exact Nat.le_max_right _ _

end DefectCutoff43

#print axioms DefectCutoff43.improvedT_dominates_stability_bound
#print axioms DefectCutoff43.improvedT_retains_canonical_margin
