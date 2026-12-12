import Std

namespace BomanOrderMoment15

-- The q_j here absorb the (-1)^j in the distributional delta convention.
def d2 (a b c d : Rat) : Rat := a*d-b*c

def d3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def m2 (a b x : Rat) : Rat × Rat × Rat × Rat :=
  (a, a*x+b, a*x^2+2*b*x, a*x^3+3*b*x^2)

theorem hankel2 (a b x : Rat) :
    d2 a (a*x+b) (a*x+b) (a*x^2+2*b*x) = -b^2 := by
  unfold d2
  grind

theorem shiftedHankel2 (a b x : Rat) :
    d2 (a*x+b) (a*x^2+2*b*x) (a*x^2+2*b*x) (a*x^3+3*b*x^2) =
      -b^2*x^2 := by
  unfold d2
  grind

theorem traceRecover2 (a b x : Rat) :
    a*(a*x^3+3*b*x^2) - (a*x+b)*(a*x^2+2*b*x) = 2*x*(-b^2) := by
  grind

theorem hankel3 (a b c x : Rat) :
    d3 a (a*x+b) (a*x^2+2*b*x+2*c)
      (a*x+b) (a*x^2+2*b*x+2*c) (a*x^3+3*b*x^2+6*c*x)
      (a*x^2+2*b*x+2*c) (a*x^3+3*b*x^2+6*c*x)
      (a*x^4+4*b*x^3+12*c*x^2) = -8*c^3 := by
  unfold d3
  grind

theorem shiftedHankel3 (a b c x : Rat) :
    d3 (a*x+b) (a*x^2+2*b*x+2*c) (a*x^3+3*b*x^2+6*c*x)
      (a*x^2+2*b*x+2*c) (a*x^3+3*b*x^2+6*c*x) (a*x^4+4*b*x^3+12*c*x^2)
      (a*x^3+3*b*x^2+6*c*x) (a*x^4+4*b*x^3+12*c*x^2)
      (a*x^5+5*b*x^4+20*c*x^3) = -8*c^3*x^3 := by
  unfold d3
  grind

-- If a ratio has negative valuation, sufficiently many shifted determinants
-- necessarily have negative valuation.  The integer exponent is s*m.
theorem valuationNoPole (d v : Int) (m : Nat) (hm : 0 < m)
    (hd : 0 ≤ d) (hall : ∀ s : Nat, 0 ≤ d + (s : Int)*(m : Int)*v) : 0 ≤ v := by
  by_cases h : 0 ≤ v
  · exact h
  have hv : v ≤ -1 := by omega
  let s := d.toNat + 1
  have hcast : (s : Int) = d+1 := by
    dsimp [s]
    omega
  have hm' : (1 : Int) ≤ (m : Int) := by omega
  have hs : 0 ≤ (s : Int) := by omega
  have hprod : (s : Int) ≤ (s : Int)*(m : Int) := by
    have := Int.mul_nonneg hs (show 0 ≤ (m : Int)-1 by omega)
    grind
  have hneg : (s : Int)*(m : Int)*v ≤ -((s : Int)*(m : Int)) := by
    have hnon := Int.mul_nonneg hs (show 0 ≤ (m : Int) by omega)
    have := Int.mul_nonneg hnon (show 0 ≤ -1-v by omega)
    grind
  have hh := hall s
  omega

-- Exact minimum integer order from the 2(M-J)>=m lower bound.
theorem minimumOrder (M J m : Nat) :
    2*M ≥ 2*J+m ↔ M ≥ J+(m+1)/2 := by omega

theorem evenEndpoint (r J : Nat) (hr : 0 < r) :
    J+(2*r+1)/2 = J+r ∧ J+r-1-J=r-1 := by omega

theorem oddEndpoint (r J : Nat) :
    J+(2*r+1+1)/2=J+r+1 ∧ J+r+1-1-J=r := by omega

-- A bounded-profile primitive at the even endpoint has exponent zero;
-- the odd endpoint has integrable exponent -1/2.
theorem evenMeasureExponent (r : Rat) : r-r=0 ∧ r-1-r=(-1 : Rat) := by grind

theorem oddDensityExponent (r : Rat) : r-(2*r+1)/2 = (-1/2 : Rat) := by grind

theorem sobolevStrict (N J m s : Rat) (h : s > J+(m+1)/2) :
    N-s < (N-J-1-m/2)+1/2 := by grind

theorem LpThreshold (M J m invp : Rat) :
    M-1-J > m/2-invp ↔ M-J > m/2+1-invp := by grind

-- A rank-jumping convex dual that satisfies the complex inequality on a tube.
def realG (x y : Rat) := x^2*(1+y^2)
def realComplexG (x y u v : Rat) :=
  (x^2-u^2)*(1+y^2-v^2)-4*x*y*u*v

theorem complexSquare (x y u v : Rat) :
    realG x y - realComplexG x y u v =
      (x*v+2*y*u)^2 + u^2*(1-3*y^2-v^2) := by
  unfold realG realComplexG
  grind

theorem complexInequality (x y u v : Rat) (h : 0 ≤ 1-3*y^2-v^2) :
    realComplexG x y u v ≤ realG x y := by
  have sq (z : Rat) : 0 ≤ z^2 := by
    by_cases hz : 0 ≤ z
    · have hp := Rat.mul_nonneg hz hz
      grind
    · have hn : 0 ≤ -z := by grind
      have hp := Rat.mul_nonneg hn hn
      grind
  have hh := Rat.mul_nonneg (sq u) h
  have he := complexSquare x y u v
  have hp := sq (x*v+2*y*u)
  grind

theorem rankJumpDet (x y : Rat) :
    d2 (2*(1+y^2)) (4*x*y) (4*x*y) (2*x^2) = 4*x^2*(1-3*y^2) := by
  unfold d2
  grind

#print axioms hankel2
#print axioms shiftedHankel2
#print axioms traceRecover2
#print axioms hankel3
#print axioms shiftedHankel3
#print axioms valuationNoPole
#print axioms minimumOrder
#print axioms evenEndpoint
#print axioms oddEndpoint
#print axioms evenMeasureExponent
#print axioms oddDensityExponent
#print axioms sobolevStrict
#print axioms LpThreshold
#print axioms complexSquare
#print axioms complexInequality
#print axioms rankJumpDet
end BomanOrderMoment15
