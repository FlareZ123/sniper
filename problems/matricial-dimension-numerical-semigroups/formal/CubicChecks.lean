import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def rem3 (a b c : Int) : Nat → Int × Int × Int
  | 0 => (1, 0, 0)
  | n+1 =>
    let (x,y,z) := rem3 a b c n
    (-a*z, x-b*z, y-c*z)

def yy (a b c : Int) (n : Nat) : Int := (rem3 a b c n).2.1
def zz (a b c : Int) (n : Nat) : Int := (rem3 a b c n).2.2

theorem u1_y (a b c : Int) : yy a b c 11 =
  -a^2*yy a b c 5+(b^2-a*c)*yy a b c 7+(b*c-2*a)*yy a b c 8-c*yy a b c 10 := by
  simp [yy, rem3]
  grind

theorem u1_z (a b c : Int) : zz a b c 11 =
  -a^2*zz a b c 5+(b^2-a*c)*zz a b c 7+(b*c-2*a)*zz a b c 8-c*zz a b c 10 := by
  simp [zz, rem3]
  grind

theorem u2_y (a b c : Int) : yy a b c 11 =
  a^2*yy a b c 5+(2*a*c-b^2)*yy a b c 7+(c^2-2*b)*yy a b c 9 := by
  simp [yy, rem3]
  grind

theorem u2_z (a b c : Int) : zz a b c 11 =
  a^2*zz a b c 5+(2*a*c-b^2)*zz a b c 7+(c^2-2*b)*zz a b c 9 := by
  simp [zz, rem3]
  grind

def det3 (a b c : Int) (i j : Nat) : Int := yy a b c i * zz a b c j - zz a b c i * yy a b c j

theorem det68 (a b c : Int) : det3 a b c 6 8 =
  (a-b*c)*(2*a^2*b+3*a^2*c^2-4*a*b^2*c+b^4) := by
  simp [det3, yy, zz, rem3]
  grind

theorem det611 (a b c : Int) : det3 a b c 6 11 =
  -2*a^4*b-5*a^4*c^2+11*a^3*b^2*c+12*a^3*b*c^3-3*a^3*c^5
  +2*a^2*b^4-20*a^2*b^3*c^2-3*a^2*b^2*c^4+3*a^2*b*c^6
  +11*a*b^4*c^3-4*a*b^3*c^5+b^7-3*b^6*c^2+b^5*c^4 := by
  simp [det3, yy, zz, rem3]
  grind

theorem det811 (a b c : Int) : det3 a b c 8 11 =
  -a^5*c-3*a^4*b^2+6*a^4*b*c^2+4*a^4*c^4
  +8*a^3*b^3*c-14*a^3*b^2*c^3-4*a^3*b*c^5
  -5*a^2*b^5+10*a^2*b^3*c^4+5*a*b^6*c-6*a*b^5*c^3-b^8+b^7*c^2 := by
  simp [det3, yy, zz, rem3]
  grind

theorem theta_identity (a b c V W : Int) :
  W*(-2*V*W*b+W^2*(b*c-a))-V*(V^2-2*V*W*c+W^2*(c^2-b)) =
  W^3*(b*c-a)-V*W^2*b-V*(V-W*c)^2 := by grind

#print axioms u1_y
#print axioms u1_z
#print axioms u2_y
#print axioms u2_z
#print axioms det68
#print axioms det611
#print axioms det811
#print axioms theta_identity
