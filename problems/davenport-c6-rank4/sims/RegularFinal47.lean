import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace RegularFinal47
variable {K : Type} [Field K]

def H (x y z : K) := 1+x+y+z
def C (x y z : K) := (1+x)*(1+y+z)
def D (x y z : K) := 2*H x y z+(x+y)*(x+z)
def A (x y z : K) := 2*H x y z*C x y z+y*(y+z)*D x y z

-- A x y z / y is the numerator parameter n_y.
theorem nSum (x y z : K) :
 x*A x y z + y*A y x z = 2*(x+y)*C x y z*C y z x := by
 unfold A C D H
 grind

theorem nDiff (x y z : K) :
 y*A y x z - x*A x y z = -2*(x-y)*C z x y*H x y z := by
 unfold A C D H
 grind

theorem exceptionalKernel (x y z : K) (h : x+y+z = -2) :
 A x y z + A y z x + A z x y = 2*(1+x)*(1+y)*(1+z) := by
 unfold A C D H
 grind

theorem quadraticRoots (a b c u v w : K)
 (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
 (ha : u*a^2+v*a+w=0) (hb : u*b^2+v*b+w=0)
 (hc : u*c^2+v*c+w=0) : u=0 ∧ v=0 ∧ w=0 := by
 have h1 : (a-b)*(u*(a+b)+v)=0 := by grind
 have h2 : (a-c)*(u*(a+c)+v)=0 := by grind
 have h3 : u*(a+b)+v=0 := by grind
 have h4 : u*(a+c)+v=0 := by grind
 have h5 : u*(b-c)=0 := by grind
 grind

-- Polynomial cross equations, evaluated on x^3-S*x^2+Q*x-p=0.
theorem crossRemainder (x S Q p X Y Z W V U : K)
 (hx : x^3-S*x^2+Q*x-p=0) :
 x*(X+x*Y)+x*(S-x)*(Z+x*W)+p*(V+x*U) =
 (Y-Z)*x^2+(X+S*Z+p*U+Q*W)*x+p*(V-W) := by grind

theorem meanRemainder (x S Q p X Y W U : K)
 (hx : x^3-S*x^2+Q*x-p=0) :
 (2*x^2-S*x+4*Q-S^2)*(X+x*Y)+4*p*(Y+x*W)+p*(S-x)*(W+x*U) =
 (2*X+S*Y-p*U)*x^2+(p*S*U+3*p*W+2*Q*Y-S^2*Y-S*X)*x + (p*S*W+6*p*Y+(4*Q-S^2)*X) := by grind

def det (S Q p : K) := 3*(2*Q*p*S-18*p^2)-2*S*(p*S^2-3*p*(4*Q-S^2))+Q*(6*p*S-2*Q*(4*Q-S^2))

theorem determinant (a b c : K) :
 det (a+b+c) (a*b+b*c+c*a) (a*b*c) = 2*(a-b)^2*(a-c)^2*(b-c)^2 := by
 unfold det
 grind

theorem adjugateX (S Q p X Y W : K)
 (h1 : 3*X+2*S*Y+Q*W=0)
 (h2 : S*X+2*Q*Y+3*p*W=0)
 (h3 : (4*Q-S^2)*X+6*p*Y+p*S*W=0) : det S Q p * X = 0 := by
 have h : det S Q p * X =
   (2*Q*p*S-18*p^2)*(3*X+2*S*Y+Q*W) -
   (2*S*p*S-6*p*Q)*(S*X+2*Q*Y+3*p*W) +
   (6*S*p-2*Q^2)*((4*Q-S^2)*X+6*p*Y+p*S*W) := by
   unfold det
   grind
 rw [h1,h2,h3] at h
 grind

theorem adjugateY (S Q p X Y W : K)
 (h1 : 3*X+2*S*Y+Q*W=0)
 (h2 : S*X+2*Q*Y+3*p*W=0)
 (h3 : (4*Q-S^2)*X+6*p*Y+p*S*W=0) : det S Q p * Y = 0 := by
 have h : det S Q p * Y =
   -(S*p*S-3*p*(4*Q-S^2))*(3*X+2*S*Y+Q*W) +
   (3*p*S-Q*(4*Q-S^2))*(S*X+2*Q*Y+3*p*W) -
   (9*p-Q*S)*((4*Q-S^2)*X+6*p*Y+p*S*W) := by
   unfold det
   grind
 rw [h1,h2,h3] at h
 grind

theorem adjugateW (S Q p X Y W : K)
 (h1 : 3*X+2*S*Y+Q*W=0)
 (h2 : S*X+2*Q*Y+3*p*W=0)
 (h3 : (4*Q-S^2)*X+6*p*Y+p*S*W=0) : det S Q p * W = 0 := by
 have h : det S Q p * W =
   (6*S*p-2*Q*(4*Q-S^2))*(3*X+2*S*Y+Q*W) -
   (18*p-2*S*(4*Q-S^2))*(S*X+2*Q*Y+3*p*W) +
   (6*Q-2*S^2)*((4*Q-S^2)*X+6*p*Y+p*S*W) := by
   unfold det
   grind
 rw [h1,h2,h3] at h
 grind

theorem nonzeroMul (a b : K) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by grind

theorem cancelZero (a b : K) (ha : a ≠ 0) (h : a*b=0) : b=0 := by grind

theorem squareNZ (a : K) (ha : a ≠ 0) : a^2 ≠ 0 := by
 have h := nonzeroMul a a ha ha
 grind

theorem core (a b c X Y W : K) (hTwo : (2:K) ≠ 0)
 (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
 (h1 : 3*X+2*(a+b+c)*Y+(a*b+b*c+c*a)*W=0)
 (h2 : (a+b+c)*X+2*(a*b+b*c+c*a)*Y+3*(a*b*c)*W=0)
 (h3 : (4*(a*b+b*c+c*a)-(a+b+c)^2)*X+6*(a*b*c)*Y+(a*b*c)*(a+b+c)*W=0) : X=0 ∧ Y=0 ∧ W=0 := by
 have hd : det (a+b+c) (a*b+b*c+c*a) (a*b*c) ≠ 0 := by
   rw [determinant]
   clear h1 h2 h3
   have hA : a-b ≠ 0 := by grind
   have hB : a-c ≠ 0 := by grind
   have hC : b-c ≠ 0 := by grind
   exact nonzeroMul _ _ (nonzeroMul _ _ (nonzeroMul _ _ hTwo (squareNZ _ hA)) (squareNZ _ hB)) (squareNZ _ hC)
 have hx := adjugateX _ _ _ _ _ _ h1 h2 h3
 have hy := adjugateY _ _ _ _ _ _ h1 h2 h3
 have hw := adjugateW _ _ _ _ _ _ h1 h2 h3
 exact ⟨cancelZero _ _ hd hx, cancelZero _ _ hd hy, cancelZero _ _ hd hw⟩

theorem zeroNumerator (m n Y U : K)
 (hTwo : (2:K) ≠ 0) (hmn : m ≠ n)
 (h1 : (m-n)*Y+U=0) (h2 : (n-m)*Y+U=0) : Y=0 ∧ U=0 := by
 have h3 : 2*(m-n)*Y=0 := by grind
 grind

#print axioms nSum
#print axioms nDiff
#print axioms exceptionalKernel
#print axioms quadraticRoots
#print axioms crossRemainder
#print axioms meanRemainder
#print axioms determinant
#print axioms adjugateX
#print axioms adjugateY
#print axioms adjugateW
#print axioms core
#print axioms zeroNumerator
end RegularFinal47
