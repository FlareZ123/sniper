import Std

set_option maxHeartbeats 2000000

namespace PrimitiveExcess137

-- The exact square factor Q^2 can be cancelled inside the integers.
theorem primitiveSquare (S D J Q c r r' : Int) (hQ : Q ≠ 0)
    (h : S^2 = (D*J*Q^2)^2 - c*J*Q^2*r*r') :
    ∃ s : Int, S = Q*s ∧ s^2 = (D*J*Q)^2 - c*J*r*r' := by
  have hdiv : Q^2 ∣ S^2 := by
    refine ⟨(D*J*Q)^2-c*J*r*r', ?_⟩
    grind
  obtain ⟨s, hs⟩ := (Int.pow_dvd_pow_iff (by decide : (2 : Nat) ≠ 0)).mp hdiv
  refine ⟨s, hs, ?_⟩
  have he : Q^2 * s^2 = Q^2 * ((D*J*Q)^2-c*J*r*r') := by grind
  exact Int.eq_of_mul_eq_mul_left (Int.pow_ne_zero hQ) he

-- Two sign cases for the cancelled square.
theorem primitivePlus (s D J Q c r r' : Int)
    (h : s^2 = (D*J*Q)^2 - c*J*r*r') :
    (s-D*J*Q)*(s+D*J*Q) = -c*J*r*r' := by
  grind

theorem primitiveResultant (D e B : Int) :
    4*B^2*(D-1)*(D-2) - (e+2*B)*(e+4*B)
      = (2*D*B+e)*(2*D*B-e-6*B) := by grind

theorem primitiveResultantNegative (D e B : Int) :
    4*B^2*(D-1)*(D-2) - (e-2*B)*(e-4*B)
      = (2*D*B-e)*(2*D*B+e-6*B) := by grind

-- Exact resultant divisibility after the common Q factor has been removed.
theorem primitiveDvdPlus (D e B c J r f : Int)
    (hf : (D-1)*(D-2)=c*f)
    (he : e*(2*D*B+e)=c*J*r) :
    (2*D*B+e) ∣ J*r*(e+2*B)*(e+4*B) := by
  refine ⟨4*B^2*f*e-J*r*(2*D*B-e-6*B), ?_⟩
  grind

theorem primitiveDvdMinus (D e B c J r f : Int)
    (hf : (D-1)*(D-2)=c*f)
    (he : e*(2*D*B-e)=c*J*r) :
    (2*D*B-e) ∣ J*r*(e-2*B)*(e-4*B) := by
  refine ⟨4*B^2*f*e-J*r*(2*D*B+e-6*B), ?_⟩
  grind

-- The two positive-product zero-resultant possibilities.
theorem resonanceTwo (D Q J c r : Int)
    (hJ : J ≠ 0)
    (h : (2*J*Q)*(2*D*J*Q-2*J*Q)=c*J*r) :
    c*r=4*J*Q^2*(D-1) := by
  apply Int.eq_of_mul_eq_mul_left hJ
  grind

theorem resonanceFour (D Q J c r : Int)
    (hJ : J ≠ 0)
    (h : (4*J*Q)*(2*D*J*Q-4*J*Q)=c*J*r) :
    c*r=8*J*Q^2*(D-2) := by
  apply Int.eq_of_mul_eq_mul_left hJ
  grind

-- The numeric constant in the final cube-root estimate.
theorem finalConstant : (64 : Nat) * 8 * 324^2 < 400^3 := by decide

#print axioms primitiveSquare
#print axioms primitivePlus
#print axioms primitiveResultant
#print axioms primitiveResultantNegative
#print axioms primitiveDvdPlus
#print axioms primitiveDvdMinus
#print axioms resonanceTwo
#print axioms resonanceFour
#print axioms finalConstant

end PrimitiveExcess137
