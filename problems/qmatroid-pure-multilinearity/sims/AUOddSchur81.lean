import Std
open Lean.Grind

namespace AUOddSchur81

-- Algebraic lower-right block of the inverse of [[A,B],[B,0]].
-- B and H are mutual inverses and A is a displacement of B.
theorem inverseParityBlock {R : Type} [Ring R]
    (D B H : R) (hBH : B*H=1) (hHB : H*B=1) :
    H*(D*B+B*D)*H=H*D+D*H := by
  calc
    H*(D*B+B*D)*H = (H*D)*(B*H)+(H*B)*(D*H) := by grind
    _ = _ := by grind

-- The block inverse cancellation in characteristic two.
theorem parityInverseCancel {R : Type} [Ring R]
    (hc : ∀ x : R, x+x=0) (A B H : R)
    (hBH : B*H=1) (hHB : H*B=1) :
    A*H+B*(H*A*H)=0 ∧ H*A+(H*A*H)*B=0 := by
  constructor
  · calc
      A*H+B*(H*A*H) = A*H+(B*H)*(A*H) := by grind
      _ = 0 := by rw [hBH]; grind
  · calc
      H*A+(H*A*H)*B = H*A+(H*A)*(H*B) := by grind
      _ = 0 := by rw [hHB]; grind

-- Schur complement cancellation after separating even/odd jet indices.
-- D and E act on the two different jet groups; R and T denote the
-- rectangular cross blocks in the application. This ring identity uses
-- only well-typed associative products, so also checks that expansion.
theorem paritySchur {S : Type} [Ring S]
    (hc : ∀ x : S, x+x=0) (D E B H R T F : S)
    (hBH : B*H=1) (hHB : H*B=1) :
    (E*F+F*E)+(T*D+E*T)*H*R+T*H*(D*R+R*E)+
      T*H*(D*B+B*D)*H*R =
      E*(F+T*H*R)+(F+T*H*R)*E := by
  calc
    _ = E*F+F*E+T*D*H*R+E*T*H*R+T*H*D*R+T*H*R*E+
          T*H*D*(B*H)*R+T*(H*B)*D*H*R := by grind
    _ = E*F+F*E+T*D*H*R+E*T*H*R+T*H*D*R+T*H*R*E+
          T*H*D*R+T*D*H*R := by rw [hBH,hHB]; grind
    _ = E*F+F*E+E*T*H*R+T*H*R*E := by
      have h1 := hc (T*D*H*R)
      have h2 := hc (T*H*D*R)
      grind
    _ = _ := by grind

-- A singular residual block of an even-order parity matrix has
-- nullity twice that of the smaller alternating matrix. Since d is
-- even, the latter nullity is even. This excludes nullity two.
theorem doubledEvenNullity (r k : Nat) (h : r=2*(2*k)) : r%4=0 := by
  omega

theorem nullityTwoImpossible (k : Nat) (h : 2=2*(2*k)) : False := by omega

-- For any three distinct elements a,b,c the reciprocal-Cauchy
-- four-point Pfaffian numerator, considered in a fourth variable, has
-- a nonzero linear coefficient. This prevents rank two on >=6 roots.
theorem reciprocalLinearCoefficient {K : Type} [CommRing K] (hc : (1:K)+1=0)
    (a b c : K) :
    (a+b+c)*(a*b+a*c+b*c)+a*b*c=(a+b)*(a+c)*(b+c) := by
  have hz : ∀ x : K, x+x=0 := by
    intro x
    have h := congrArg (fun y : K => x*y) hc
    grind
  grind

-- Exact polynomial expansion used for the fixed 3-root argument.
theorem reciprocalQuarticExpansion {K : Type} [CommRing K] (hc : (1:K)+1=0)
    (u v w x : K) :
    (v+x*u)^2+(u+x)*(w+x*v) =
      (u^2+v)*x^2+(u*v+w)*x+(v^2+u*w) := by
  have hz : ∀ y : K, y+y=0 := by
    intro y
    have h := congrArg (fun z : K => y*z) hc
    grind
  grind

#print axioms inverseParityBlock
#print axioms parityInverseCancel
#print axioms paritySchur
#print axioms doubledEvenNullity
#print axioms nullityTwoImpossible
#print axioms reciprocalLinearCoefficient
#print axioms reciprocalQuarticExpansion
end AUOddSchur81
