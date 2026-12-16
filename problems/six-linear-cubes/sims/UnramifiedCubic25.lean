import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace UnramifiedCubic25

-- F_9 = F_3[i], i^2 = -1. Explicit finite coordinates, not a
-- claimed formalization of the p-adic/geometric reduction.
abbrev F9 := Fin 3 × Fin 3

def z : F9 := (0,0)
def one : F9 := (1,0)
def ii : F9 := (0,1)
def add (a b : F9) : F9 := (a.1+b.1, a.2+b.2)
def neg (a : F9) : F9 := (0-a.1, 0-a.2)
def mul (a b : F9) : F9 := (a.1*b.1-a.2*b.2, a.1*b.2+a.2*b.1)
def sq (a : F9) : F9 := mul a a
def smul (p : Fin 3) (a : F9) : F9 := (p*a.1,p*a.2)
def sum4 (a b c d : F9) : F9 := add (add (add a b) c) d

theorem fourthRoots' : forall a b : Fin 3, sq (sq (a,b))=one ->
    (a,b)=one ∨ (a,b)=neg one ∨ (a,b)=ii ∨ (a,b)=neg ii := by decide

theorem fourthRoots : forall a : F9, sq (sq a)=one ->
    a=one ∨ a=neg one ∨ a=ii ∨ a=neg ii := by
  rintro ⟨a,b⟩
  exact fourthRoots' a b

theorem noZeroDivisors9' : forall a b c d : Fin 3, mul (a,b) (c,d)=z -> (a,b)=z ∨ (c,d)=z := by decide

theorem noZeroDivisors9 : forall a b : F9, mul a b=z -> a=z ∨ b=z := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  exact noZeroDivisors9' a b c d

theorem pairOrthogonality' : forall (p q r s a b : Fin 3),
    (a,b) ≠ z ->
    sum4 (smul p (a,b)) (smul q (neg (a,b))) (smul r (mul ii (a,b))) (smul s (neg (mul ii (a,b))))=z ->
    p=q ∧ r=s := by decide

theorem pairOrthogonality : forall (p q r s : Fin 3) (c : F9),
    c ≠ z ->
    sum4 (smul p c) (smul q (neg c)) (smul r (mul ii c)) (smul s (neg (mul ii c)))=z ->
    p=q ∧ r=s := by
  rintro p q r s ⟨a,b⟩
  exact pairOrthogonality' p q r s a b

theorem squareOrthogonality' : forall (p q r s a b : Fin 3),
    (a,b) ≠ z ->
    sum4 (smul p (sq (a,b))) (smul q (sq (neg (a,b)))) (smul r (sq (mul ii (a,b)))) (smul s (sq (neg (mul ii (a,b)))))=z ->
    p+q=r+s := by decide

theorem squareOrthogonality : forall (p q r s : Fin 3) (c : F9),
    c ≠ z ->
    sum4 (smul p (sq c)) (smul q (sq (neg c))) (smul r (sq (mul ii c))) (smul s (sq (neg (mul ii c))))=z ->
    p+q=r+s := by
  rintro p q r s ⟨a,b⟩
  exact squareOrthogonality' p q r s a b

theorem balancedEqualPairs : forall p q r s : Fin 3,
    p=q -> r=s -> p+q=r+s -> p+q+r+s=0 ->
    p=0 ∧ q=0 ∧ r=0 ∧ s=0 := by decide

theorem rationalNormalVanishes (p q r s : Fin 3) (c : F9)
    (hc : c ≠ z)
    (hs : p+q+r+s=0)
    (hlin : sum4 (smul p c) (smul q (neg c)) (smul r (mul ii c)) (smul s (neg (mul ii c)))=z)
    (hsq : sum4 (smul p (sq c)) (smul q (sq (neg c))) (smul r (sq (mul ii c))) (smul s (sq (neg (mul ii c))))=z) :
    p=0 ∧ q=0 ∧ r=0 ∧ s=0 := by
  obtain ⟨hp,hr⟩ := pairOrthogonality p q r s c hc hlin
  exact balancedEqualPairs p q r s hp hr (squareOrthogonality p q r s c hc hsq) hs

-- Exact residue elementary symmetric identity; applied to the
-- rational-function residue domain F_3(t) in the paper proof.
theorem rationalNormNonzero : forall p q r s : Fin 3,
    p+q+r+s=0 ->
    p*q*r+p*q*s+p*r*s+q*r*s=0 ->
    p*p+q*q+r*r+s*s=0 -> p=0 ∧ q=0 ∧ r=0 ∧ s=0 := by decide

-- The exact translation identity used to compare P, S, and B.
def C (a : Fin 6 → Int) : Int := a 0 ^ 3 + a 1 ^ 3 + a 2 ^ 3 + a 3 ^ 3 + a 4 ^ 3 + a 5 ^ 3

def T (a b c : Fin 6 → Int) : Int := a 0*b 0*c 0 + a 1*b 1*c 1 + a 2*b 2*c 2 + a 3*b 3*c 3 + a 4*b 4*c 4 + a 5*b 5*c 5

theorem affineExpansion (b u p : Fin 6 → Int) (t x : Int) :
    C (fun i => b i+t*u i+x*p i) =
    C b+3*t*T b b u+3*x*T b b p+3*t*t*T b u u+6*t*x*T b u p+3*x*x*T b p p+t^3*C u+3*t*t*x*T u u p+3*t*x*x*T u p p+x^3*C p := by
  simp [C,T]
  grind

theorem newtonFour (a b c d : Int) :
    a^3+b^3+c^3+d^3=(a+b+c+d)^3-3*(a+b+c+d)*(a*b+a*c+a*d+b*c+b*d+c*d)+3*(a*b*c+a*b*d+a*c*d+b*c*d) := by grind

#print axioms fourthRoots
#print axioms noZeroDivisors9
#print axioms pairOrthogonality
#print axioms squareOrthogonality
#print axioms balancedEqualPairs
#print axioms rationalNormalVanishes
#print axioms rationalNormNonzero
#print axioms affineExpansion
#print axioms newtonFour

end UnramifiedCubic25
