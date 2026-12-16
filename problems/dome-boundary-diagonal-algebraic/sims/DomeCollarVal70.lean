import Lean
open Lean.Grind
namespace DomeCollarVal70
variable {F : Type} [CommRing F]
set_option maxHeartbeats 8000000

def L (y : F) : F := (y-1)*(y-9)
def J (y : F) : F := 10*y^2-54*y+36
def P (x y a b : F) : F :=
  y*(4-y)*(2*a-3)^2 +
  x*(-8*a*b*y+4*a*y*(5-y)+16*b^2+4*b*(5*y-12)+J y) +
  x^2*(-4*b^2+4*b*(3-y)-L y)
def Pdual (x y a b : F) : F :=
  y*(4-y)*a^2*(2-3*b)^2 +
  x*(-8*a*b*y+4*a^2*b*y*(5-y)+16*b^2+4*a*b^2*(5*y-12)+J y*(a*b)^2) +
  x^2*(-4*b^2+4*a*b^2*(3-y)-L y*(a*b)^2)
def E (x y : F) : F := L y*x^2-J y*x+9*y*(y-4)
def G (x y : F) : F := 4*x*y*(y-5)-12*y*(y-4)
def H (x y : F) : F := 4*(y-3)*x^2-4*(5*y-12)*x

theorem circle_identity (x y a b : F) :
  let s := 4-2*a
  let t := 4-2*b
  let k := 4-x-y
  (1-s)^2*y*k+(t-1)^2*x*k+(2-x+s-t)^2*x*y-(2-x+2*s)*x*y*k = P x y a b := by
  dsimp; unfold P L J; grind

theorem reciprocal_identity (x y a b c d : F) (hc : b*c=1) (hd : a*d=1) :
  (a*b)^2 * P x y c d = Pdual x y a b := by
  unfold P Pdual
  grind

theorem difference_identity (x y a b : F) :
  P x y a b - Pdual x y a b =
  (a*b-1)*((a*b+1)*E x y+a*G x y+b*H x y) := by
  unfold P Pdual E G H L J; grind

def Q (x y a b : F) : F :=
  a^2*(a*b+1-3*b)^2*y*(4-x-y) +
  b^2*(3*a-a*b-1)^2*x*(4-x-y) +
  (b-a)^2*(a*b-1)^2*x*y - (a*b)^2*x*y*(4-x-y)

theorem inner_identity (x y a b u v : F) (hu : b*u=4*b-2) (hv : a*v=4*a-2) :
  let s := 4-2*a
  let t := 4-2*b
  let k := 4-x-y
  (a*b)^2*((2-s-u)^2*y*k+(t+v-2)^2*x*k+(s-t-u+v)^2*x*y-4*x*y*k) = 4*Q x y a b := by
  dsimp; unfold Q; grind

def Q0 (y a b : F) : F := a^2*(a*b+1-3*b)^2*y*(4-y)
def Q1 (y a b : F) : F :=
  y*((b-a)^2*(a*b-1)^2-a^2*(a*b+1-3*b)^2) +
  b^2*(3*a-a*b-1)^2*(4-y)-(a*b)^2*y*(4-y)
def Q2 (y a b : F) : F :=
  b^2*(y*a^2-(a*b+1-3*a)^2)

theorem q_coefficients (x y a b : F) :
  Q x y a b = Q0 y a b+x*Q1 y a b+x^2*Q2 y a b := by
  unfold Q Q0 Q1 Q2; grind

theorem q2_square (y a b : F) :
  Q2 y a b = -(b^2)*((a*b+1)^2-6*a*(a*b+1)+(9-y)*a^2) := by
  unfold Q2; grind

theorem deep_factor (a b : F) :
  (b-a)^2*(a*b-1)^2-a^2*(a*b+1-3*b)^2 =
  (b*(a*b-1)-2*a*(a*b)+3*a*b)*(b*(a*b-1)+2*a-3*a*b) := by grind

theorem near_square (y B : F) :
  -(B^2)+2*B*(3-y)-L y = 4*y-(B-(3-y))^2 := by
  unfold L; grind

-- The valuation group of Qbar with normalized 2-adic place is Q.
-- Multiplying all finitely many valuations by a common denominator
-- reduces these linear comparisons to Int, with e = scaled v(2).
def Tie (x y z : Int) : Prop :=
  (x=y ∧ x≤z) ∨ (x=z ∧ x≤y) ∨ (y=z ∧ y≤x)

theorem valuation_branches (e α ν τ A B : Int)
    (he : e>0) (hα : α>e) (hn : ν≥0) (ht : τ≤e)
    (hp : Tie (ν+A) (B-α) (τ-e-α))
    (hq : Tie (ν-B) (-A-α) (τ-e-α)) :
    (A=e-τ ∧ B=τ-e) ∨ (A=τ-e-α-ν ∧ B=e-τ+α+ν) := by
  unfold Tie at hp hq
  omega

theorem nonleaders (e α ν τ A B m : Int)
    (he : e>0) (hα : α>e) (hn : ν≥0) (ht : τ≤e)
    (h1 : m≤2*e+2*ν+2*A) (h2 : m≤2*e+2*B-2*α)
    (h3 : m≤2*τ-2*α) :
    m<2*e+2*ν+A ∧ m<2*ν ∧
    m<3*e+ν+A+B-α ∧ m<2*e+ν+τ+A-α ∧
    m<4*e+2*B-α ∧ m<2*e+ν+B-α ∧
    m<e+ν+τ-α ∧ m<2*e+τ+B-2*α := by omega

theorem near_dominance (e α η : Int) (he : e>0) (hα : α>e) (hη : η≤e) :
    η-2*α < -α ∧ η-2*α < 0 := by omega

theorem deep_dominance (e α ν τ : Int) (he : e>0) (hα : α>e) (hn : ν≥0) (ht : τ≤e) :
    2*τ-ν-3*α < τ-2*α ∧ 2*τ-ν-3*α < 2*τ-2*α := by omega

#print axioms circle_identity
#print axioms reciprocal_identity
#print axioms difference_identity
#print axioms inner_identity
#print axioms q_coefficients
#print axioms q2_square
#print axioms deep_factor
#print axioms near_square
#print axioms valuation_branches
#print axioms nonleaders
#print axioms near_dominance
#print axioms deep_dominance
end DomeCollarVal70
