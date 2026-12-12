import Std
namespace LatticeK5Agent30
def a (R : Int) := 4*(1-R)
def b (R : Int) := 4*(1+R)
def c (R : Int) := 8*(1-R)
def e (R : Int) := 8-R
def W (R : Int) := 8*(R*R-1)
def s1 (A B C E : Int) := A+B+C+E
def s2 (A B C E : Int) := A*B+A*C+A*E+B*C+B*E+C*E
def s3 (A B C E : Int) := A*B*C+A*B*E+A*C*E+B*C*E
def s4 (A B C E : Int) := A*B*C*E
def E0 (R : Int) := 3*W R*W R + s2 (a R) (b R) (c R) (e R)*W R + s4 (a R) (b R) (c R) (e R)
def E1 (R : Int) := -3*s1 (a R) (b R) (c R) (e R)*W R*W R - s3 (a R) (b R) (c R) (e R)*W R

theorem near_expectation (R : Int) : E0 R = 448*(R*R-1) := by
  unfold E0 W s2 s4 a b c e
  grind

theorem near_first_expectation (R : Int) :
    E1 R = 192*(R-1)*(R-1)*(R+1)*(3*R*R-13*R+8) := by
  unfold E1 W s1 s3 a b c e
  grind

theorem far_identity (R D : Int) (h : 7*D = 3*(R-1)*(3*R*R-13*R+8)) :
    7*(E1 R-D*E0 R) = 0 := by
  rw [near_expectation, near_first_expectation]
  grind

theorem exact_quintic_expectation (R D : Int) (h : 7*D = 3*(R-1)*(3*R*R-13*R+8)) :
    E1 R-D*E0 R = 0 := by
  have hh := far_identity R D h
  omega

def geom8 : Nat → Int
  | 0 => 0
  | n+1 => 8*geom8 n+1

theorem geometric8 (n : Nat) : (8:Int)^n-1 = 7*geom8 n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Int.pow_succ, geom8]
    omega

theorem divisible4 (n : Nat) : (8:Int)^(n+1) = 4*(2*8^n) := by
  rw [Int.pow_succ]
  omega

theorem integer_far (R u v : Int) (hu : R-1 = 7*u) (hv : R = 4*v) :
    7*(4*(3*u*(12*v*v-13*v+2))) = 3*(R-1)*(3*R*R-13*R+8) := by
  grind

theorem dyadic_far_exact (n : Nat) :
    let R : Int := 8^(n+1)
    let d : Int := 3*geom8 (n+1)*(12*(2*8^n)*(2*8^n)-13*(2*8^n)+2)
    E1 R - (4*d)*E0 R = 0 := by
  dsimp
  apply exact_quintic_expectation
  apply integer_far
  · exact geometric8 (n+1)
  · exact divisible4 n

#print axioms near_expectation
#print axioms near_first_expectation
#print axioms far_identity
#print axioms exact_quintic_expectation
#print axioms geometric8
#print axioms divisible4
#print axioms integer_far
#print axioms dyadic_far_exact
end LatticeK5Agent30
