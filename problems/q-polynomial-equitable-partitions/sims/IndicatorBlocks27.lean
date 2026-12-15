import Std

namespace IndicatorBlocks27

-- Consecutive locally supported grades with the same positive variance
-- would force the outer eigenvalues equal. Integer audit of cancellation.
theorem repeatedVariance (x y z eta : Int) (hp : 0 < eta)
    (h1 : x*y = -eta) (h2 : y*z = -eta) : x=z := by
  have hy : y ≠ 0 := by
    intro h
    subst y
    simp at h1
    omega
  apply Int.eq_of_mul_eq_mul_left hy
  calc
    y*x = x*y := Int.mul_comm _ _
    _ = -eta := h1
    _ = y*z := h2.symm

-- The exact size-two gate after the local quadratic moment identity.
theorem pairEndpoint (a k theta : Int) (ha : a=0 ∨ a=1) (_hk : 0 < k)
    (h : (a-1+a)*(theta+a)= -(k-a)) :
    (a=0 ∧ theta=k) ∨ (a=1 ∧ theta= -k) := by
  rcases ha with h0|h1
  · subst a
    left
    constructor <;> omega
  · subst a
    right
    constructor <;> omega

-- Trace equation for a three-clique spread of an SRG; m is block count,
-- t is the multiplicity of the negative eigenvalue.
theorem tripleMultiplicity (m t : Nat) (_hm : 2 ≤ m)
    (h : (m+3)*t=8*m) : t<8 ∧ (m+3)*(8-t)=24 := by
  have ht : t<8 := by
    by_cases hn : t < 8
    · exact hn
    · have hl : 8 ≤ t := by omega
      have hle : (m+3)*8 ≤ (m+3)*t := Nat.mul_le_mul_left _ hl
      omega
  constructor
  · exact ht
  · rw [Nat.mul_sub, h]
    omega

-- The candidate m=21 (negative multiplicity 7) violates the absolute
-- quadratic-polynomial bound for a two-distance set.
theorem tripleAbsoluteBound : ¬ (3*21*2 ≤ 7*(7+3)) := by decide

#print axioms repeatedVariance
#print axioms pairEndpoint
#print axioms tripleMultiplicity
#print axioms tripleAbsoluteBound
end IndicatorBlocks27
