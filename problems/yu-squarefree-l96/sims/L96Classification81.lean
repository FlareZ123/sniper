import Std

namespace L96Classification81
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 8192

def tri {F : Type} [CommRing F] (a b c d e f : F) : F := a*b*f + a*c*e + b*c*d

def T5 {F : Type} [CommRing F] (a0 a1 a2 a3 a4 b0 b1 b2 b3 b4 : F) : F :=
  tri a0 a1 a2 b0 b1 b2 +
  tri a0 a1 a3 b0 b1 b3 +
  tri a0 a1 a4 b0 b1 b4 +
  tri a0 a2 a3 b0 b2 b3 +
  tri a0 a2 a4 b0 b2 b4 +
  tri a0 a3 a4 b0 b3 b4 +
  tri a1 a2 a3 b1 b2 b3 +
  tri a1 a2 a4 b1 b2 b4 +
  tri a1 a3 a4 b1 b3 b4 +
  tri a2 a3 a4 b2 b3 b4

def T6 {F : Type} [CommRing F] (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : F) : F :=
  tri a0 a1 a2 b0 b1 b2 +
  tri a0 a1 a3 b0 b1 b3 +
  tri a0 a1 a4 b0 b1 b4 +
  tri a0 a1 a5 b0 b1 b5 +
  tri a0 a2 a3 b0 b2 b3 +
  tri a0 a2 a4 b0 b2 b4 +
  tri a0 a2 a5 b0 b2 b5 +
  tri a0 a3 a4 b0 b3 b4 +
  tri a0 a3 a5 b0 b3 b5 +
  tri a0 a4 a5 b0 b4 b5 +
  tri a1 a2 a3 b1 b2 b3 +
  tri a1 a2 a4 b1 b2 b4 +
  tri a1 a2 a5 b1 b2 b5 +
  tri a1 a3 a4 b1 b3 b4 +
  tri a1 a3 a5 b1 b3 b5 +
  tri a1 a4 a5 b1 b4 b5 +
  tri a2 a3 a4 b2 b3 b4 +
  tri a2 a3 a5 b2 b3 b5 +
  tri a2 a4 a5 b2 b4 b5 +
  tri a3 a4 a5 b3 b4 b5

theorem omission_sum {F : Type} [CommRing F] (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : F) :
  T5 a1 a2 a3 a4 a5 b1 b2 b3 b4 b5 +
  T5 a0 a2 a3 a4 a5 b0 b2 b3 b4 b5 +
  T5 a0 a1 a3 a4 a5 b0 b1 b3 b4 b5 +
  T5 a0 a1 a2 a4 a5 b0 b1 b2 b4 b5 +
  T5 a0 a1 a2 a3 a5 b0 b1 b2 b3 b5 +
  T5 a0 a1 a2 a3 a4 b0 b1 b2 b3 b4 =
  3 * T6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 := by
  unfold T5 T6 tri
  grind

-- A,B,C,E denote the full first and second moments of the two six-vectors.
theorem omitted_difference {F : Type} [CommRing F] (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : F)
    (A B C E : F)
    (hA : A = a0+a1+a2+a3+a4+a5) (hB : B = b0+b1+b2+b3+b4+b5)
    (hC : C = a0^2+a1^2+a2^2+a3^2+a4^2+a5^2)
    (hE : E = a0*b0+a1*b1+a2*b2+a3*b3+a4*b4+a5*b5) :
  2 * (T6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 - T5 a1 a2 a3 a4 a5 b1 b2 b3 b4 b5) =
  b0*(6*a0^2-4*A*a0+A^2-C)-2*a0*(B*a0+E-A*B) := by
  unfold T5 T6 tri
  grind

-- Eliminated ratio equation, before dividing by nonzero a,r.
theorem ratio_relation {F : Type} [Field F] [IsCharP F 0]
    (a b r A B X Y K : F) (ha : a ≠ 0) (hr : r ≠ 0) (h : b = a*r)
    (h1 : b*(6*a^2-4*A*a+X) = 2*a*(B*a+K))
    (h2 : a*(6*b^2-4*B*b+Y) = 2*b*(A*b+K)) :
    2*a*r*(B-A*r)+X*r^2-Y = 0 := by
  have ha' := Field.mul_inv_cancel ha
  grind

-- For A=B=1, substitute the ratio relation into the first moment equation.
theorem unequal_quartic {F : Type} [Field F] [IsCharP F 0]
    (a r X Y K : F) (ha : a ≠ 0) (hr : r ≠ 0)
    (h : 2*a*r*(1-r)+X*r^2-Y = 0)
    (h1 : r*(6*a^2-4*a+X)=2*(a+K)) :
    (3*X^2-2*X)*r^4+(-4*K-2*X)*r^3+(8*K-6*X*Y+4*X+4*Y)*r^2+
    (-4*K-2*Y)*r+3*Y^2-2*Y = 0 := by
  grind

theorem one_centered_quartic {F : Type} [Field F] [IsCharP F 0]
    (a r C Y K : F) (hr : r ≠ 0)
    (h : 2*a*r-C*r^2-Y=0) (h1 : r*(6*a^2-C)=2*(a+K)) :
    3*C^2*r^4+(6*C*Y-4*C)*r^2-4*K*r+3*Y^2-2*Y=0 := by
  grind

theorem equal_quadratic {F : Type} [Field F] [IsCharP F 0]
    (a r X K : F) (hr : r ≠ 0) (h : 2*a*r=X*(1+r))
    (h1 : r*(6*a^2-4*a+X)=2*(a+K)) :
    (3*X^2-2*X)*(r^2+1)+(6*X^2-6*X-4*K)*r=0 := by
  grind

-- At the exceptional moment values, the two local equations force either
-- the conic or the single exceptional diagonal pair (1,1).
theorem exceptional_pair {F : Type} [Field F] [IsCharP F 0]
    (a b : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (h1 : b*(6*a^2-12*a+6)=2*a*(3*a-3))
    (h2 : a*(6*b^2-12*b+6)=2*b*(3*b-3)) :
    a*b = a+b \/ (a=1 /\ b=1) := by
  have h3 : (a-1)*(a*b-a-b)=0 := by grind
  have h4 : (b-1)*(a*b-a-b)=0 := by grind
  by_cases h : a*b=a+b
  . exact Or.inl h
  . right
    have hinv := Field.mul_inv_cancel (a := a*b-a-b) (by grind)
    grind

-- Both omitted mixed coefficients at the triple-repeat step.
theorem triple_pairs {F : Type} [CommRing F] (x y z t : F) :
    T5 1 1 1 (x-1) (z-1) 1 1 1 (y-1) (t-1) = 3*(x*z+x*t+y*z-2) /\
    T5 1 1 1 (y-1) (t-1) 1 1 1 (x-1) (z-1) = 3*(y*t+x*t+y*z-2) := by
  unfold T5 tri
  constructor <;> grind

theorem triple_plus_impossible {F : Type} [Field F] [IsCharP F 0]
    (x : F) (h : 3*x^2=2)
    (h0 : T5 1 1 (x-1) (x-1) (x-1) 1 1 (x-1) (x-1) (x-1)=0) : False := by
  unfold T5 tri at h0
  grind

theorem triple_minus_impossible {F : Type} [Field F] [IsCharP F 0]
    (x : F) (h : x^2 = -2)
    (h0 : T5 1 1 (x-1) (x-1) (x-1) 1 1 (-x-1) (-x-1) (-x-1)=0) : False := by
  unfold T5 tri at h0
  grind

-- The matrix of the omitted singletons in the 2+2+1+1 case.
def H {F : Type} [CommRing F] (x y : F) := 2*x*y+4*x+4*y+2
def J {F : Type} [CommRing F] (x : F) := x^2+4*x+1
def N {F : Type} [CommRing F] (x y : F) := -2*x^2-4*x*y-4*x-2*y

theorem singleton_equations {F : Type} [CommRing F] (x y z t : F) :
    T5 1 1 x x z 1 1 y y t = H x y*z + J x*t - N x y /\
    T5 1 1 y y t 1 1 x x z = J y*z+H x y*t-N y x := by
  unfold T5 tri H J N
  constructor <;> grind

theorem singleton_minors {F : Type} [CommRing F] (x y : F) :
  H x y^2 - J x*J y = 3*(x^2*y^2+4*x^2*y+5*x^2+4*x*y^2+8*x*y+4*x+5*y^2+4*y+1) /\
  H x y*N y x-J y*N x y = -6*(y+1)*(x^2*y+x^2+2*x*y+y^2+y) /\
  J x*N y x-H x y*N x y = 6*(x+1)*(x^2+x*y^2+2*x*y+x+y^2) := by
  unfold H J N
  constructor
  . grind
  . constructor <;> grind

theorem minor_difference {F : Type} [CommRing F] (x y : F) :
    (x^2*y+x^2+2*x*y+y^2+y)-(x^2+x*y^2+2*x*y+x+y^2)=(x-y)*(x*y-1) := by grind

-- Exact residual equations in the two possible double-pair patterns.
theorem first_pattern {F : Type} [Field F] [IsCharP F 0] (i z w t r : F)
    (hi : i^2 = -1) (ht : t=(i-1)*z-1-i) (hr : r=(i-1)*w-1-i) :
    T5 1 (-1) (-1) z w 1 i i t r = 3*(z*w+1) /\
    T5 1 i i t r 1 (-1) (-1) z w = -6*z*w-3*i*(z+w)+3 /\
    T5 1 1 (-1) z w 1 1 i t r = 3*i*(z*w+1) /\
    T5 1 1 i t r 1 1 (-1) z w = -6*z*w-3*i*(z+w)+3 := by
  unfold T5 tri
  grind

theorem third_pattern {F : Type} [Field F] [IsCharP F 0] (i z w t r : F)
    (hi : i^2 = -1) (ht : 2*t=2*i*z+i-1) (hr : 2*r=2*i*w+i-1) :
    2*T5 1 i i z w 1 (-i) (-i) t r = -6*z*w-3*(1+i)*(z+w)-6*i /\
    2*T5 1 (-i) (-i) t r 1 i i z w = 6*z*w+3*i /\
    2*T5 1 1 i z w 1 1 (-i) t r = 6*i*z*w-3*(1-i)*(z+w)-6 /\
    2*T5 1 1 (-i) t r 1 1 i z w = 6*i*z*w-3 := by
  unfold T5 tri
  grind

theorem first_moments {F : Type} [Field F] [IsCharP F 0] (i z w t r : F)
    (hi : i^2 = -1) (ht : t=(i-1)*z-1-i) (hr : r=(i-1)*w-1-i)
    (hS : z+w = -3*i) (hP : z*w = -1) :
    (2-2+z+w)^2 = 3*(4+z^2+w^2) /\
    (2+2*i+t+r)^2 = 3*(2+2*i^2+t^2+r^2) /\
    2*(2-2+z+w)*(2+2*i+t+r) = 3*(2-2*i+z*t+w*r) := by grind

theorem third_moments {F : Type} [Field F] [IsCharP F 0] (i z w t r : F)
    (hi : i^2 = -1) (ht : 2*t=2*i*z+i-1) (hr : 2*r=2*i*w+i-1)
    (hS : 2*(z+w) = -(1+i)) (hP : 2*z*w = -i) :
    (2+2*i+z+w)^2 = 3*(2+2*i^2+z^2+w^2) /\
    (2-2*i+t+r)^2 = 3*(2+2*i^2+t^2+r^2) /\
    2*(2+2*i+z+w)*(2-2*i+t+r) = 3*(2-2*i^2+z*t+w*r) := by grind

-- Factored coefficient identity used in the sufficiency direction.
theorem conic_local {F : Type} [CommRing F] (a b : F) (h : a*b=a+b) :
  b*(6*a^2-12*a+6)-2*a*(3*a-3)=0 /\
  a*(6*b^2-12*b+6)-2*b*(3*b-3)=0 := by grind

theorem sextic_factor1 {F : Type} [CommRing F] (z : F) :
    (z+1)^3*(z^3+1)+4*z^3=(z^2+1)^2*(z^2+3*z+1) := by grind

theorem sextic_factor2 {F : Type} [CommRing F] (z : F) :
    (z+1)^3*(z^3-4)-z^3=(z^2+2*z+2)^2*(z^2-z-1) := by grind

theorem sextic_factor3 {F : Type} [CommRing F] (z : F) :
    (z+1)^3*(4*z^3-1)+z^3=(2*z^2+2*z+1)^2*(z^2+z-1) := by grind

#print axioms omission_sum
#print axioms omitted_difference
#print axioms ratio_relation
#print axioms unequal_quartic
#print axioms one_centered_quartic
#print axioms equal_quadratic
#print axioms exceptional_pair
#print axioms triple_pairs
#print axioms triple_plus_impossible
#print axioms triple_minus_impossible
#print axioms singleton_equations
#print axioms singleton_minors
#print axioms minor_difference
#print axioms first_pattern
#print axioms third_pattern
#print axioms first_moments
#print axioms third_moments
#print axioms conic_local
#print axioms sextic_factor1
#print axioms sextic_factor2
#print axioms sextic_factor3
end L96Classification81
