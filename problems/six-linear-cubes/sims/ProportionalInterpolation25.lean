import Std
open Lean.Grind Std
namespace ProportionalInterpolation25
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
section Field
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Determinant of a binary quadratic pencil, including the mixed term.
theorem binaryPencil (a c d e f g s t : R) :
    (a*s+d*t)*(c*s+g*t)-(e*t+f*s)^2 =
      (a*c-f^2)*s^2+(a*g+c*d-2*e*f)*s*t+(d*g-e^2)*t^2 := by grind

-- In the nonisotropic interpolation case A=diag(alpha,n). The zero
-- mixed branch coefficient implies B_00=-alpha*b, and its determinant
-- ratio is the asserted scalar identity.
theorem diagonalBranch (alpha n b B00 E mu : R)
    (ha : alpha ≠ 0) (hn : n ≠ 0)
    (hm : alpha*n*b+n*B00=0)
    (hd : B00*n*b-E^2=mu*alpha*n) :
    B00 = -alpha*b ∧ (-b^2)*alpha*n-E^2=mu*alpha*n := by
  have hh : n*(alpha*b+B00)=0 := by grind
  have hz : alpha*b+B00=0 := by grind
  grind

-- Characteristic polynomial of multiplication by rho in the basis
-- (1,rho,P,beta0). c=C/A, h=N/A, f=phi,
-- k=g/N, j=g/n. This is expansion in the first two rows.
theorem characteristicExpansion (X c h f k j b : R) :
    X*(X*((X-f)*(X-b)-k*j))-
      c*((X-f)*(X-b)-k*j)-h*(X-b) =
    X^4-(f+b)*X^3+(f*b-k*j-c)*X^2+
      (c*(f+b)-h)*X-c*(f*b-k*j)+h*b := by grind

-- Use the determinant ratio to eliminate the off-diagonal entries
-- from the second elementary symmetric coefficient.
theorem symmetricCoefficient (phi b k j c mu sigma1 sigma2 : R)
    (hs : sigma1=phi+b) (ht : sigma2=phi*b-k*j-c)
    (hd : -b^2-k*j=mu) : sigma2=sigma1*b+mu-c := by grind

-- First and second weighted even moments force pair sums zero when
-- an even quartic has distinct squared roots.
theorem evenWeightPairs (d1 d2 d3 d4 a b : R)
    (h1 : d1+d2+d3+d4=0)
    (h2 : a*(d1+d2)+b*(d3+d4)=0) (hab : a ≠ b) :
    d1+d2=0 ∧ d3+d4=0 := by
  have hz : (a-b)*(d1+d2)=0 := by grind
  have hn : a-b ≠ 0 := by grind
  have he : d1+d2=0 := by grind
  grind

-- If the weights force the original first pair to be opposite,
-- the two uncentered interpolation ratios have sum 2/(l*Z1).
theorem oppositeRatioSum (p Z1 Z2 : R) (h : Z1+Z2=0) :
    (p+1)*Z2+(p-1)*Z1= -2*Z1 := by grind
end Field

-- Anisotropy of the residue norm used after scaling by the smallest
-- valuation of y and the negative-valuation interpolation parameter.
theorem residueAnisotropy (a b : Int) (h : (a^2+b^2)%3=0) :
    a%3=0 ∧ b%3=0 := by
  have ha : a%3=0 \/ a%3=1 \/ a%3=2 := by omega
  have hb : b%3=0 \/ b%3=1 \/ b%3=2 := by omega
  simp only [Int.add_emod,Int.pow_succ,Int.pow_zero,Int.one_mul,Int.mul_emod,Int.emod_emod] at h
  rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;> simp [ha,hb] at h ⊢

#print axioms binaryPencil
#print axioms diagonalBranch
#print axioms characteristicExpansion
#print axioms symmetricCoefficient
#print axioms evenWeightPairs
#print axioms oppositeRatioSum
#print axioms residueAnisotropy
end ProportionalInterpolation25
