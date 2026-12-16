import Std
namespace CenteredRankTwo11

def A (d p : Int) := (2*d*d-2*d+1)*p-4*d+3
def B (d p j : Int) := -2*d*d*p-2*d*j*p*p+2*d*j*p-d*p*p+3*d*p+4*d+2*j*p*p+2*j*p-4*j-2*p-2
def C (d p j : Int) := -(p-1)*(j*p-1)*((d-j)*p+1)
def F (d p j u : Int) := A d p*u*u+B d p j*u+C d p j

theorem substituted (d p j u : Int) : p*F d p j u =
  2*u*(u-1)*(d*p-1)*(d*p-2) - (p-1)*(u-1+j*p)*((p+2*u)*d*p-4*u-p*(u-1+j*p)) := by
  simp [F,A,B,C]; grind

theorem low_endpoint (d p : Int) : F d p (d-1) 0 = -(p-1)*(p+1)*((d-1)*p-1) := by
  simp [F,A,B,C]; grind

theorem high_endpoint (d p : Int) : F d p (d-1) p = -(p-1)*(d*p-1) := by
  simp [F,A,B,C]; grind

theorem convex_identity (d p j u : Int) : p*F d p j u =
  (p-u)*F d p j 0+u*F d p j p-A d p*p*u*(p-u) := by
  simp [F,A,B,C]; grind

theorem factorization (d p u : Int) : F d p (2*d-1) u =
  (p-u-1)*((2*d*d-3*d+1)*p*p-(3*d-2)*p+1-A d p*u) := by
  simp [F,A,B,C]; grind

theorem resultant_identity (d : Int) :
  (2*d*d-3*d+1)*(4*d-3)^2-(3*d-2)*(2*d*d-2*d+1)*(4*d-3)+(2*d*d-2*d+1)^2 =
  2*(d-2)*(d-1)*(2*d-1)*(3*d-1) := by grind

theorem resultant_bound_shift (t : Int) :
  A (t+3) (8*(t+3)^2)-2*(t+1)*(t+2)*(2*(t+3)-1)*(3*(t+3)-1) =
  4*t^4+78*t^3+438*t^2+976*t+767 := by simp [A]; grind

def Q (a b d : Int) := a*(a-2*b)*d^3+(4*a*b+2*a-2*b*b)*d^2+(-a*b-5*a+3*b*b+4*b)*d+2*a-(b+1)*(b+2)

theorem residual_poly (a b d : Int) :
  (2*d*d-3*d+1)*(a*d*d+b*d-1)^2-(3*d-2)*(a*d*d+b*d-1)+1-
    A d (a*d*d+b*d-1)*(a*d*d) = -d*d*Q a b d := by
  simp [A,Q]; grind

theorem exceptional_poly (d : Int) : Q 6 2 d = 12*d^3+52*d^2-22*d := by simp [Q]; grind

theorem finite_remainder : ([2,4,6] : List Int).all (fun a =>
  (List.range 6).all (fun b => (List.range 50).all (fun d => Q a (Int.ofNat (b+1)) (Int.ofNat (d+3)) != 0))) = true := by decide

theorem discriminant_d3_j1 (p : Int) : B 3 p 1^2-4*A 3 p*C 3 p 1 = p*(153*p^3-186*p^2+33*p+16) := by simp [A,B,C]; grind

theorem discriminant_d3_j4 (p : Int) : B 3 p 4^2-4*A 3 p*C 3 p 4 = p*(153*p^3-186*p^2+33*p+16) := by simp [A,B,C]; grind

#print axioms substituted
#print axioms low_endpoint
#print axioms high_endpoint
#print axioms convex_identity
#print axioms factorization
#print axioms resultant_identity
#print axioms resultant_bound_shift
#print axioms residual_poly
#print axioms exceptional_poly
#print axioms finite_remainder
#print axioms discriminant_d3_j1
#print axioms discriminant_d3_j4
end CenteredRankTwo11
