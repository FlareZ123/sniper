import Std
open Lean.Grind Std
namespace ProjectionCube25
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

section Field
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Coordinates (y,p,w) of the integral gauge vector, singular direction,
-- and the other zero-line representative.
def total (xs : List (R × R × R)) (f : R -> R -> R -> R) : R :=
  match xs with
  | [] => 0
  | (y,p,w)::ys => f y p w + total ys f

theorem translationExpansion (xs : List (R × R × R)) (h : R) :
    total xs (fun y p w => (y+h*p)^3) =
      total xs (fun y p w => y^3) + 3*h*total xs (fun y p w => p*y^2) +
      3*h^2*total xs (fun y p w => p^2*y) + h^3*total xs (fun y p w => p^3) := by
  induction xs with
  | nil => simp [total]; grind
  | cons a xs ih =>
    rcases a with ⟨y,p,w⟩
    simp only [total]
    grind

theorem projectionExpansion (xs : List (R × R × R)) (z : R) :
    total xs (fun y p w => (y-z*w)^3) =
      total xs (fun y p w => y^3) - 3*z*total xs (fun y p w => y^2*w) +
      3*z^2*total xs (fun y p w => y*w^2) - z^3*total xs (fun y p w => w^3) := by
  induction xs with
  | nil => simp [total]; grind
  | cons a xs ih =>
    rcases a with ⟨y,p,w⟩
    simp only [total]
    grind

theorem projectionEquation (xs : List (R × R × R)) (h z : R)
    (hp : total xs (fun y p w => p^3)=0)
    (hp2 : total xs (fun y p w => p^2*y)=0)
    (hw : total xs (fun y p w => w^3)=0)
    (heq : total xs (fun y p w => (y+h*p)^3)=total xs (fun y p w => (y-z*w)^3)) :
    h*total xs (fun y p w => p*y^2) =
      -(z*total xs (fun y p w => y^2*w)) + z^2*total xs (fun y p w => y*w^2) := by
  have h1:=translationExpansion xs h
  have h2:=projectionExpansion xs z
  grind

-- The cubic F0 is constant under adding an element of W; at its double
-- root (X0=0) the first directional coefficient is zero.
theorem doubleRootDerivative (B D s t r k : R) :
    B*(k*s)^3+D*(k*s)^2*(t+k*r)=
      k^2*(D*s^2*t+k*(B*s^3+D*s^2*r)) := by grind
end Field

-- Ordinary integer arithmetic, with reduction at 3 and 9.
def signResidue (a : Int) : Int := if a%3=0 then 0 else if a%3=1 then 1 else -1
def support (a : Int) : Int := if a%3=0 then 0 else 1

theorem signRange (a : Int) : -1 <= signResidue a /\ signResidue a <= 1 := by
  unfold signResidue
  split
  . decide
  . split <;> decide

theorem cubeResidue (a : Int) : a^3%9=signResidue a%9 := by
  have h9 : (a^3)%9=((a%9)^3)%9 := by
    simp only [Int.pow_succ,Int.pow_zero,Int.one_mul,Int.mul_emod,Int.emod_emod]
  have h3 : a%3=(a%9)%3 := by omega
  rw [h9]; unfold signResidue; rw [h3]
  have hs : a%9=0 \/ a%9=1 \/ a%9=2 \/ a%9=3 \/ a%9=4 \/ a%9=5 \/ a%9=6 \/ a%9=7 \/ a%9=8 := by omega
  rcases hs with h|h|h|h|h|h|h|h|h <;> rw [h] <;> decide

theorem squareResidue (a : Int) : a^2%3=support a := by
  have h9 : (a^2)%3=((a%3)^2)%3 := by
    simp only [Int.pow_succ,Int.pow_zero,Int.one_mul,Int.mul_emod,Int.emod_emod]
  rw [h9]; unfold support
  have hs : a%3=0 \/ a%3=1 \/ a%3=2 := by omega
  rcases hs with h|h|h <;> rw [h] <;> decide

theorem fourExceptional (a b c d : Int)
    (h : (signResidue a+signResidue b+signResidue c+signResidue d)%9=4) :
    a%3=1 /\ b%3=1 /\ c%3=1 /\ d%3=1 := by
  have ha:=signRange a; have hb:=signRange b; have hc:=signRange c; have hd:=signRange d
  have hsum : signResidue a+signResidue b+signResidue c+signResidue d=4 := by omega
  have ha1 : signResidue a=1 := by omega
  have hb1 : signResidue b=1 := by omega
  have hc1 : signResidue c=1 := by omega
  have hd1 : signResidue d=1 := by omega
  unfold signResidue at ha1 hb1 hc1 hd1
  omega

theorem fourBalancedSupport (a b c d : Int)
    (h : (signResidue a+signResidue b+signResidue c+signResidue d)%9=0)
    (hn : 0 < support a+support b+support c+support d) :
    support a+support b+support c+support d=2 \/ support a+support b+support c+support d=4 := by
  have ha:=signRange a; have hb:=signRange b; have hc:=signRange c; have hd:=signRange d
  have hsum : signResidue a+signResidue b+signResidue c+signResidue d=0 := by omega
  unfold signResidue at hsum
  unfold support at hn ⊢
  omega

theorem weightedSquareUnit (a b c d A B C D : Int)
    (ha : A%3=1) (hb : B%3=1) (hc : C%3=1) (hd : D%3=1)
    (h : (signResidue a+signResidue b+signResidue c+signResidue d)%9=0)
    (hn : 0 < support a+support b+support c+support d) :
    (a^2*A+b^2*B+c^2*C+d^2*D)%3 ≠ 0 := by
  have h1:=fourBalancedSupport a b c d h hn
  simp only [Int.add_emod,Int.mul_emod,squareResidue,ha,hb,hc,hd,Int.mul_one,Int.emod_emod]
  omega

-- Clear prime-to-three denominators from the projection equation.
-- If a z^2+b z+c=0 has z=p/q in lowest terms, a unit at 3
-- forbids q divisible by 3. This is the negative-valuation argument.
theorem noThreeDenominator (a b c p q : Int) (ha : a%3 ≠ 0)
    (hp : q%3=0 -> p%3 ≠ 0)
    (he : a*p^2+b*p*q+c*q^2=0) : q%3 ≠ 0 := by
  intro hq
  have hp0:=hp hq
  have he3 := congrArg (fun z : Int => z%3) he
  simp only [Int.add_emod,Int.mul_emod,Int.pow_succ,Int.pow_zero,Int.one_mul,Int.emod_emod,hq,Int.mul_zero,Int.zero_emod,Int.add_zero] at he3
  have hs : a%3=1 \/ a%3=2 := by omega
  have ht : p%3=1 \/ p%3=2 := by omega
  rcases hs with hs|hs <;> rcases ht with ht|ht <;> rw [hs,ht] at he3 <;> omega

#print axioms translationExpansion
#print axioms projectionExpansion
#print axioms projectionEquation
#print axioms doubleRootDerivative
#print axioms cubeResidue
#print axioms squareResidue
#print axioms fourExceptional
#print axioms fourBalancedSupport
#print axioms weightedSquareUnit
#print axioms noThreeDenominator
end ProjectionCube25
