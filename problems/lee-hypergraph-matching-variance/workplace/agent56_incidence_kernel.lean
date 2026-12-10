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

end MatchingVariance
