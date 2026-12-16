import Std

/-! Finite scalar core of the majority singleton affine theorem.
    The Fourier identity and truncated-ring vanishing are mathematical inputs. -/
namespace MajorityAffine77
abbrev F := Fin 5

-- The coefficient of the self cube in the singleton Fourier class is -2/8,
-- while the triple coefficient is 6/8. With triple socle value 3, the
-- scalar multiplying the socle cubic is 2. Thus singleton RHS is 1.
theorem fourier_normalization :
    (6 : F)*3*3*3*2*3=2 ∧
    (1-3 : F)*3*3*3=1 ∧ (2 : F)*1=2 := by decide

-- Subtract 1/2 times the signed homogeneous singleton relation from the
-- mixed-compression inhomogeneous singleton relation.
theorem transport (p d b c : F) :
    p+3*d+b=1 → d+c=0 → p+(b-3*c)=1 := by
  revert p d b c
  decide

-- For a line with vanishing cubic, the affine functional is 1 on every
-- label and therefore two proportional nonzero labels must coincide.
theorem line_rigidity (k a : F) : a=1 → k*a=1 → k=1 := by
  revert k a
  decide

-- On a plane with two basis labels having value 1, every further label
-- must be on the affine line with coefficient sum 1.
theorem affine_plane (r s a b : F) :
    a=1 → b=1 → r*a+s*b=1 → s=1-r := by
  revert r s a b
  decide

-- General collinear unequal labels require a nonzero cube (opposites are
-- impossible even without the multiplicity threshold).
theorem collinear_cube (k p b : F) :
    k ≠ 0 → k ≠ 1 → p+b=1 → k*k*k*p+k*b=1 → p ≠ 0 := by
  revert k p b
  decide
theorem opposite_impossible (p b : F) :
    p+b=1 → (4: F)^3*p+4*b≠1 := by
  revert p b
  decide

#print axioms fourier_normalization
#print axioms transport
#print axioms line_rigidity
#print axioms affine_plane
#print axioms collinear_cube
#print axioms opposite_impossible
end MajorityAffine77
