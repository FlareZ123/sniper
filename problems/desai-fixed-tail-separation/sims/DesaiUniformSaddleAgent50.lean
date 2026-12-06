import Lean

/-! Polynomial coefficient identities for the uniform saddle expansion. The
analytic concentration and error estimates are proved in the manuscript. -/

def K (l : Rat) : Rat := 2*l/3
def H (e l : Rat) : Rat := e+1+2*K l
def w2 (l m : Rat) : Rat := m+l^2
def w3 (l m n : Rat) : Rat := n+3*l*m+l^3
def J (l m n : Rat) : Rat :=
  4*(K l)^3/3+2*(K l)^2/3-8*K l*w2 l m/9-2*K l/3-8*w2 l m/27+16*w3 l m n/81

def slope (e j l : Rat) : Rat := (3*j-e-2-2*K l)/4
def correction (e j l m n : Rat) : Rat :=
  2*((-3*l/4+m/2)*(16*l/81+4*(e-3*j)/27+20/27)
     +(27*l/8-9*m/2+3*n/4)*16/243)
def second (e j l m n : Rat) : Rat :=
  -(e+4-j)*(3*j-e-2-2*K l)/8-correction e j l m n/2

def A2 (e l m n : Rat) : Rat :=
  -(2*second e 0 l m n+second e 1 l m n+2*slope e 0 l*slope e 1 l)

theorem left_coefficient (e l m n : Rat) :
  4*A2 e l m n =
  3*H e l*(-2*(K l)^2/3-K l-2*(e+4)/3+8*w2 l m/27+5/6) + 3*J l m n := by
  unfold A2 second correction slope H J K w2 w3
  grind

def q (e j k : Rat) : Rat := j*(3*j-2*e-7-4*k)/4

theorem right_coefficient (e k : Rat) :
  (8*q e e k+q e (e+3) k)/9 = e^2/4-17*e/12+1/6-k*e-k/3 := by
  unfold q
  grind

theorem center_polynomial (e l m : Rat) :
  (-2*(K l)^2/3-K l-2*(e+4)/3+8*w2 l m/27+5/6)
     -(e^2/4-17*e/12+1/6-K l*e-K l/3)
   = -e^2/4+(K l+3/4)*e+8*(w2 l m/9+K l/2-(K l)^2/4)/3-2*K l-2 := by
  unfold K w2
  grind

theorem saddle_limit_bias :
  ((-9 : Rat) + (10935/128)/(243/32))/3 = 3/4 := by grind

#print axioms left_coefficient
#print axioms right_coefficient
#print axioms center_polynomial
#print axioms saddle_limit_bias
