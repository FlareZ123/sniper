import Std

/- Algebraic support for the all-initial-block spectrum theorem.
   Spectral measures, root persistence and the implicit-function argument
   remain in the companion mathematical proof. -/
namespace DPVInitial110

structure Params where
  A : Rat
  B : Rat
  C : Rat
  D : Rat
  E : Rat
  deriving Repr

def row1 : Params := ⟨-2, 1/4, -3, 0, 0⟩
def row5 : Params := ⟨31/25, 1767/100000, 521/100, -109077/25000, -1552221/25000000⟩
def row3 : Params := ⟨0, 1, 1, 0, 0⟩

-- Polynomial Wronskian of x, x^3+A*x^2+B, x^5+C*x^4+D*x^2+E.
def W (r : Params) (x : Rat) : Rat :=
  x^6 + 3*(2*r.A+r.C)/8*x^5 + 3*r.A*r.C/8*x^4
    - (10*r.B+r.D)/8*x^3 - 3*r.B*r.C/4*x^2
    + 3*r.E/8*x + (r.A*r.E-r.B*r.D)/8

def wronskian3 (r : Params) (x : Rat) : Rat :=
  let q := x^3+r.A*x^2+r.B
  let q1 := 3*x^2+2*r.A*x
  let q2 := 6*x+2*r.A
  let s := x^5+r.C*x^4+r.D*x^2+r.E
  let s1 := 5*x^4+4*r.C*x^3+2*r.D*x
  let s2 := 20*x^3+12*r.C*x^2+2*r.D
  x*(q1*s2-q2*s1)-(q*s2-q2*s)

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem wronskian_identity (r : Params) (x : Rat) : wronskian3 r x = 16*W r x := by
  simp [wronskian3,W]
  grind

-- The derivative multiplier inverse coefficients, with common t! canceled.
def scaleA (r : Params) (t : Rat) : Rat := r.A*(t+3)/3
def bt (r : Params) (t : Rat) : Rat := r.B*(t+1)*(t+2)*(t+3)/6
def ct (r : Params) (t : Rat) : Rat := r.C*(t+5)/5
def dt (r : Params) (t : Rat) : Rat := r.D*(t+3)*(t+4)*(t+5)/60
def eb (r : Params) (t : Rat) : Rat := (r.E/r.B)*(t+4)*(t+5)/20

def pole (r : Params) (t : Rat) : Rat := ct r t - 2*scaleA r t

def numerator (r : Params) (t : Rat) : Rat :=
  dt r t-bt r t+scaleA r t*(scaleA r t-ct r t)^2+pole r t*eb r t

theorem pole1 (t : Rat) : pole row1 t = (11*t+15)/15 := by
  simp [pole,scaleA,ct,row1]; grind

theorem pole5 (t : Rat) : pole row5 t = (323*t+4095)/1500 := by
  simp [pole,scaleA,ct,row5]; grind

theorem pole3 (t : Rat) : pole row3 t = (t+5)/5 := by
  simp [pole,scaleA,ct,row3]; grind

theorem numerator1 (t : Rat) : numerator row1 t = -(t+3)*(241*t^2+195*t+4050)/5400 := by
  simp [numerator,pole,scaleA,bt,ct,dt,eb,row1]; grind

theorem numerator5 (t : Rat) : numerator row5 t =
    (19824451249*t^3+335103380862*t^2+1662111503415*t+2214529695450)/397575000000 := by
  simp [numerator,pole,scaleA,bt,ct,dt,eb,row5]; grind

theorem numerator3 (t : Rat) : numerator row3 t = -(t+1)*(t+2)*(t+3)/6 := by
  simp [numerator,pole,scaleA,bt,ct,dt,eb,row3]; grind

-- Transversality in E for rows 1 and 5, and D for row 3.
theorem fold_direction (r : Params) (h x : Rat) :
  W {r with E := r.E+h} x - W r x = h*(3*x+r.A)/8 := by
  simp [W]; grind

theorem fold_directionD (r : Params) (h x : Rat) :
  W {r with D := r.D+h} x - W r x = -h*(x^3+r.B)/8 := by
  simp [W]; grind

theorem fold_nonzero : (3*(0:Rat)+row1.A)/8 ≠ 0 ∧
    -(0^3+row3.B)/8 ≠ 0 ∧ (3*(-3/10:Rat)+row5.A)/8 ≠ 0 := by
  simp [row1,row3,row5]; grind

-- Three direct quartic factorizations; root counts are elementary.
def q1 (x : Rat) : Rat := x^4-21/8*x^3+9/4*x^2-5/16*x+9/16
def q3 (x : Rat) : Rat := x^4+3/8*x^3-5/4*x-3/4
def q5 (x : Rat) : Rat := x^4+1827/800*x^3+1203/1250*x^2-1623/6250*x+5859/40000000

theorem factor1 (x : Rat) : W row1 x = x^2*q1 x := by simp [W,row1,q1]; grind
theorem factor3 (x : Rat) : W row3 x = x^2*q3 x := by simp [W,row3,q3]; grind
theorem factor5 (x : Rat) : W row5 x = (x+3/10)^2*q5 x := by simp [W,row5,q5]; grind

theorem q1_squares (x : Rat) : 16*q1 x =
    16*x^2*(x-21/16)^2 + (135/16)*(x-8/27)^2 + 223/27 := by
  simp [q1]; grind

theorem q5_brackets : q5 (-2)>0 ∧ q5 (-3/2)<0 ∧ q5 (-1)<0 ∧
    q5 (-3/4)>0 ∧ q5 0>0 ∧ q5 (1/1000)<0 ∧
    q5 (1/10)<0 ∧ q5 (1/4)>0 ∧ q5 (-3/10)>0 := by
  simp [q5]; grind

theorem q3_at_zero : q3 0 = -3/4 := by simp [q3]; grind


-- Reduced row coefficients of a monic Jacobi sequence, after removing
-- the x and Q3 pivots. These are direct expansions of the recurrence.
def reducedD (u v w z p q r : Rat) : Rat :=
  -p*u+p*w+p*z-q*u-q*v+q*w+q*z-r*v+r*z+u^2*v+u^2*w+u^2*z+u*v^2+u*v*w+u*v*z+v^2*w+v^2*z

def reducedE (u v w z p q r : Rat) : Rat :=
  -p*(-p*v-q*v-r*v+r*z+u*v^2+u*v*w+u*v*z+v^2*w+v^2*z)

theorem inverse_reducedD (u v w z p q r : Rat) :
    let A := -(u+v)
    let B := p*v
    let C := -(u+v+w+z)
    let L := A*v+v^2+p+q
    let V := (v-z)*r
    reducedD u v w z p q r = A^2*(A-C)+(2*A-C)*L-V+B := by
  simp [reducedD]; grind

theorem inverse_reducedE (u v w z p q r : Rat) :
    let A := -(u+v)
    let B := p*v
    let C := -(u+v+w+z)
    let L := A*v+v^2+p+q
    let V := (v-z)*r
    reducedE u v w z p q r = B*(A*(A-C)+L)+p*V := by
  simp [reducedE]; grind

-- Check the coefficient extraction against the literal recurrence, not only
-- the reparametrized formulas.
theorem recurrence_row3 (x u v p q : Rat) :
    let P2 := (x-u)*x-p
    let P3 := (x-v)*P2-q*x
    P3-(u*v-p-q)*x = x^3-(u+v)*x^2+p*v := by
  simp; grind

theorem recurrence_row5 (x u v w z p q r h : Rat) :
    let P2 := (x-u)*x-p
    let P3 := (x-v)*P2-q*x
    let P4 := (x-w)*P3-r*P2
    let P5 := (x-z)*P4-h*P3
    let c3 := -h-p-q-r+u*v+u*w+u*z+v*w+v*z+w*z
    let c1 := h*p+h*q-h*u*v+p*r-p*v*w-p*v*z-p*w*z-q*w*z-r*u*z+u*v*w*z
    P5-c3*(x^3-(u+v)*x^2+p*v)-c1*x =
      x^5-(u+v+w+z)*x^4+reducedD u v w z p q r*x^2+reducedE u v w z p q r := by
  simp [reducedD,reducedE]; grind

-- Exact numerator at the pole of the linear system solving L,V.
theorem inverse_pole_numerator (A B C D EB : Rat) :
    (C-2*A)*(EB-A*(A-C))+D-B-A^2*(A-C)
    = D-B+A*(A-C)^2+(C-2*A)*EB := by grind

#print axioms wronskian_identity
#print axioms pole1
#print axioms pole5
#print axioms pole3
#print axioms numerator1
#print axioms numerator5
#print axioms numerator3
#print axioms fold_direction
#print axioms fold_directionD
#print axioms fold_nonzero
#print axioms factor1
#print axioms factor3
#print axioms factor5
#print axioms q1_squares
#print axioms q5_brackets
#print axioms q3_at_zero
#print axioms inverse_reducedD
#print axioms inverse_reducedE
#print axioms recurrence_row3
#print axioms recurrence_row5
#print axioms inverse_pole_numerator
end DPVInitial110
