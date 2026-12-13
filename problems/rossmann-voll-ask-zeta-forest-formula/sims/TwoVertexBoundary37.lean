import Std

namespace TwoVertexBoundary37

-- h is X^(-1), x,y,z are the three nonempty level weights, and T is the series variable.
def num (h x y z T : Int) : Int :=
  1 + (h*h*z-h*x-h*y-2*h*z)*T +
  (2*h*x*y+h*x*z+h*y*z-x*y)*T^2 - h*h*x*y*z*T^3

-- Multiply the six strict-chain terms by the product of their three common denominators.
def chains (h x y z T : Int) : Int :=
  (1-x*T)*(1-y*T)*(1-z*T) +
  (1-h)*x*T*(1-y*T)*(1-z*T) +
  (1-h)*y*T*(1-x*T)*(1-z*T) +
  (1-h)^2*z*T*(1-x*T)*(1-y*T) +
  (1-h)^2*x*z*T^2*(1-y*T) +
  (1-h)^2*y*z*T^2*(1-x*T)

theorem chain_num (h x y z T : Int) : chains h x y z T = num h x y z T := by
  unfold chains num
  grind

theorem staircase (h x z T : Int) :
  num h x (h*z) z T = (1-h*z*T)^2*(1-h*x*T) := by
  unfold num
  grind

theorem equal_multiplicity (h r U : Int) :
  num h 1 1 r U = (1-U)*(1+(1-2*h-2*h*r+h*h*r)*U+h*h*r*U^2) := by
  unfold num
  grind

-- Difference one: v = X^(-1/2), r = X^(1-m), U = X^(a-1/2) T.
def oddNum (v r U : Int) : Int :=
  1+(-v-v^3-2*v^3*r+v^5*r)*U +
    (-1+2*v^2+v^2*r+v^4*r)*U^2-v^5*r*U^3

theorem odd_main (v r U : Int) :
  oddNum v r U = 1-U^2-v*U + v^2*((-v-2*v*r+v^3*r)*U +
    (2+r+v^2*r)*U^2-v^3*r*U^3) := by
  unfold oddNum
  grind

-- Difference d >= 2: h=X^(-1), w=X^(2-d), r=X^(1-m), U=X^(a-1) T.
def evenNum (h w r U : Int) : Int :=
  1+(-1-h^2*w-2*h^2*w*r+h^3*w*r)*U +
    (-w+2*h*w+h*w*r+h^3*w^2*r)*U^2-h^3*w^2*r*U^3

theorem even_main (h w r U : Int) :
  evenNum h w r U = 1-U-w*U^2 + h*((-h*w-2*h*w*r+h^2*w*r)*U +
    (2*w+w*r+h^2*w^2*r)*U^2-h^2*w^2*r*U^3) := by
  unfold evenNum
  grind

theorem negative_at_one_identity (h w r : Int) :
  evenNum h w r 1 = -w*(1-h)^2*(1-h*r) := by
  unfold evenNum
  grind

#print axioms chain_num
#print axioms staircase
#print axioms equal_multiplicity
#print axioms odd_main
#print axioms even_main
#print axioms negative_at_one_identity

end TwoVertexBoundary37
