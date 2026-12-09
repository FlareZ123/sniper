import Std

namespace NonbasisNine31

-- beta and gamma are nonzero, because a matched accessible cross pair cannot
-- have exactly one zero affine projection and their sum is one.
theorem linearThreeC : ∀ b c : Fin 5, b+c=1 → b+c+c+c=1 → c≠0 → False := by decide
theorem linearTwoC : ∀ c : Fin 5, 1+c+c=1 → c≠0 → False := by decide
theorem linearTwoB : ∀ b : Fin 5, 1+b+b=1 → b≠0 → False := by decide
theorem quadraticSix : ∀ b c : Fin 5, b+c=1 → b≠0 → c≠0 →
    c*c+b*b+c*c+b*b+c*c+b*b=1 → False := by decide

-- Arithmetic core of the two anchor-coordinate exclusions.
theorem anchorCoordinate : ∀ a x : Fin 5, a≠0 → 1-a*x=1 → x=0 := by decide

-- If the sum of coordinates is zero, a nonzero coordinate contributes -1
-- to the truncated fourth-power evaluation. Nonzero-sum sources give 0 or 1.
theorem mixedProjection : ∀ s t : Fin 5, (s=0 ∨ s=1) → (t=0 ∨ t=1) →
    0-1=1-s → False := by decide

#print axioms linearThreeC
#print axioms linearTwoC
#print axioms linearTwoB
#print axioms quadraticSix
#print axioms anchorCoordinate
#print axioms mixedProjection
end NonbasisNine31
