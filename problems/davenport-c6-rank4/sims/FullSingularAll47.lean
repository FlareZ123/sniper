import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace FullSingularAll47
variable {K : Type} [Field K]

-- Singular full-mean both-active normalization: a*m=b*n=1,
-- c=a*b, l=m*n. Thus h=c*l=1 and alpha=beta=k/2=1.
-- The scaled cross variables are X=b*m*B, Y=a*n*J,
-- p=b*m*P, r=a*n*R, and I,D follow from equations (2),(1).
theorem scaledCross (m n a b c l X Y I D P R g z : K)
    (hma : m*a=1) (hnb : n*b=1) (hc : c=a*b) (hl : l=m*n)
    (h1 : m+n*(D+Y)=a*l*R)
    (h2 : a+b*(X+I)=c*m*P)
    (h5 : (1-m^2)*X+(1-n^2)*Y=0)
    (h6 : (1-a^2)*D+(1-b^2)*I=0)
    (h8 : g+z=1)
    (h10 : l*g+c*z+(1-b^2-m^2)*P+b*m*(c*X+l*I)=0)
    (h11 : c*g+l*z+(1-a^2-n^2)*R+a*n*(l*D+c*Y)=0) :
    let M := m^2; let N := n^2
    let x := b*m*X; let y := a*n*Y
    let p := b*m*P; let r := a*n*R
    N*(1-M)*x+M*(1-N)*y=0 ∧
    (1-N)*x+(1-M)*y+(M-1)*r+(N-1)*p-M-N+2=0 ∧
    (1-M*N)*x+(M*N-1)*g+(N-1)*p-M*N+1=0 ∧
    (1-M*N)*y+(1-M*N)*g+(M-1)*r=0 := by
  dsimp
  have hD : a*n*D=a*n*R-1-a*n*Y := by grind
  have hI : b*m*I=b*m*P-1-b*m*X := by grind
  have h5' : l*((1-m^2)*X+(1-n^2)*Y)=0 := by rw [h5]; grind
  have h6' : l*((1-a^2)*D+(1-b^2)*I)=0 := by rw [h6]; grind
  have h10' : l*(l*g+c*z+(1-b^2-m^2)*P+b*m*(c*X+l*I))=0 := by rw [h10]; grind
  have h11' : l*(c*g+l*z+(1-a^2-n^2)*R+a*n*(l*D+c*Y))=0 := by rw [h11]; grind
  constructor
  · clear hc hl h1 h2 h6 h8 h10 h11 hD hI h5' h6' h10' h11'
    have hb : n^2*b*m*X=m*n*X := by grind
    have ha : m^2*a*n*Y=m*n*Y := by grind
    grind
  constructor
  · clear hc h1 h2 h5 h8 h10 h11 h5' h10' h11'
    have hscaled : (m^2-1)*(a*n*D)+(n^2-1)*(b*m*I)=0 := by grind
    clear h6 h6' hl hma hnb
    grind
  constructor
  · clear h1 h2 h5 h6 h11 hD h5' h6' h11'
    have hscaled : m^2*n^2*g+z+(n^2-1-m^2*n^2)*(b*m*P)+b*m*X+m^2*n^2*(b*m*I)=0 := by grind
    clear h10 h10' hc hl hma hnb
    grind
  · clear h1 h2 h5 h6 h10 hI h5' h6' h10'
    have hscaled : g+m^2*n^2*z+(m^2-1-m^2*n^2)*(a*n*R)+a*n*Y+m^2*n^2*(a*n*D)=0 := by grind
    clear h11 h11' hc hl hma hnb
    grind

theorem singularUnitForced (M N x y p r g : K)
    (h5 : N*(1-M)*x+M*(1-N)*y=0)
    (h6 : (1-N)*x+(1-M)*y+(M-1)*r+(N-1)*p-M-N+2=0)
    (h10 : (1-M*N)*x+(M*N-1)*g+(N-1)*p-M*N+1=0)
    (h11 : (1-M*N)*y+(1-M*N)*g+(M-1)*r=0) : M=1 ∨ N=1 := by
  have h : (M-1)*(N-1)=0 := by grind
  grind

theorem singularCrossGate (m n a b c l X Y I D P R g z : K)
    (hma : m*a=1) (hnb : n*b=1) (hc : c=a*b) (hl : l=m*n)
    (h1 : m+n*(D+Y)=a*l*R)
    (h2 : a+b*(X+I)=c*m*P)
    (h5 : (1-m^2)*X+(1-n^2)*Y=0)
    (h6 : (1-a^2)*D+(1-b^2)*I=0)
    (h8 : g+z=1)
    (h10 : l*g+c*z+(1-b^2-m^2)*P+b*m*(c*X+l*I)=0)
    (h11 : c*g+l*z+(1-a^2-n^2)*R+a*n*(l*D+c*Y)=0) : m^2=1 ∨ n^2=1 := by
  obtain ⟨e5,e6,e10,e11⟩ := scaledCross m n a b c l X Y I D P R g z hma hnb hc hl h1 h2 h5 h6 h8 h10 h11
  exact singularUnitForced (m^2) (n^2) (b*m*X) (a*n*Y) (b*m*P) (a*n*R) g e5 e6 e10 e11
#print axioms scaledCross
#print axioms singularUnitForced
#print axioms singularCrossGate
end FullSingularAll47
