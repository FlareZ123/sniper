import Std

namespace HierarchicalSkew59

def f (a b c d x : Rat) : Rat := a+b*x+c*x*x+d*x*x*x

theorem shift_interp (a b c d u : Rat) :
  2*(1-u*u)*f a b c d (-u) =
  2*f a b c d 0-u*(1+u)*f a b c d (1-u)+
    u*(1-u)*f a b c d (-1-u)+2*u*(1-u*u)*d := by
  unfold f
  grind

theorem reference_interp (a b c d r : Rat) :
  2*f a b c d r = 2*(1-r*r)*f a b c d 0+
    (r*r+r)*f a b c d 1+(r*r-r)*f a b c d (-1)+2*(r*r*r-r)*d := by
  unfold f
  grind

theorem reference_norm (r : Rat) :
  4-(4*(1-r*r)*(1-r*r)+(r*r+r)*(r*r+r)+(r*r-r)*(r*r-r)+
    4*(r*r*r-r)*(r*r*r-r)) = 2*r*r*(1-r*r)*(1+2*r*r) := by grind

def bound (u c d : Rat) : Rat :=
  1/(c*(1-u*u)*(1-u*u))+u*u/(2*(1-u)*(1-u))+
  u*u/(2*(1+u)*(1+u))+u*u/d

def extra (coeffs : List Rat) (x : Rat) : Rat :=
  x*(coeffs.foldr (fun n p => n+x*p) 0)

def e6 : Rat := extra [15,20,15,6,1] (1/256)
def e14 : Rat := extra [91,364,1001,2002,3003,3432,3003,2002,1001,364,91,14,1] (1/10000)

theorem general7 :
  (2*64*(1/256 : Rat) <= 1) ∧
  (7+e6+64*6*(1/256 : Rat) <= 9) ∧
  (64*e6 <= 16-7-e6) ∧
  (9*bound (1/4) 64 16 < 1) := by decide +kernel

theorem general15 :
  (2*64*(1/10000 : Rat) <= 1) ∧
  (15+e14+64*14*(1/10000 : Rat) <= 16) ∧
  (64*e14 <= 16-15-e14) ∧
  (16*bound (1/10) 64 64 < 1) := by decide +kernel

def diagonalW : Rat := 7+12*(3/10 : Rat)^4+8*(3/10 : Rat)^8

theorem diagonal :
  diagonalW < 71/10 ∧ 60*(3/10 : Rat)^4 <= 1/2 ∧
  64*(diagonalW-7) < 16-diagonalW ∧
  (71/10 : Rat)*bound (3/10) 60 64 < 1 := by decide +kernel

theorem diagonal_margin :
  1-(71/10 : Rat)*bound (3/10) 60 64 = 9578123/1589952000 := by decide +kernel

#print axioms shift_interp
#print axioms reference_interp
#print axioms reference_norm
#print axioms general7
#print axioms general15
#print axioms diagonal
#print axioms diagonal_margin
end HierarchicalSkew59
