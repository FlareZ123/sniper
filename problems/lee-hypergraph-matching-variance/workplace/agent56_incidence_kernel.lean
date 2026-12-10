import Lean
open scoped BigOperators

namespace MatchingVariance

variable {V E : Type} [Fintype V] [Fintype E]

/-- Covered weight induced by an edge-weight vector through an incidence matrix. -/
def coveredWeight (b : E → V → Rat) (y : E → Rat) (v : V) : Rat :=
  ∑ e : E, b e v * y e

/--
A vector in the left kernel of the incidence matrix is orthogonal to every
covered vector in the image of the transpose incidence matrix.
-/
theorem incidence_kernel_orthogonal
    (b : E → V → Rat) (y : E → Rat) (z : V → Rat)
    (hker : ∀ e, (∑ v : V, z v * b e v) = 0) :
    ∑ v : V, z v * coveredWeight b y v = 0 := by
  unfold coveredWeight
  calc
    (∑ v : V, z v * ∑ e : E, b e v * y e) =
        ∑ v : V, ∑ e : E, (z v * b e v) * y e := by
          apply Finset.sum_congr rfl
          intro v hv
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro e he
          simp [mul_assoc]
    _ = ∑ e : E, ∑ v : V, (z v * b e v) * y e := Finset.sum_comm
    _ = ∑ e : E, (∑ v : V, z v * b e v) * y e := by
          apply Finset.sum_congr rfl
          intro e he
          rw [Finset.sum_mul]
    _ = 0 := by simp [hker]

/--
If every vertex has the same weighted incidence degree d != 0, every
incidence-kernel vector has coordinate sum zero.
-/
theorem regular_incidence_kernel_sum_zero
    (b : E → V → Rat) (z : V → Rat) (d : Rat)
    (hd : d ≠ 0)
    (hdegree : ∀ v, (∑ e : E, b e v) = d)
    (hker : ∀ e, (∑ v : V, z v * b e v) = 0) :
    ∑ v : V, z v = 0 := by
  have htotal : d * (∑ v : V, z v) = 0 := by
    calc
      d * (∑ v : V, z v) = ∑ v : V, z v * d := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro v hv
        simp [mul_comm]
      _ = ∑ v : V, z v * (∑ e : E, b e v) := by
        apply Finset.sum_congr rfl
        intro v hv
        rw [hdegree v]
      _ = ∑ v : V, ∑ e : E, (z v * b e v) := by
        apply Finset.sum_congr rfl
        intro v hv
        rw [Finset.mul_sum]
      _ = ∑ e : E, ∑ v : V, z v * b e v := Finset.sum_comm
      _ = 0 := by simp [hker]
  exact (mul_eq_zero.mp htotal).resolve_left hd


def incidenceLinear (b : E → V → Rat) (z : V → Rat) (e : E) : Rat :=
  ∑ v : V, b e v * z v

def weightedGramApply (b : E → V → Rat) (w : E → Rat)
    (z : V → Rat) (v : V) : Rat :=
  ∑ e : E, (b e v * w e) * incidenceLinear b z e

def weightedGramQuadratic (b : E → V → Rat) (w : E → Rat)
    (z : V → Rat) : Rat :=
  ∑ v : V, z v * weightedGramApply b w z v

/-- The quadratic form of B^T diag(w) B is a sum of weighted squares. -/
theorem weighted_gram_quadratic_eq_sum_squares
    (b : E → V → Rat) (w : E → Rat) (z : V → Rat) :
    weightedGramQuadratic b w z =
      ∑ e : E, w e * (incidenceLinear b z e) ^ 2 := by
  unfold weightedGramQuadratic weightedGramApply incidenceLinear
  calc
    (∑ v : V, z v * ∑ e : E,
        (b e v * w e) * (∑ u : V, b e u * z u)) =
      ∑ v : V, ∑ e : E,
        (b e v * z v) * w e * (∑ u : V, b e u * z u) := by
          apply Finset.sum_congr rfl
          intro v hv
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro e he
          ring
    _ = ∑ e : E, ∑ v : V,
        (b e v * z v) * w e * (∑ u : V, b e u * z u) := Finset.sum_comm
    _ = ∑ e : E, w e * (∑ v : V, b e v * z v) *
        (∑ u : V, b e u * z u) := by
          apply Finset.sum_congr rfl
          intro e he
          rw [Finset.sum_mul, Finset.mul_sum]
          congr 1
          simp [mul_assoc, mul_comm, mul_left_comm]
    _ = ∑ e : E, w e * (∑ v : V, b e v * z v) ^ 2 := by
          apply Finset.sum_congr rfl
          intro e he
          ring

theorem weighted_gram_quadratic_nonneg
    (b : E → V → Rat) (w : E → Rat) (z : V → Rat)
    (hw : ∀ e, 0 ≤ w e) :
    0 ≤ weightedGramQuadratic b w z := by
  rw [weighted_gram_quadratic_eq_sum_squares]
  apply Finset.sum_nonneg
  intro e he
  exact mul_nonneg (hw e) (sq_nonneg _)

end MatchingVariance


/-- The all-ones vector is an eigenvector of the incidence Gram matrix,
    with eigenvalue k*d in a k-uniform d-regular incidence structure. -/
def gramApply (b : E → V → Rat) (x : V → Rat) (v : V) : Rat :=
  ∑ e : E, b e v * (∑ w : V, b e w * x w)

theorem incidence_gram_ones_eigenvector
    (b : E → V → Rat) (k d : Rat)
    (hedge : ∀ e, (∑ w : V, b e w) = k)
    (hdegree : ∀ v, (∑ e : E, b e v) = d) :
    ∀ v, gramApply b (fun _ => 1) v = k * d := by
  intro v
  unfold gramApply
  calc
    (∑ e : E, b e v * (∑ w : V, b e w * (1 : Rat))) =
        ∑ e : E, b e v * k := by
          apply Finset.sum_congr rfl
          intro e he
          simp [hedge e]
    _ = (∑ e : E, b e v) * k := by rw [Finset.sum_mul]
    _ = d * k := by rw [hdegree v]
    _ = k * d := by exact mul_comm d k


/-- The complementary covered vector is orthogonal to every incidence-kernel
    vector in a regular incidence structure. For a matching edge-indicator y,
    this is the uncovered-vertex indicator vector. -/
theorem incidence_kernel_uncovered_orthogonal
    (b : E → V → Rat) (y : E → Rat) (z : V → Rat) (d : Rat)
    (hd : d ≠ 0)
    (hdegree : ∀ v, (∑ e : E, b e v) = d)
    (hker : ∀ e, (∑ v : V, z v * b e v) = 0) :
    ∑ v : V, z v * (1 - coveredWeight b y v) = 0 := by
  have hzsum := regular_incidence_kernel_sum_zero b z d hd hdegree hker
  have hcovered := incidence_kernel_orthogonal b y z hker
  calc
    (∑ v : V, z v * (1 - coveredWeight b y v)) =
        ∑ v : V, (z v - z v * coveredWeight b y v) := by
          apply Finset.sum_congr rfl
          intro v hv
          simp [mul_sub]
    _ = (∑ v : V, z v) -
        (∑ v : V, z v * coveredWeight b y v) := Finset.sum_sub_distrib
    _ = 0 := by rw [hzsum, hcovered]; simp
