import Lean
open Lean.Grind

/-! Exact algebraic identities for the rank-eight branch-lifting argument.
Local factoriality, component specialization, finite-field descent and the
point estimate are analytic steps in the manuscript, not Lean assumptions
purporting to prove the whole theorem. -/
namespace ClubQuadraticBranches2
variable {F : Type} [Field F]

-- Coordinates (a,b,l) and (a',b',l') in the two split H-blocks.
-- In the rank-one restriction case, the radical is a/a', the nonradical
-- variables are b/b', and l,l' are the adjoint-defect hyperplanes.
def rankOneQ (a b l a' b' l' c c' d e e' f : F) : F :=
  c*a*l' + c'*l*a' + d*b*b' + e*b*l' + e'*l*b' + f*l*l'

theorem rankOneQOnFirst (a b a' b' l' c c' d e e' f : F) :
  rankOneQ a b 0 a' b' l' c c' d e e' f = (c*a+e*b)*l'+d*b*b' := by
  simp [rankOneQ]; grind only

theorem rankOneQOnSecond (a b l a' b' c c' d e e' f : F) :
  rankOneQ a b l a' b' 0 c c' d e e' f = (c'*a'+e'*b')*l+d*b*b' := by
  simp [rankOneQ]; grind only

theorem radicalCoefficient (c a e : F) (hc : c≠0) (ha : a≠0) :
    c*a+e*0≠0 := by grind

-- On the first smooth special-fiber branch, the other defining
-- equation is exactly a unit times the product of two independent
-- linear coordinates, not merely a leading-term approximation.
theorem rankOneBranchProduct (a b a' b' l' c c' d e e' f : F)
    (hden : c*a+e*b≠0)
    (h : rankOneQ a b 0 a' b' l' c c' d e e' f=0) :
    l' = -(d*b*b')/(c*a+e*b) := by
  rw [rankOneQOnFirst] at h
  grind

theorem rankOneBranchZeros (a b a' b' l' c c' d e e' f : F)
    (hden : c*a+e*b≠0) (hd : d≠0)
    (h : rankOneQ a b 0 a' b' l' c c' d e e' f=0) :
    l'=0 ↔ b=0 ∨ b'=0 := by
  have hh := rankOneBranchProduct a b a' b' l' c c' d e e' f hden h
  grind

-- Rank-one trace defect: adding a multiple of l*l' to Q does not
-- alter either of its restrictions to the two special-fiber branches.
theorem extraDefectFirst (q k l l' : F) (hl : l=0) : q+k*l*l'=q := by
  grind only

theorem extraDefectSecond (q k l l' : F) (hl : l'=0) : q+k*l*l'=q := by
  grind only

-- Affine unscaled chart: x=uX, z=u^2 Z.  These identities verify the
-- literal substitution, so off u=0 the scaled chart is the product of
-- the original chart with the nonzero u-coordinate.
theorem unscaledHeadIdentity (x z alpha delta fx ax fz : F) :
  x*(alpha+(alpha*fx+delta*ax+fz))-(alpha*x+z)*(1+fx) =
  delta*x*ax+x*fz-z*fx-z := by grind only

theorem scaledUnscaledIdentity (u X Z delta aX fX fZ : F) :
  delta*(u*X)*(u*aX)+(u*X)*(u^2*fZ)-(u^2*Z)*(u*fX)-u^2*Z =
  u^2*(delta*X*aX+u*(X*fZ-Z*fX)-Z) := by grind only

theorem scaledUnscaledIff (u X Z delta aX fX fZ : F) (hu : u≠0) :
  delta*(u*X)*(u*aX)+(u*X)*(u^2*fZ)-(u^2*Z)*(u*fX)-u^2*Z=0 ↔
  delta*X*aX+u*(X*fZ-Z*fX)-Z=0 := by
  rw [scaledUnscaledIdentity]
  grind

-- Degree budget from two distinct conjugate components at each stage.
-- A pair of equal degrees has sum <=64; the next pair has sum <=d^2.
-- Their final intersection therefore has degree <=512^2=2^18.
theorem rankEightDegreeBound (d e : Nat) (hd : d+d≤64)
    (he : e+e≤d*d) : e*e≤2^18 := by
  have hd' : d≤32 := by omega
  have hd2 : d*d≤32*32 := Nat.mul_le_mul hd' hd'
  have he' : e≤512 := by omega
  have he2 : e*e≤512*512 := Nat.mul_le_mul he' he'
  omega

theorem rankEightPointConstants :
    (2^18 : Nat)^2 * 32 = 2^41 ∧
    5 * 2^78 * 16 = 5 * 2^82 ∧
    2 * 7 * (2^18 : Nat)^2 < 2^82 ∧
    2 * 7 * (2^18 : Nat) < 2^82 := by decide

#print axioms rankOneQOnFirst
#print axioms rankOneQOnSecond
#print axioms radicalCoefficient
#print axioms rankOneBranchProduct
#print axioms rankOneBranchZeros
#print axioms extraDefectFirst
#print axioms extraDefectSecond
#print axioms unscaledHeadIdentity
#print axioms scaledUnscaledIdentity
#print axioms scaledUnscaledIff
#print axioms rankEightDegreeBound
#print axioms rankEightPointConstants
end ClubQuadraticBranches2
