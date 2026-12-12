import Std
set_option linter.unusedVariables false

namespace OsayeScalar96

-- All application parameters x=a/b and h=1/(delta+1) are rational.
def B (x h : Rat) : Rat := min 1 (1-h+2*h*x)
def D (x h y : Rat) : Rat := (1-h)*y+h*max 0 (y-1+x)
def F (x h y : Rat) : Rat := max (B x h) (x+D x h y)
def endpointArea (x : Rat) : Rat :=
  if x <= 1/2 then 3/4+x/2+9*x^2/32 else 1+(5*x-1)^2/32

theorem endpointSmall (x : Rat) (hx : 0<=x) (hx' : x<=1/2) :
  3/4*x+(3/4)*x^2+(3/4+x/2+9*x^2/32) <= 3/4*(1+x)^2 := by
  have h : 0<=8-9*x := by grind
  have hprod := Rat.mul_nonneg hx h
  grind

theorem endpointLarge (x : Rat) (hx : 1/2<=x) (hx' : x<=1) :
  3/4*x+(3/4)*x^2+(1+(5*x-1)^2/32) <= 3/4*(1+x)^2 := by
  have h1 : 0<=1-x := by grind
  have h2 : 0<=25*x-9 := by grind
  have hp := Rat.mul_nonneg h1 h2
  grind

theorem endpointBound (x : Rat) (hx : 0<=x) (hx' : x<=1) :
  3/4*x+(3/4)*x^2+endpointArea x <= 3/4*(1+x)^2 := by
  unfold endpointArea
  split
  next h => exact endpointSmall x hx h
  next h => exact endpointLarge x (by grind) hx'

-- Exact hinge representations of the endpoint max, identifying the
-- crossing in the final segment. Integration is handled by the written proof.
theorem hingeSmall (x y : Rat) (hx : 0<=x) (hx' : x<=1/2)
    (hy : 0<=y) (hy' : y<=1) :
  F x (1/4) y = 3/4+x/2+max 0 (y-(1-3*x/4)) := by
  unfold F B D
  simp only [Rat.min_def, Rat.max_def]
  split <;> split <;> split <;> split <;> grind

theorem hingeLarge (x y : Rat) (hx : 1/2<=x) (hx' : x<=1)
    (hy : 0<=y) (hy' : y<=1) :
  F x (1/4) y = 1+max 0 (y-5*(1-x)/4) := by
  unfold F B D
  simp only [Rat.min_def, Rat.max_def]
  split <;> split <;> split <;> split <;> grind

-- Pointwise Lipschitz comparison in h, using the alternative expression
-- D=y-h*min(y,1-x).
theorem dAlt (x h y : Rat) : D x h y = y-h*min y (1-x) := by
  unfold D
  simp only [Rat.max_def,Rat.min_def]
  split <;> split <;> grind

theorem dCompare (x h y : Rat) (hx : 0<=x) (hx' : x<=1)
    (hh : 0<=h) (hh' : h<=1/4) (hy : 0<=y) (hy' : y<=1) :
  D x h y <= D x (1/4) y+(1/4-h) := by
  rw [dAlt,dAlt]
  have hd : 0<=1/4-h := by grind
  have hm : min y (1-x)<=1 := by
    rw [Rat.min_def]
    split <;> grind
  have ht := Rat.mul_le_mul_of_nonneg_right hm hd
  grind

theorem bCompare (x h : Rat) (hx : 0<=x) (hx' : x<=1)
    (hh : 0<=h) (hh' : h<=1/4) :
  B x h <= B x (1/4)+(1/4-h) := by
  unfold B
  have hd : 0<=1/4-h := by grind
  by_cases hs : x<=1/2
  · have hp : 0<=1-2*x := by grind
    have hp' : 1-2*x<=1 := by grind
    have h1 := Rat.mul_nonneg hh hp
    have h2 := Rat.mul_le_mul_of_nonneg_right hp' hd
    simp only [Rat.min_def]
    split <;> split <;> grind
  · have hp : 0<=2*x-1 := by grind
    have h1 := Rat.mul_nonneg hh hp
    simp only [Rat.min_def]
    split <;> split <;> grind

theorem fCompare (x h y : Rat) (hx : 0<=x) (hx' : x<=1)
    (hh : 0<=h) (hh' : h<=1/4) (hy : 0<=y) (hy' : y<=1) :
  F x h y <= F x (1/4) y+(1/4-h) := by
  have hb := bCompare x h hx hx' hh hh'
  have hd := dCompare x h y hx hx' hh hh' hy hy'
  unfold F
  simp only [Rat.max_def]
  split <;> split <;> grind

-- If the integral (or an average apart from the finite-sum error) obeys
-- the pointwise-derived bound, this is precisely the scalar averaging claim.
theorem reduceEndpoint (x h I : Rat) (hx : 0<=x) (hx' : x<=1)
    (hh : 0<=h) (hh' : h<=1/4)
    (hI : I<=endpointArea x+(1/4-h)) :
  (1-h)*x+(h+1/2)*x^2+I <= (1-h)*(1+x)^2 := by
  have he := endpointBound x hx hx'
  have hdelta : 0<=1/4-h := by grind
  have hx2 := Rat.mul_nonneg hx hx
  have ht : 0<=x+2*x^2 := by grind
  have hp := Rat.mul_nonneg hdelta ht
  grind

-- Discrete version of the triangular hinge area bound, after multiplying
-- the sum over its final m positive terms by 2b. No limiting approximation.
theorem discreteHingeBound (b m u : Rat) (hb : 0<b) (hm : 0<=m) (hm' : m<=b)
    (hu : 0<=u) (hu' : u<=1) :
  2*b*m*u-m*(m-1) <= b^2*u^2+b := by
  have hs : 0<=(m-b*u)^2 := by
    by_cases h : 0<=m-b*u
    · exact Rat.pow_nonneg (n:=2) h
    · have hneg : 0<=-(m-b*u) := by grind
      have hp := Rat.mul_nonneg hneg hneg
      grind
  grind

#print axioms endpointSmall
#print axioms endpointLarge
#print axioms endpointBound
#print axioms hingeSmall
#print axioms hingeLarge
#print axioms dAlt
#print axioms dCompare
#print axioms bCompare
#print axioms fCompare
#print axioms reduceEndpoint
#print axioms discreteHingeBound
end OsayeScalar96
