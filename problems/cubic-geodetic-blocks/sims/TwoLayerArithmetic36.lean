import Std

namespace TwoLayerArithmetic36

-- Exact integer arithmetic in the spectral obstruction; no graph formalization here.
def n (r : Nat) : Nat := 33 * 2^(r-2) - 2
def t (r : Nat) : Nat := 3 * 2^(r-3)

theorem normBound : (33 : Nat)^14 < 2^71 := by decide

theorem finiteDivisibility :
    ∀ k : Fin 70, let r := k.val + 3
      (n r * t r) % (2*r+1) = 0 →
      (n r * t r) % (2*r+3) ≠ 0 := by decide

theorem finiteCandidate :
    ∀ k : Fin 70, let r := k.val + 3
      (n r * t r) % (2*r+1) = 0 ↔ r = 55 := by decide

theorem lastResidue : (n 55 * t 55) % 113 = 26 := by decide

-- Coefficient lists in ascending order, with padded addition.
def padd : List Int → List Int → List Int
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::padd as bs

def pscale (k : Int) (p : List Int) : List Int := p.map (k * ·)
def pmul : List Int → List Int → List Int
  | [], _ => []
  | a::as, b => padd (pscale a b) (0::pmul as b)

def f3 : List Int := [0,-4,0,1]
def f4 : List Int := [4,0,-6,0,1]
def f5p : List Int := [1,12,0,-8,0,1]
def Wp : List Int := [33,20,0,-10,0,1]

def dropZeros (p : List Int) : List Int := (p.reverse.dropWhile (· == 0)).reverse

theorem polynomialRatioNumerator :
    dropZeros (padd (pscale 2 (pmul f4 f4))
      (pmul (padd [1] (pscale (-2) f3)) f5p)) = Wp := by decide

-- Derivative numerator at the root, split into the coefficient of r and constant.
def fp : List Int := padd (pscale 2 (pmul f4 f4)) (pscale (-2) (pmul f3 f5p))

theorem derivativeR :
    dropZeros (pscale (-4) (padd fp f5p)) = pscale (-4) Wp := by decide

theorem derivativeConstant :
    dropZeros (padd (pscale (-10) (0::f4))
      (padd (pscale (-12) fp) (pscale 8 f5p))) =
      padd (pscale (-2) Wp) [-310] := by decide

#print axioms normBound
#print axioms finiteDivisibility
#print axioms finiteCandidate
#print axioms lastResidue
#print axioms polynomialRatioNumerator
#print axioms derivativeR
#print axioms derivativeConstant

end TwoLayerArithmetic36
