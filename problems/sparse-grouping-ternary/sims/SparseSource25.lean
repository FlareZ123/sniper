import TernaryObstruction
import SparseThreshold25

namespace SparseSource25

theorem mass_eq (f : Nat → Nat) (h k : Nat) :
    TernaryObstruction.mass f h k = SparseThreshold25.mass f h k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [TernaryObstruction.mass, SparseThreshold25.mass, ih]

theorem heavyCount_eq (f : Nat → Nat) (n p q : Nat) :
    TernaryObstruction.heavyCount f n p q = SparseThreshold25.heavyCount f n p q := by
  simp only [TernaryObstruction.heavyCount, SparseThreshold25.heavyCount, mass_eq]

theorem sparse_eq (f : Nat → Nat) (n p q : Nat) :
    TernaryObstruction.Sparse f n p q ↔ SparseThreshold25.Sparse f n p q := by
  simp only [TernaryObstruction.Sparse, SparseThreshold25.Sparse, heavyCount_eq]

/-- Independently stated original rational negation, with arbitrary positive rational input threshold. -/
theorem source_rational_negation : SparseThreshold25.RationalNegation := by
  apply SparseThreshold25.lift_counterexample
  intro p q m d L hp hpq hm hd
  simpa only [mass_eq,sparse_eq] using TernaryObstruction.rational_counterexample p q m d L hp hpq hm hd

#print axioms mass_eq
#print axioms sparse_eq
#print axioms source_rational_negation
end SparseSource25
