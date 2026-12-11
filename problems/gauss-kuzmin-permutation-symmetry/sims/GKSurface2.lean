import Lean

namespace GKSurface2

def den (a b c d : Int) : Int :=
  let q := a*b*c*d + a*b + a*d + c*d + 1
  (q + b*c*d + b + d) * (q + a*b*c + a + c)
def cyc (a b c d : Int) : Int := den a b c d - den a c d b

-- The coefficient table in (a,c), ordered by decreasing powers.
theorem table (a b c d : Int) :
  cyc a b c d =
    a*a*c*c*(b*b*d-b*d*d-2*b*d-d-1) +
    a*a*c*(b*b+2*b*d*d-2*b-1) + a*a*d*(2*b+d+1) +
    a*c*c*(b*b*d+b*d*d-d-1) +
    a*c*(-2*b*b*d*d+b*b+2*d*d-3) - a*d*(2*b*b-d-3) +
    c*c*d*(b+1)*(d+1) + c*(-b*b*d*d-b*d*d+b+d*d+2*d) -
    b*d*(b*d+b+d+3) := by
  unfold cyc den
  grind

theorem gap_zero (a c h : Int) :
  cyc a h c 0 = -c*((c+1+2*h-h*h)*a*a+(c+3-h*h)*a-h) := by
  unfold cyc den
  grind

theorem gap_discriminant (c h : Int) :
  (c+3-h*h)*(c+3-h*h)+4*h*(c+1+2*h-h*h) =
  c*c+(6-2*h*h+4*h)*c+(h*h*h*h-4*h*h*h+2*h*h+4*h+9) := by grind

theorem gap_disc_disc (h : Int) :
  (6-2*h*h+4*h)*(6-2*h*h+4*h)-4*(h*h*h*h-4*h*h*h+2*h*h+4*h+9) =
  -16*h*(h-2) := by grind

-- The discriminant of a quadratic is recovered by its values at 0,1,-1.
def disc (f0 f1 fm1 : Int) : Int :=
  (f1-fm1)*(f1-fm1)-8*f0*(f1+fm1-2*f0)

theorem gap_two_disc (d : Int) :
  disc (cyc 0 (d+2) 2 d) (cyc 1 (d+2) 2 d) (cyc (-1) (d+2) 2 d) =
    4*(d+1)*(16*d^7+112*d^6+280*d^5+256*d^4-87*d^3-291*d^2-48*d+100) := by
  unfold disc cyc den
  grind

theorem gap_two_simple :
  16*(-1 : Int)^7+112*(-1 : Int)^6+280*(-1 : Int)^5+256*(-1 : Int)^4-
    87*(-1 : Int)^3-291*(-1 : Int)^2-48*(-1 : Int)+100 = 16 := by decide

theorem fixed_a_disc (k c : Int) :
  disc (cyc k 0 c 0) (cyc k 1 c 0) (cyc k (-1) c 0) =
    4*c*c*(4*k*k*(k+1)*(k+1)*(c+2)+1) := by
  unfold disc cyc den
  grind

theorem fixed_c_disc (k b : Int) :
  disc (cyc 0 b k 0) (cyc 1 b k 0) (cyc (-1) b k 0) =
    4*k*k*((b*b-2*b-k-1)^2+4*k+8) := by
  unfold disc cyc den
  grind

-- Pure-parameter content exclusions for the fixed-gap slice.
def gapU2 (d h : Int) : Int := d*d*(h-2)+d*(h*h-2*h-1)-1
def gapU1 (d h : Int) : Int :=
  2*d^3+(2*h+1)*d*d+(2*h-2)*d+h*h-2*h-1

theorem gap_content2 (h : Int) :
  9*(-1 : Int) + (2*h+1)*(2*h+1)*(h-2) - 3*(2*h+1)*(h*h-2*h-1) =
    -(h-1)*(2*h*h-3*h-8) := by grind

theorem gap_content1 (h : Int) :
  -2*(2*h+1)^3+3*(2*h+1)^2*(2*h+1)-9*(2*h+1)*(2*h-2)+
    27*(h*h-2*h-1) = (h+2)*(8*h*h-13*h-4) := by grind

-- Top coefficients of the Sylvester resultant from the three minors.
theorem fixed_a_resultant_lc (k : Int) :
  1-(2*k+1)*(-(2*k+1)*(k*k+k-1)) = k*(k+1)*(2*k-1)*(2*k+3) := by grind

theorem fixed_c_resultant_lc (k : Int) :
  (k+1)^2-(-k*(k-2)*(k+1))*(-k^4+k^3+k*k+k+1) =
    -(k+1)*(k^3-k*k-1)*(k^3-2*k*k-k+1) := by grind

#print axioms table
#print axioms gap_zero
#print axioms gap_discriminant
#print axioms gap_disc_disc
#print axioms gap_two_disc
#print axioms gap_two_simple
#print axioms fixed_a_disc
#print axioms fixed_c_disc
#print axioms gap_content2
#print axioms gap_content1
#print axioms fixed_a_resultant_lc
#print axioms fixed_c_resultant_lc

-- Opposite-cut and crossed-disjoint slices, needed for the global bound.
def opp (a b c d : Int) : Int := den a b c d - den b a d c
def cross (a b c d : Int) : Int := den a b c d - den b d a c

theorem opp_disc (b c : Int) :
  disc (opp 0 b c 0) (opp 1 b c 0) (opp (-1) b c 0) =
    4*b^3*c*c*(4*b*c+5*b+4*c+8) := by
  unfold disc opp den
  grind

theorem cross_disc (b : Int) :
  disc (cross 0 b 0 (-1)) (cross 1 b 0 (-1)) (cross (-1) b 0 (-1)) =
    4*(-8*b^3+12*b*b-4*b+1) := by
  unfold disc cross den
  grind

theorem opp_bzero (a c d : Int) :
  opp a 0 c d = a*d*(a*d+a-c*c*d+c*d+d+2) := by
  unfold opp den
  grind

theorem opp_ab2 (c d : Int) :
  (opp 1 1 c d + opp (-1) 1 c d - 2*opp 0 1 c d) +
  (opp 1 (-1) c d + opp (-1) (-1) c d - 2*opp 0 (-1) c d) -
  2*(opp 1 0 c d + opp (-1) 0 c d - 2*opp 0 0 c d) =
    4*(c-d)*(c*d+1) := by
  unfold opp den
  grind

theorem cross_bzero (a c d : Int) :
  cross a 0 c d = -(d+1)*(c*c+c-d)*a*a +
    (-c*c+2*c*d*d-3*c+d*d+2*d)*a + c*d*(c*d+c+d+3) := by
  unfold cross den
  grind

theorem opp_resultant_probe (a b : Int) :
  opp a b 1 2 = (-3*b*b+2*b+6)*a*a +
    (opp 1 b 1 2-(-3*b*b+2*b+6)-(-b*(2*b+1)))*a - b*(2*b+1) := by
  unfold opp den
  grind

theorem cross_resultant_probe (a b : Int) :
  cross a b 1 1 = (4*b*b+b-2)*a*a +
    (cross 1 b 1 1-(4*b*b+b-2)+(2*b+3)*(3*b-2))*a - (2*b+3)*(3*b-2) := by
  unfold cross den
  grind

def res (u2 u1 u0 w2 w1 w0 : Int) : Int :=
  (u2*w0-u0*w2)^2-(u2*w1-u1*w2)*(u1*w0-u0*w1)
theorem opp_res_nonzero : res (-3) 2 6 (-2) (-1) 0 = 102 := by decide
theorem cross_res_nonzero : res 4 1 (-2) (-6) (-5) 6 = 88 := by decide

#print axioms opp_disc
#print axioms cross_disc
#print axioms opp_bzero
#print axioms opp_ab2
#print axioms cross_bzero
#print axioms opp_resultant_probe
#print axioms cross_resultant_probe
#print axioms opp_res_nonzero
#print axioms cross_res_nonzero
end GKSurface2
