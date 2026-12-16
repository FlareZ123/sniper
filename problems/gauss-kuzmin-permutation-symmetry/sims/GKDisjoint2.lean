import Lean

namespace GKDisjoint2

def den (a b c d : Int) : Int :=
  let q := a*b*c*d + a*b + a*d + c*d + 1
  (q + b*c*d + b + d) * (q + a*b*c + a + c)
def opp (a b c d : Int) : Int := den a b c d - den b a d c
def cross (a b c d : Int) : Int := den a b c d - den b d a c

-- Coefficient tables in b for fixed a=k.
def oA (k c d : Int) : Int :=
  c*c*d*d*k+c*c*d*k*k-c*c*d*k-c*c-c*d*d*k*k+c*k*k-c*k-c-d*k*k
def oB (k c d : Int) : Int :=
  -c*c*d*d*k*k+c*c*d*d-c*c*d-c*c+c*d*d*k*k-2*c+d*k*k
def oC (k c d : Int) : Int := -d*k*(c*c*d-c*d-d*k-d-k-2)
def xA (k c d : Int) : Int :=
  c*c*d*d*k+c*c*d*k*k-c*c*d*k-c*c-c*d*d*k*k-2*c*d*d*k+
    2*c*d*k*k-2*c*d+c*k*k+c*k-c-d*d*k-d*d-d+k*k+k
def xB (k c d : Int) : Int :=
  -c*c*d*d*k*k+2*c*c*d*d*k+c*c*d*d-2*c*c*d*k*k+c*c*d-
    2*c*c*k-c*c+c*d*d*k*k-2*c-d*d*k-d*d+2*d*k*k-3*d+k*k+3*k
def xC (k c d : Int) : Int :=
  c*c*d*d-c*c*d*k*k+c*c*d-c*c*k*k-c*c*k+2*c*d*d*k+c*d*d-
    c*d*k*k+3*c*d-c*k*k-3*c*k+d*d*k*k+d*d*k+d*k*k+2*d*k

theorem opp_table (k b c d : Int) :
  opp k b c d = oA k c d*b*b+oB k c d*b+oC k c d := by
  unfold opp den oA oB oC; grind

theorem cross_table (k b c d : Int) :
  cross k b c d = xA k c d*b*b+xB k c d*b+xC k c d := by
  unfold cross den xA xB xC; grind

def discriminant (A B C : Int) : Int := B*B-4*A*C

theorem opp_disc_at_c0 (k d : Int) :
  discriminant (oA k 0 d) (oB k 0 d) (oC k 0 d) =
    d*d*k*k*k*(4*d*k+4*d+5*k+8) := by
  unfold discriminant oA oB oC; grind

-- Quartic coefficients for the crossed-cut discriminant at c=0.
def U (k : Int) := (4*k+1)*(k+1)^2
def V (k : Int) := 12*k*k+18*k+6
def W (k : Int) := -10*k^3-20*k*k+2*k+9
def Z (k : Int) := -14*k*k-18*k
def Y (k : Int) := k*k*(k+3)^2

theorem cross_disc_at_c0 (k d : Int) :
  discriminant (xA k 0 d) (xB k 0 d) (xC k 0 d) =
    U k*d^4+V k*d^3+W k*d*d+Z k*d+Y k := by
  unfold discriminant xA xB xC U V W Z Y; grind

-- A square quartic must satisfy this coefficient identity, even over C.
theorem square_quartic_criterion (a b c : Int) :
  8*(a*a)^2*(2*b*c)-4*(a*a)*(2*a*b)*(b*b+2*a*c)+(2*a*b)^3 = 0 := by grind

theorem cross_quartic_obstruction (k : Int) :
  8*(U k)^2*Z k-4*U k*V k*W k+(V k)^3 =
    32*k*(k+1)^5*(4*k*k+k-6) := by
  unfold U V W Z; grind

-- The degree-two resultant formula and specializations.
def res (u2 u1 u0 w2 w1 w0 : Int) : Int :=
  (u2*w0-u0*w2)^2-(u2*w1-u1*w2)*(u1*w0-u0*w1)

theorem opp_A_at_dm1 (k c : Int) : oA k c (-1) = -(k-1)^2*c*c-(k+1)*c+k*k := by
  unfold oA; grind
theorem opp_C_at_dm1 (k c : Int) : oC k c (-1) = -k*c*c+k*c-k := by
  unfold oC; grind
theorem opp_resultant (k : Int) :
  res (-(k-1)^2) (-(k+1)) (k*k) (-k) k (-k) =
    3*k*k*(k*k*(k-1)^2+k*k-k+1) := by
  unfold res; grind

theorem opp_A_at_c0 (k d : Int) : oA k 0 d = -d*k*k := by unfold oA; grind
theorem opp_A_at_d0 (k c : Int) : oA k c 0 = -c*c+(k*k-k-1)*c := by unfold oA; grind

theorem cross_A_at_d0 (k c : Int) : xA k c 0 = -c*c+(k*k+k-1)*c+k*k+k := by
  unfold xA; grind
theorem cross_C_at_d0 (k c : Int) : xC k c 0 = -(k*k+k)*c*c-(k*k+3*k)*c := by
  unfold xC; grind
theorem cross_resultant_c (k : Int) :
  res (-1) (k*k+k-1) (k*k+k) (-(k*k+k)) (-(k*k+3*k)) 0 =
    -2*k^3*(k+1)*(k^3+2*k*k+2*k+3) := by
  unfold res; grind

theorem cross_A_at_c0 (k d : Int) : xA k 0 d = -(k+1)*d*d-d+k*k+k := by
  unfold xA; grind
theorem cross_C_at_c0 (k d : Int) : xC k 0 d = k*(k+1)*d*d+k*(k+2)*d := by
  unfold xC; grind
theorem cross_resultant_d (k : Int) :
  res (-(k+1)) (-1) (k*k+k) (k*(k+1)) (k*(k+2)) 0 =
    k^3*(k+1)^3*(k*k-2) := by unfold res; grind

-- Twice the x^2 coefficient of a quadratic is the central second difference.
def coeff2 (g : Int → Int) : Int := g 1 + g (-1) - 2*g 0
def coeff22 (g : Int → Int → Int) : Int := coeff2 (fun x => coeff2 (g x))

theorem opp_fix_ab (a b : Int) :
  coeff22 (fun c d => opp a b c d) = -4*(a-b)*(a*b+1) := by
  unfold coeff22 coeff2 opp den; grind
theorem opp_fix_ac (a c : Int) :
  coeff22 (fun b d => opp a b c d) = -4*a*c*(a-c) := by
  unfold coeff22 coeff2 opp den; grind
theorem opp_fix_ad (a d : Int) :
  coeff22 (fun b c => opp a b c d) = 4*(a*d*(a+d-1)-1) := by
  unfold coeff22 coeff2 opp den; grind
theorem cross_fix_ab (a b : Int) :
  coeff22 (fun c d => cross a b c d) = 4*(a*b*(b-a+2)+b+1) := by
  unfold coeff22 coeff2 cross den; grind
theorem cross_fix_ac (a c : Int) :
  coeff22 (fun b d => cross a b c d) = 4*(a*c*(c-a-2)-a-1) := by
  unfold coeff22 coeff2 cross den; grind
theorem cross_fix_ad (a d : Int) :
  coeff22 (fun b c => cross a b c d) = 4*(a*d*(a+d-1)-1) := by
  unfold coeff22 coeff2 cross den; grind

-- Endpoint continuant coefficients have a Bezout identity, hence content one.
theorem endpoint_bezout (b c d : Int) :
  -c*(b*c*d+b+d)+(b*c+1)*(c*d+1) = 1 := by grind

-- q differences for the final coordinate-line exclusion.
def q (a b c d : Int) := a*b*c*d+a*b+a*d+c*d+1

theorem opp_qdiff (a b c d : Int) : q a b c d-q b a d c = a*d-b*c := by
  unfold q; grind
theorem cross_qdiff (a b c d : Int) : q a b c d-q b d a c = a*d-b*c+(a-d)*(b-c) := by
  unfold q; grind

theorem cross_axis_b (a c d : Int) (h1 : a=d+c) (h2 : a*d=c*c) :
  (2*d+c)^2=5*c*c := by
  rw [h1] at h2
  grind

theorem cross_axis_c (a b d : Int) (h1 : d=a+b) (h2 : a*d=b*b) :
  (2*a+b)^2=5*b*b := by
  rw [h1] at h2
  grind

theorem cross_axis_d (a b c : Int) (h1 : b=a+c) (h2 : a*(b-c)=b*c) :
  (2*a-c)^2=5*c*c := by
  rw [h1] at h2
  grind

-- Completing squares reduces a non-parabolic conic to a quadratic norm equation.
theorem conic_norm (a b c d e f x y : Int)
    (h : a*x*x+b*x*y+c*y*y+d*x+e*y+f=0) :
  let delta := b*b-4*a*c
  let l := 2*b*d-4*a*e
  let m := d*d-4*a*f
  (2*delta*y+l)^2-delta*(2*(2*a*x+b*y+d))^2 = l*l-4*delta*m := by
  dsimp
  have t : (2*(b*b-4*a*c)*y+(2*b*d-4*a*e))^2-
    (b*b-4*a*c)*(2*(2*a*x+b*y+d))^2-
    ((2*b*d-4*a*e)^2-4*(b*b-4*a*c)*(d*d-4*a*f)) =
    -16*a*(b*b-4*a*c)*(a*x*x+b*x*y+c*y*y+d*x+e*y+f) := by grind
  rw [h] at t
  grind

#print axioms opp_table
#print axioms cross_table
#print axioms opp_disc_at_c0
#print axioms cross_disc_at_c0
#print axioms square_quartic_criterion
#print axioms cross_quartic_obstruction
#print axioms opp_A_at_dm1
#print axioms opp_C_at_dm1
#print axioms opp_resultant
#print axioms opp_A_at_c0
#print axioms opp_A_at_d0
#print axioms cross_A_at_d0
#print axioms cross_C_at_d0
#print axioms cross_resultant_c
#print axioms cross_A_at_c0
#print axioms cross_C_at_c0
#print axioms cross_resultant_d
#print axioms opp_fix_ab
#print axioms opp_fix_ac
#print axioms opp_fix_ad
#print axioms cross_fix_ab
#print axioms cross_fix_ac
#print axioms cross_fix_ad
#print axioms endpoint_bezout
#print axioms opp_qdiff
#print axioms cross_qdiff
#print axioms cross_axis_b
#print axioms cross_axis_c
#print axioms cross_axis_d
#print axioms conic_norm
end GKDisjoint2
