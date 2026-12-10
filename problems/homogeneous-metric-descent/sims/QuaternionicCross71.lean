import Std

namespace QuaternionicCross71

-- The only possible off-diagonal block in a map commuting with all four
-- quaternionic cross forms anticommutes with I,J,K. That block vanishes.
-- This is the abstract algebraic step; the differential geometry is analytic.
theorem antiThree_zero {V : Type} [Neg V] [Zero V]
    (I J K Q : V → V)
    (Iodd : ∀ x, I (-x) = -(I x))
    (negInvol : ∀ x : V, -(-x) = x)
    (negFixedZero : ∀ x : V, x = -x → x = 0)
    (mulIJ : ∀ x, I (J x) = K x)
    (antiI : ∀ x, Q (I x) = -(I (Q x)))
    (antiJ : ∀ x, Q (J x) = -(J (Q x)))
    (antiK : ∀ x, Q (K x) = -(K (Q x)))
    (Ksurj : ∀ x, ∃ y, K y = x) : ∀ x, Q x = 0 := by
  intro x
  obtain ⟨y, rfl⟩ := Ksurj x
  have comm : Q (K y) = K (Q y) := calc
    Q (K y) = Q (I (J y)) := by rw [mulIJ]
    _ = -(I (Q (J y))) := antiI _
    _ = -(I (-(J (Q y)))) := by rw [antiJ]
    _ = -(-(I (J (Q y)))) := by rw [Iodd]
    _ = I (J (Q y)) := negInvol _
    _ = K (Q y) := mulIJ _
  apply negFixedZero
  calc
    Q (K y) = -(K (Q y)) := antiK y
    _ = -(Q (K y)) := by rw [comm]

-- If the right-multiplication convention gives IJ=-K, replace K by -K;
-- its anti-commutation follows from oddness of the off-diagonal map.
theorem anti_neg {V : Type} [Neg V]
    (K Q : V → V) (Qodd : ∀ x, Q (-x) = -(Q x))
    (antiK : ∀ x, Q (K x) = -(K (Q x))) :
    ∀ x, Q (-(K x)) = -(-(K (Q x))) := by
  intro x
  rw [Qodd, antiK]

#print axioms antiThree_zero
#print axioms anti_neg
end QuaternionicCross71
