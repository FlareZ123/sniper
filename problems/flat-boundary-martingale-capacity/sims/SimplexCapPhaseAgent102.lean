import Lean
import Std

namespace SimplexCapPhaseAgent102

-- A rational 4x4 determinant on COLUMN vectors.  The analytic simplex
-- volume and pulling-triangulation statements are proved in the manuscript.
abbrev V4 := Rat × Rat × Rat × Rat

def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def det4 (u v w z : V4) : Rat :=
  u.1 * det3 v.2.1 w.2.1 z.2.1 v.2.2.1 w.2.2.1 z.2.2.1 v.2.2.2 w.2.2.2 z.2.2.2
  - v.1 * det3 u.2.1 w.2.1 z.2.1 u.2.2.1 w.2.2.1 z.2.2.1 u.2.2.2 w.2.2.2 z.2.2.2
  + w.1 * det3 u.2.1 v.2.1 z.2.1 u.2.2.1 v.2.2.1 z.2.2.1 u.2.2.2 v.2.2.2 z.2.2.2
  - z.1 * det3 u.2.1 v.2.1 w.2.1 u.2.2.1 v.2.2.1 w.2.2.1 u.2.2.2 v.2.2.2 w.2.2.2

def e1 : V4 := (1,0,0,0)
def e2 : V4 := (0,1,0,0)
def p13 (a : Rat) : V4 := (1-a,0,a,0)
def p14 (b : Rat) : V4 := (1-b,0,0,b)
def p23 (c : Rat) : V4 := (0,1-c,c,0)
def p24 (d : Rat) : V4 := (0,1-d,0,d)

theorem det_first (c d : Rat) : det4 e1 e2 (p23 c) (p24 d) = c*d := by
  simp [det4, det3, e1, e2, p23, p24]
  grind

theorem det_second (a c d : Rat) : det4 e1 (p13 a) (p23 c) (p24 d) = -(a*(1-c)*d) := by
  simp [det4, det3, e1, p13, p23, p24]
  grind

theorem det_third (a b d : Rat) : det4 e1 (p13 a) (p14 b) (p24 d) = a*b*(1-d) := by
  simp [det4, det3, e1, p13, p14, p24]
  grind

def w1 (c d : Rat) : Rat := c*d
def w2 (a c d : Rat) : Rat := a*(1-c)*d
def w3 (a b d : Rat) : Rat := a*b*(1-d)
def mass (a b c d : Rat) : Rat := w1 c d + w2 a c d + w3 a b d

-- Four times the unnormalized first moments of the cap.
def moment1 (a b c d : Rat) : Rat :=
  w1 c d + (2-a)*w2 a c d + (3-a-b)*w3 a b d

def moment2 (a b c d : Rat) : Rat :=
  (3-c-d)*w1 c d + (2-c-d)*w2 a c d + (1-d)*w3 a b d

def moment3 (a b c d : Rat) : Rat :=
  c*w1 c d + (a+c)*w2 a c d + a*w3 a b d

def moment4 (a b c d : Rat) : Rat :=
  d*w1 c d + d*w2 a c d + (b+d)*w3 a b d

theorem moment_sum (a b c d : Rat) :
  moment1 a b c d + moment2 a b c d + moment3 a b c d + moment4 a b c d
    = 4*mass a b c d := by
  simp [moment1, moment2, moment3, moment4, mass, w1, w2, w3]
  grind

-- Equalities in the manuscript are homogeneous, avoiding division in the
-- root certificate.  This exact mixed four-dimensional example has q*=1/2.
def ea : Rat := 1/2
def eb : Rat := 4/9
def ec : Rat := 5/9
def ed : Rat := 1/2

theorem example_odds :
  ea*ed*(1-eb)*(1-ec) = eb*ec*(1-ea)*(1-ed) := by
  simp [ea, eb, ec, ed]
  <;> grind

theorem example_mass : mass ea eb ec ed = 1/2 := by
  simp [ea, eb, ec, ed, mass, w1, w2, w3]
  <;> grind

theorem example_moments :
  (moment1 ea eb ec ed, moment2 ea eb ec ed,
    moment3 ea eb ec ed, moment4 ea eb ec ed)
  = (4*mass ea eb ec ed * (218/648),
     4*mass ea eb ec ed * (227/648),
     4*mass ea eb ec ed * (106/648),
     4*mass ea eb ec ed * (97/648)) := by
  simp [ea, eb, ec, ed, mass, moment1, moment2, moment3, moment4, w1, w2, w3]
  <;> grind

theorem example_phase_thresholds :
  (648 : Rat)/(4*300) > 1/2 ∧
  (648 : Rat)/(4*324) = 1/2 ∧
  (648 : Rat)/(4*400) < 1/2 := by
  grind

theorem example_norm_gram :
  let S : Rat := 648
  let Q : Rat := 218^2+227^2+106^2+97^2
  let rho (A : Rat) := (A^2-Q)/(S^2-Q)
  (-1/3 < rho 300 ∧ rho 300 < 1) ∧
  (-1/3 < rho 324 ∧ rho 324 < 1) ∧
  (-1/3 < rho 400 ∧ rho 400 < 1) := by
  grind

-- Beta(2,2) tail mass and first moment: polynomial integration gives the
-- left-hand expressions; factorization yields a quadratic conditional mean.
theorem beta22_tail (h : Rat) :
  1-3*h^2+2*h^3 = (1-h)^2*(1+2*h) := by grind

theorem beta22_moment (h : Rat) :
  (1:Rat)/2-2*h^3+3*h^4/2 = (1-h)^2*(1+2*h+3*h^2)/2 := by grind

theorem beta22_equation (h r : Rat) :
  (1-h)^2*(1+2*h+3*h^2)-2*r*((1-h)^2*(1+2*h)) =
  (1-h)^2*(3*h^2+(2-4*r)*h+1-2*r) := by grind

#print axioms det_first
#print axioms det_second
#print axioms det_third
#print axioms moment_sum
#print axioms example_odds
#print axioms example_mass
#print axioms example_moments
#print axioms example_phase_thresholds
#print axioms example_norm_gram
#print axioms beta22_tail
#print axioms beta22_moment
#print axioms beta22_equation

end SimplexCapPhaseAgent102
