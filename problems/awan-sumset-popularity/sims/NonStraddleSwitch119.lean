import Lean
open Lean.Grind Std
set_option maxHeartbeats 0

theorem starResidual (N d K sigma : Rat)
    (h : 4*(K-d^2-sigma)=(N-2)*d^2+(N+1)*(N+2)) :
    (N+1)*40*(K-d^2-sigma)-10*N^2*d^2 =
      10*(N+2)*((N+1)^2-d^2) := by grind

theorem switchResidual (a K V W : Rat)
    (h : 3*K+a*(V-W)=0) :
    3*((5*a+2)*K+a*(2*a+1)*(V-W))=a*(a+1)*(V-W) := by grind

def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem threeRunMinor (a b c : Int) :
    det3 a 0 (2*a) (2*b) (b*b) b c (b*c) (2*c+b*c*c) =
      a*b*b*c*(b*c+3) := by
  simp [det3]
  grind

theorem fourRunMinor (a b c d : Int) :
    a*det3 (b*b) 0 b (b*c) (c*c) (2*c+b*c*c)
      (2*b*d+d*d*(b*c+1)) (c*d) (d*(b*c+1))
    - (a*a)*det3 (2*b) (b*b) b c (b*c) (2*c+b*c*c)
      (c*d*d+2*d) (2*b*d+d*d*(b*c+1)) (d*(b*c+1))
    - (2*a)*det3 (2*b) (b*b) 0 c (b*c) (c*c)
      (c*d*d+2*d) (2*b*d+d*d*(b*c+1)) (c*d) =
    a*b*c*d*(b*c+3)*(a*b*c*d+a*b+a*d+c*d) := by
  simp [det3]
  grind

#print axioms starResidual
#print axioms switchResidual
#print axioms threeRunMinor
#print axioms fourRunMinor
