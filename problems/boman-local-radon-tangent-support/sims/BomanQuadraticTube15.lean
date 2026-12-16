import Std
namespace BomanQuadraticTube15

-- The quadratic image (u, u*v, u^2+v^2), slopes (a,b), c=y-a*x-b*z.
def q (u v a b : Rat) := u^2+v^2-a*u-b*u*v

theorem completeSquare (u v a b : Rat) :
    q u v a b = (v-b*u/2)^2+(1-b^2/4)*u^2-a*u := by
  unfold q
  grind

theorem centeredGap (u v a b t : Rat) (ht : (4-b^2)*t=2*a) :
    q u v a b + (1-b^2/4)*t^2 =
      (v-b*u/2)^2 + (1-b^2/4)*(u-t)^2 := by
  unfold q
  grind

theorem contactValue (a b t : Rat) (ht : (4-b^2)*t=2*a) :
    q t (b*t/2) a b = -(1-b^2/4)*t^2 := by
  unfold q
  grind

theorem positiveQ (b : Rat) (h1 : -2<b) (h2 : b<2) : 0<1-b^2/4 := by
  have h := Rat.mul_pos (show 0<2-b by grind) (show 0<2+b by grind)
  grind

theorem rankJump (u v : Rat) : (1:Rat)*u-0*v = u := by grind

theorem minimizerZero (a b u : Rat) (hb : 0<4-b^2)
    (hu : (4-b^2)*u=2*a) : u=0 ↔ a=0 := by
  constructor
  · intro h
    grind
  · intro h
    have hh : (4-b^2)*u=0 := by grind
    have hne : 4-b^2≠0 := by grind
    have hz := Rat.mul_eq_zero.mp hh
    exact hz.resolve_left hne

-- Scalar complex quadratic-pencil identity, Q=A+iB, l=Q(p+iq).
theorem pencilIdentity (A B p q u v c : Rat)
    (hu : u=A*p-B*q) (hv : v=A*q+B*p) (hc : A*c=B*q) :
    u*p-v*q + A*q^2 + A*c^2 = A*(p-c)^2 := by
  grind

theorem pencilDifferenceNonneg (A B p q u v c : Rat)
    (hA : 0<A) (hu : u=A*p-B*q) (hv : v=A*q+B*p) (hc : A*c=B*q) :
    u*p-v*q ≤ A*(p-c)^2 := by
  have sq (x : Rat) : 0 ≤ x^2 := by
    by_cases h : 0 ≤ x
    · have hp := Rat.mul_nonneg h h
      grind
    · have hn : 0 ≤ -x := by grind
      have hp := Rat.mul_nonneg hn hn
      grind
  have hq := Rat.mul_nonneg (show 0≤A by grind) (sq q)
  have hcc := Rat.mul_nonneg (show 0≤A by grind) (sq c)
  have h := pencilIdentity A B p q u v c hu hv hc
  grind

theorem evenDerivative (r J : Nat) (hr : 0<r) :
    r+J-(r-1+1)=J := by omega

theorem oddDerivative (r J : Nat) :
    r+1+J-(r+1)=J := by omega

theorem universalSobolev (s J m : Rat) :
    2*J+m-2*s < -1 ↔ s>J+(m+1)/2 := by grind

#print axioms completeSquare
#print axioms centeredGap
#print axioms contactValue
#print axioms positiveQ
#print axioms rankJump
#print axioms minimizerZero
#print axioms pencilIdentity
#print axioms pencilDifferenceNonneg
#print axioms evenDerivative
#print axioms oddDerivative
#print axioms universalSobolev
end BomanQuadraticTube15
