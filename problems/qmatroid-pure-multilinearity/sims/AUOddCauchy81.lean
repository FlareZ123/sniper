import Std
open Lean.Grind

namespace AUOddCauchy81

-- Algebraic displacement of an inverse, in an arbitrary associative ring.
-- This is applied to D^ell, not to an arbitrary ordinary power of ad_D.
theorem inverseDisplacement {R : Type} [Ring R]
    (D C H : R) (hCH : C*H=1) (hHC : H*C=1) :
    H*(D*C+C*D)*H = H*D + D*H := by
  calc
    H*(D*C+C*D)*H = (H*D)*(C*H)+(H*C)*(D*H) := by grind
    _ = H*D+D*H := by grind

-- In characteristic two, the square of the displacement is displacement
-- by the square of D. Repeated application gives the 2-power identity.
theorem squareDisplacement {R : Type} [Ring R]
    (hc : ∀ x : R, x+x=0) (D X : R) :
    D*(D*X+X*D)+(D*X+X*D)*D = (D*D)*X+X*(D*D) := by
  calc
    _ = (D*D)*X + ((D*X*D+D*X*D)+X*(D*D)) := by grind
    _ = _ := by rw [hc (D*X*D)]; grind

-- Two bases of a binary plane give the same nonzero alternating tensor
-- exactly when their coefficient determinant is one. Exhaust all choices
-- without treating the coefficients as arbitrary extension-field scalars.
theorem binaryBasisSix (a b c d : Bool)
    (h : xor (a && d) (b && c) = true) :
    (a=true ∧ b=false ∧ c=false ∧ d=true) ∨
    (a=true ∧ b=false ∧ c=true ∧ d=true) ∨
    (a=false ∧ b=true ∧ c=true ∧ d=false) ∨
    (a=false ∧ b=true ∧ c=true ∧ d=true) ∨
    (a=true ∧ b=true ∧ c=true ∧ d=false) ∨
    (a=true ∧ b=true ∧ c=false ∧ d=true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

-- The degree-four reciprocal Cauchy Pfaffian numerator. This is a
-- polynomial identity, so it remains valid at every splitting-field tuple.
theorem quarticPfaffianNumerator {K : Type} [CommRing K]
    (hc : (1:K)+1=0) (a b c d : K) :
    (a+c)*(a+d)*(b+c)*(b+d) +
    (a+b)*(a+d)*(b+c)*(c+d) +
    (a+b)*(a+c)*(b+d)*(c+d) =
    (a*b+a*c+a*d+b*c+b*d+c*d)^2 +
    (a+b+c+d)*(a*b*c+a*b*d+a*c*d+b*c*d) := by
  have hz : ∀ x : K, x+x=0 := by
    intro x
    have h := congrArg (fun y : K => x*y) hc
    grind
  grind

-- Exact GF(16) arithmetic: modulus X^4+X+1. The kernel test includes
-- every degree-four element of this field, not just a single head root.
abbrev F16 := BitVec 4

def mulStep (x : F16) : F16 :=
  (x <<< 1) ^^^ (if x.getLsbD 3 then 3 else 0)

def mul (x y : F16) : F16 :=
  (if y.getLsbD 0 then x else 0) ^^^
  (if y.getLsbD 1 then mulStep x else 0) ^^^
  (if y.getLsbD 2 then mulStep (mulStep x) else 0) ^^^
  (if y.getLsbD 3 then mulStep (mulStep (mulStep x)) else 0)

def sq (x : F16) : F16 := mul x x

def xs : List F16 := (List.range 16).map (fun n => BitVec.ofNat 4 n)

def inv (x : F16) : F16 :=
  (xs.find? (fun y => mul x y == 1)).getD 0

def pf (a b c d : F16) : F16 :=
  mul (inv (a^^^b)) (inv (c^^^d)) ^^^
  mul (inv (a^^^c)) (inv (b^^^d)) ^^^
  mul (inv (a^^^d)) (inv (b^^^c))

def quarticRoots : List F16 := xs.filter (fun x => sq (sq x) != x)

theorem field16_inverse : xs.all (fun x => x == 0 || mul x (inv x) == 1) = true := by decide

theorem quarticRootCount : quarticRoots.length=12 := by decide

theorem quarticCauchySingular :
    quarticRoots.all (fun x => pf x (sq x) (sq (sq x)) (sq (sq (sq x))) == 0)=true := by decide

#print axioms inverseDisplacement
#print axioms squareDisplacement
#print axioms binaryBasisSix
#print axioms quarticPfaffianNumerator
#print axioms field16_inverse
#print axioms quarticRootCount
#print axioms quarticCauchySingular
end AUOddCauchy81
