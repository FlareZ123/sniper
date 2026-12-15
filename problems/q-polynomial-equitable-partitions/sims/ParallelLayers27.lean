import Std

namespace ParallelLayers27

-- The analytic proof uses real eigenvalues. This kernel check audits the
-- integer indexing and additive reflection/telescoping calculation.
theorem reflectionEndpoints (l : Nat) (a : Nat → Int) (hl : 1 ≤ l)
    (h : ∀ r, 1 ≤ r → r < l →
      a r - a (r+1) = -(a (l-r) - a (l-r+1))) : a 1 = a l := by
  have hs : ∀ r, r < l → a (r+1) - a (l-r) = a 1 - a l := by
    intro r hr
    induction r with
    | zero => simp
    | succ r ih =>
      have hp := ih (by omega)
      have ht := h (r+1) (by omega) (by omega)
      have he : l-(r+1)+1 = l-r := by omega
      rw [he] at ht
      omega
  have hf := hs (l-1) (by omega)
  have he : l-1+1=l := by omega
  have he' : l-(l-1)=1 := by omega
  rw [he,he'] at hf
  omega

-- Classification after the two-vertex-layer signed matching reduction.
theorem twoVertexLayers (m a eps : Int) (hm : 2 ≤ m)
    (ha : a=0 ∨ a=1) (he : eps=1 ∨ eps= -1)
    (h : a-1 = -a + eps*(m-1)) :
    m=2 ∧ ((a=1 ∧ eps=1) ∨ (a=0 ∧ eps= -1)) := by
  rcases ha with ha|ha <;> rcases he with he|he <;> subst a <;> subst eps <;> omega

-- Index checks for the paired-grade and middle-grade arguments.
theorem oppositeRange (l r : Nat) (hr : 1 ≤ r) (hlt : r < l) :
    1 ≤ l-r ∧ l-r < l ∧ l-(l-r)=r := by omega

theorem firstOppositeDistinct (l : Nat) (hl : 3 ≤ l) :
    1 ≠ l-1 := by omega

#print axioms reflectionEndpoints
#print axioms twoVertexLayers
#print axioms oppositeRange
#print axioms firstOppositeDistinct
end ParallelLayers27
