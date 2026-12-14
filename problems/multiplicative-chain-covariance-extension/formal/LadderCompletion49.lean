import Std

/-!
Exact integral Gram data for the five-level covariance completion.

E is EIGHT times the original covariance matrix (four times doubled covariance).
Its diagonal entries are 8; comparable distinct pairs have entry 4 exactly
at integer quotient 4 or 6 and zero otherwise. The five unspecified entries
are 2,3,4,3,2.

The kernel checks M*E = V*diag(w)*V^T, M>0, all w>0, and a lower-triangular V
with positive diagonal. Consequently this is positive definite over the reals
by the elementary weighted-sum-of-squares argument. That generic real
linear-algebra implication is analytic here, not claimed as a Lean theorem.
This exact completion proves that six levels are the first infeasible length
in THIS fixed nested two-ray ladder. It is not a minimum over arbitrary
integer-index sets.
-/
set_option maxRecDepth 1000000
set_option maxHeartbeats 10000000

namespace LadderCompletion49

def total {n : Nat} (f : Fin n → Int) : Int :=
  ((List.finRange n).map f).sum

def indices (i : Fin 10) : Nat :=
  ([2,3,12,18,72,108,432,648,2592,3888] : List Nat).getD i.val 0

def E (i j : Fin 10) : Int :=
  (([
    [8, 2, 4, 0, 0, 0, 0, 0, 0, 0],
    [2, 8, 4, 4, 0, 0, 0, 0, 0, 0],
    [4, 4, 8, 3, 4, 0, 0, 0, 0, 0],
    [0, 4, 3, 8, 4, 4, 0, 0, 0, 0],
    [0, 0, 4, 4, 8, 4, 4, 0, 0, 0],
    [0, 0, 0, 4, 4, 8, 4, 4, 0, 0],
    [0, 0, 0, 0, 4, 4, 8, 3, 4, 0],
    [0, 0, 0, 0, 0, 4, 3, 8, 4, 4],
    [0, 0, 0, 0, 0, 0, 4, 4, 8, 2],
    [0, 0, 0, 0, 0, 0, 0, 4, 2, 8]
  ] : List (List Int)).getD i.val []).getD j.val 0

def V (i j : Fin 10) : Int :=
  (([
    [4, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [1, 15, 0, 0, 0, 0, 0, 0, 0, 0],
    [2, 6, 24, 0, 0, 0, 0, 0, 0, 0],
    [0, 8, 7, 131, 0, 0, 0, 0, 0, 0],
    [0, 0, 20, 68, 314, 0, 0, 0, 0, 0],
    [0, 0, 0, 96, 189, 307, 0, 0, 0, 0],
    [0, 0, 0, 0, 393, 125, 720, 0, 0, 0],
    [0, 0, 0, 0, 0, 314, 421, 2237, 0, 0],
    [0, 0, 0, 0, 0, 0, 1228, 1196, 324, 0],
    [0, 0, 0, 0, 0, 0, 0, 2880, -155, 1]
  ] : List (List Int)).getD i.val []).getD j.val 0

def w (i : Fin 10) : Int :=
  ([45763614423720, 3050907628248, 762726907062, 29111714010, 2966798880, 3797889120, 414075411, 56826621, 252562760, 254807285248120] : List Int).getD i.val 0

def M : Int := 91527228847440

def scaledCovariance (q : Nat) : Int :=
  if q = 1 then 8 else if q = 4 ∨ q = 6 then 4 else 0

theorem positive_indices : ∀ i, 0 < indices i := by decide
theorem distinct_indices : ∀ i j, indices i = indices j → i = j := by decide
theorem symmetric : ∀ i j, E i j = E j i := by decide

/-- Literal source quotient values at every comparable pair, including diagonal. -/
theorem prescribed_entries : ∀ i j, indices i ∣ indices j →
    E i j = scaledCovariance (indices j / indices i) := by decide

theorem positive_scale : 0 < M := by decide
theorem positive_weights : ∀ i, 0 < w i := by decide
theorem lower_triangular : ∀ i j, i.val < j.val → V i j = 0 := by decide
theorem positive_diagonal : ∀ i, 0 < V i i := by decide

/-- Exact integral Gram identity, covering all 100 matrix entries. -/
theorem gram_factorization : ∀ i j,
    M * E i j = total (fun k => w k * V i k * V j k) := by decide

#print axioms positive_indices
#print axioms distinct_indices
#print axioms prescribed_entries
#print axioms positive_scale
#print axioms positive_weights
#print axioms lower_triangular
#print axioms positive_diagonal
#print axioms gram_factorization

end LadderCompletion49
