import Std

/-! Exact arithmetic and finite-field certificate for the four-piece
noncentral power gap. Analytic approximation uses Schmidt's theorem in prose.
The six-coordinate tuples below represent polynomials in F_19[X]/(f). -/
namespace SmallDefect115

theorem right_deviation (n x w : Int) (h : 13*w=4*x-n) :
    13*(4*(n-w)*(3*n-x)-2*(2*n-x)*(2*n-x)-3*n*n) = -5*(2*x*x-5*n*n) := by
  have h' : (13*w)*(3*n-x)=(4*x-n)*(3*n-x) := by rw [h]
  grind

theorem left_square (n x w : Int) :
    (n+w)*(n+w+2*(2*n-x))=(3*n-x+w)*(3*n-x+w)-(2*n-x)*(2*n-x) := by
  grind

theorem cubic_residual (n x t k a b : Int)
    (hB : 4*t*k=3*n*n+b)
    (hA : 4*(3*n-x)*(k+n-t)+2*t*t=8*n*n+a+b) :
    2*t*t*t-4*(3*n-x)*t*t+(4*(3*n-x)*n-8*n*n)*t+3*(3*n-x)*n*n =
      (a+b)*t-(3*n-x)*b := by
  have hb : (3*n-x)*(4*t*k)=(3*n-x)*(3*n*n+b) := by rw [hB]
  have ha : t*(4*(3*n-x)*(k+n-t)+2*t*t)=t*(8*n*n+a+b) := by rw [hA]
  grind

def AA (u : Int) : Int := 2*u^3-12*u^2+4*u+9
def BB (u : Int) : Int := 4*u^2-4*u-3

theorem norm_polynomial (u : Int) :
    2*AA u*AA u-5*BB u*BB u =
    8*u^6-96*u^5+240*u^4+40*u^3-360*u^2+24*u+117 := by
  unfold AA BB
  grind

-- Norm in Q(xi), xi^2=5/2. For the left and right squared slopes,
-- a+b*xi is a square in this field only if its rational norm is a square.
-- Cross-multiplied rational norm identities.
theorem left_norm : 2*(8:Int)^2-5*(-4)^2=2*24 := by decide

theorem right_norm : (2*(589:Int)^2-5*(-16)^2)*676=2*338^2*2049 := by decide

theorem norm_nonsquares : (4:Int)^2<24 ∧ 24<5^2 ∧ (45:Int)^2<2049 ∧ 2049<46^2 := by decide

-- f(X)=X^6+7X^5-8X^4+5X^3-7X^2+3X-2, the monic reduction
-- of norm_polynomial modulo 19. Its leading coefficient before making
-- monic is 8, a unit modulo 19. Coordinates are low-to-high.
abbrev P := Int × Int × Int × Int × Int × Int

def one : P := (1,0,0,0,0,0)
def X : P := (0,1,0,0,0,0)

def add (p q : P) : P :=
  let (a,b,c,d,e,f) := p
  let (g,h,i,j,k,l) := q
  ((a+g)%19,(b+h)%19,(c+i)%19,(d+j)%19,(e+k)%19,(f+l)%19)

def scale (s : Int) (p : P) : P :=
  let (a,b,c,d,e,f) := p
  ((s*a)%19,(s*b)%19,(s*c)%19,(s*d)%19,(s*e)%19,(s*f)%19)

-- X^6=2-3X+7X^2-5X^3+8X^4-7X^5 mod f.
def mx (p : P) : P :=
  let (a,b,c,d,e,f) := p
  ((2*f)%19,(a-3*f)%19,(b+7*f)%19,(c-5*f)%19,(d+8*f)%19,(e-7*f)%19)

def mul (p q : P) : P :=
  let (a,b,c,d,e,f) := q
  let p1 := mx p
  let p2 := mx p1
  let p3 := mx p2
  let p4 := mx p3
  let p5 := mx p4
  add (add (add (scale a p) (scale b p1)) (add (scale c p2) (scale d p3)))
      (add (scale e p4) (scale f p5))

def pow (p : P) : Nat → P
  | 0 => one
  | n+1 => mul p (pow p n)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def r1 : P := pow X 19
def r2 : P := pow r1 19
def r3 : P := pow r2 19

-- Exact remainders of X^(19^i) modulo f.
theorem frobenius1 : r1 = (14,17,1,4,0,16) := by decide
theorem frobenius2 : r2 = (3,15,1,1,18,4) := by decide
theorem frobenius3 : r3 = (10,8,4,12,12,18) := by decide

-- Bezout certificate modulo f. Every factor of degree 1,2 or 3 divides
-- X^(19^2)-X or X^(19^3)-X. Each is a unit modulo f, hence no such
-- factor exists, so the degree-six f is irreducible over F_19.
def b2 : P := (0,1,11,12,8,1)
def b3 : P := (4,2,10,14,7,17)

theorem unit2 : mul b2 (add r2 (scale (-1) X)) = one := by decide
theorem unit3 : mul b3 (add r3 (scale (-1) X)) = one := by decide

#print axioms right_deviation
#print axioms left_square
#print axioms cubic_residual
#print axioms norm_polynomial
#print axioms left_norm
#print axioms right_norm
#print axioms norm_nonsquares
#print axioms frobenius1
#print axioms frobenius2
#print axioms frobenius3
#print axioms unit2
#print axioms unit3
end SmallDefect115
