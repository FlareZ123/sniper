import Std
namespace LatticeK7Agent30

def W (R : Int) := 242*(R^2-1)
def S1 : Int := -44
def S2 : Int := -66
def S3 (R : Int) := -7*R-29
def P1 (R : Int) := -484*(R^2-1)
def P2 (R : Int) := -1089*(R^2-1)
def P3 (R : Int) := -198*(R^2-1)
def D (R : Int) := 21*R^3+527*R^2+147*R+169

/-- The expected sextic for nodes scaled by 22, variance W. -/
def E0 (R : Int) :=
  15*(W R)^3+3*(P1 R+P2 R+P3 R+S1*S2+S1*S3 R+S2*S3 R)*(W R)^2+
  (P1 R*P2 R+P1 R*P3 R+P2 R*P3 R+S1*S2*P3 R+S1*S3 R*P2 R+S2*S3 R*P1 R)*W R+
  P1 R*P2 R*P3 R

def E1 (R : Int) :=
  -15*(S1+S2+S3 R)*(W R)^3
  -3*(S1*(P2 R+P3 R)+S2*(P1 R+P3 R)+S3 R*(P1 R+P2 R)+S1*S2*S3 R)*(W R)^2
  -(S1*P2 R*P3 R+S2*P1 R*P3 R+S3 R*P1 R*P2 R)*W R

theorem near_expectation (R : Int) : E0 R = 371061504*(R^2-1)^2 := by
  unfold E0 W S1 S2 S3 P1 P2 P3
  grind

theorem near_first_expectation (R : Int) : E1 R = 21258732*(R^2-1)^2*D R := by
  unfold E1 W S1 S2 S3 P1 P2 P3 D
  grind

/-- Exact far-root orthogonality with the root scaled by 22. -/
theorem septic_exact (R d : Int) (hd : 192*d = 11*D R) : E1 R-d*E0 R = 0 := by
  rw [near_expectation, near_first_expectation]
  grind

def rad : Nat → Int
  | 0 => 32
  | h+1 => 1024*rad h

theorem rad_pow (h : Nat) : rad h = 32*(1024:Int)^h := by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [rad,ih,Int.pow_succ]
    grind

theorem rad_mod11 (h : Nat) : (rad h+1)%11 = 0 := by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [rad]
    omega

theorem rad_mod3 (h : Nat) : rad h % 3 = 2 := by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [rad]
    omega

theorem far_grid (R : Int) (h : R%3=2) : D R % 3=0 := by
  have hR : R=3*(R/3)+2 := by omega
  have aux (t : Int) : D (3*t+2) = 3*(189*t^3+1959*t^2+2507*t+913) := by
    unfold D
    grind
  have hD := aux (R/3)
  rw [← hR] at hD
  rw [hD]
  omega

#print axioms near_expectation
#print axioms near_first_expectation
#print axioms septic_exact
#print axioms rad_pow
#print axioms rad_mod11
#print axioms rad_mod3
#print axioms far_grid
end LatticeK7Agent30
