import Std

namespace DistanceInverseMin62
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det4 (a b c d e f g h i j k l m n o p : Int) : Int :=
  a*det3 f g h j k l n o p-b*det3 e g h i k l m o p+
  c*det3 e f h i j l m n p-d*det3 e f g i j k m n o

def e2 (a b c d : Int) : Int := a*b+a*d-2*a-2*b*c-2*b+c*d-2*c-2*d+1

def distPoly (a b c d x : Int) : Int :=
  x^4+(-2*a-b-2*c-d+2)*x^3+e2 a b c d*x^2+
  (2*a*b*c+a*b+a*d+b*c*d-2*b*c-b+c*d-d)*x-(a-1)*b*c*d

/-- The arithmetic content of the four-block distance inverse. -/
theorem inverse_invariants (a b c d L H h T u v : Int)
    (hL : L=2*a+d) (hH : H=b+2*c) (hh : h=b*c)
    (hT : T=(a-1)*d) (hu : u=4*a-L-2) (hv : v=4*c-H) :
    u^2=(L-2)^2-8*T ∧ v^2=H^2-8*h ∧
    u*v=H*(L+2)-4*(e2 a b c d-T+2*h+2*H+L-1) := by
  unfold e2
  grind (splits := 0)

/-- Equality of trace, constant term, second coefficient and evaluation at -1
    fixes a monic quartic. -/
theorem quartic_four_data (A B C D C' D' : Int)
    (hD : D=D') (hEval : 1-A+B-C+D=1-A+B-C'+D') (x : Int) :
    x^4+A*x^3+B*x^2+C*x+D=x^4+A*x^3+B*x^2+C'*x+D' := by grind

/-- Opposite sign pair in the inverse gives a quotient-cospectral involution.
    Here the old b and d are even: b=2*B and d=2*D. -/
theorem distance_involution (a B c D x : Int) :
    distPoly a (2*B) c (2*D) x = distPoly (D+1) (2*c) B (2*a-2) x := by
  unfold distPoly e2
  grind (splits := 0)

theorem involution_twins (a B c D : Int) (h : B+D=a+c-1) :
    a+c-2=(D+1)+B-2 ∧
    2*B+2*D-2=2*c+(2*a-2)-2 := by omega

/-- E_min+I quotient for a genuine four-block graph. -/
def minChar (a b c d x : Int) : Int :=
  det4 (x-(2*a-1)) 0 (-2*c) (-d)
       0 (x-1) (-2*c) (-d)
       (-2*a) (-2*b) (x-(2*c-1)) (-d)
       (-a) (-b) (-c) (x-d)

def minPoly (a b c d x : Int) : Int :=
  x^4+(-2*a-2*c-d+1)*x^3+(a*d-4*b*c-b*d+c*d-d-1)*x^2+
  (8*a*b*c+2*a*b*d+2*a+2*b*c*d-4*b*c-2*b*d+2*c+d-1)*x-
  4*a*b*c*d+2*a*b*d-a*d+2*b*c*d-b*d-c*d+d

theorem min_char (a b c d x : Int) : minChar a b c d x=minPoly a b c d x := by
  unfold minChar det4 det3 minPoly
  grind (splits := 0)

theorem min_eval_one (a b c d : Int) :
    minChar a b c d 1 = -4*b*(a-1)*(c*d-2*c-d) := by
  rw [min_char]
  unfold minPoly
  grind (splits := 0)

theorem min_family (a b x : Int) (hb : 12*b=(a+4)*(a+1)) :
    minChar a b 2 4 x=(x-1)*(x-(2*a+7))*(x-a)*(x+a+1) := by
  rw [min_char]
  unfold minPoly
  grind (splits := 0)

theorem min_family_explicit (n x : Int) :
    minChar (12*n+8) ((n+1)*(12*n+9)) 2 4 x =
      (x-1)*(x-(2*(12*n+8)+7))*(x-(12*n+8))*(x+(12*n+8)+1) := by
  apply min_family
  grind

/-- Entrywise rank-one identity for the conventional minimum eccentricity.
    The graph is connected, diameter two, final vertices universal and
    all prefix vertices nonuniversal.  `core` denotes prefix membership. -/
def minEntry (same coreI coreJ edge : Bool) : Int :=
  if same then 0 else if coreI && coreJ then (if edge then 0 else 2) else 1

def seidelEntry (same edge : Bool) : Int := if same then 0 else if edge then -1 else 1

def baseEntry (same coreI coreJ edge : Bool) : Int :=
  if coreI && coreJ then seidelEntry same edge else 0

theorem min_rank_one (same coreI coreJ edge : Bool) :
    minEntry same coreI coreJ edge + (if same then 1 else 0) =
      baseEntry same coreI coreJ edge + 1 := by
  cases same <;> cases coreI <;> cases coreJ <;> cases edge <;> decide

/-- Norm and inverse step for the negative Pell equation. -/
theorem pell_step (y u : Int) : (26*y+135*u)^2-27*(5*y+26*u)^2=y^2-27*u^2 := by grind

theorem pell_back (y u : Int) : (26*y-135*u)^2-27*(26*u-5*y)^2=y^2-27*u^2 := by grind

theorem pell_inverse (y u : Int) :
    26*(26*y-135*u)+135*(26*u-5*y)=y ∧
    5*(26*y-135*u)+26*(26*u-5*y)=u := by omega

theorem pell_mod4 (y u : Int) :
    (5*(26*y+135*u)+26*(5*y+26*u))%4=(-u)%4 := by omega

/-- An elementary descent for y^2-27u^2=-2. -/
theorem square_order (x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : x^2 < y^2) : x < y := by
  apply Classical.byContradiction
  intro hbad
  have hxy : 0 ≤ x-y := by omega
  have hsum : 0 ≤ x+y := by omega
  have hprod := Int.mul_nonneg hxy hsum
  grind

theorem pell_descent (y u : Int) (hy : 0 < y) (hu : 8 ≤ u)
    (h : y^2-27*u^2 = -2) :
    0 < 26*y-135*u ∧ 0 < 26*u-5*y ∧ 26*u-5*y < u := by
  have hu2 : 64 ≤ u^2 := by
    have hp := Int.mul_nonneg (show 0 ≤ u-8 by omega) (show 0 ≤ u+8 by omega)
    grind
  have h1 : (135*u)^2 < (26*y)^2 := by grind
  have h2 : (5*y)^2 < (26*u)^2 := by grind
  have h3 : (5*u)^2 < y^2 := by grind
  have s1 := square_order (135*u) (26*y) (by omega) (by omega) h1
  have s2 := square_order (5*y) (26*u) (by omega) (by omega) h2
  have s3 := square_order (5*u) y (by omega) (by omega) h3
  omega

#print axioms inverse_invariants
#print axioms quartic_four_data
#print axioms distance_involution
#print axioms involution_twins
#print axioms min_char
#print axioms min_eval_one
#print axioms min_family
#print axioms min_family_explicit
#print axioms min_rank_one
#print axioms pell_step
#print axioms pell_back
#print axioms pell_inverse
#print axioms pell_mod4
#print axioms square_order
#print axioms pell_descent
end DistanceInverseMin62
