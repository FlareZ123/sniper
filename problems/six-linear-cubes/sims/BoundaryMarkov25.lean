import Std

namespace BoundaryMarkov25

abbrev F3 := Fin 3

def norm4 (a b c d : F3) := a*a+b*b+c*c+d*d
def e3 (a b c d : F3) := a*b*c+a*b*d+a*c*d+b*c*d

def norm3 (p q w : F3) := p*p+q*q+w*w

theorem markov_zero : forall p q w : F3,
    norm3 p q w + p*q*w = 0 -> p = 0 /\ q = 0 /\ w = 0 := by decide

theorem two_squares : forall p q : F3,
    p*p+q*q=0 -> p=0 /\ q=0 := by decide

theorem norm_product : forall a b c d : F3, a+b+c+d=0 ->
    norm4 a b c d = norm3 (a+b) (a+c) (b+c) /\
    e3 a b c d = -(a+b)*(a+c)*(b+c) := by decide

theorem transform_injective : forall a b c d : F3,
    a+b+c+d=0 -> a+b=0 -> a+c=0 -> b+c=0 ->
    a=0 /\ b=0 /\ c=0 /\ d=0 := by decide

theorem dot_transform : forall a b c d e f g h : F3,
    a+b+c+d=0 -> e+f+g+h=0 ->
    a*e+b*f+c*g+d*h=(a+b)*(e+f)+(a+c)*(e+g)+(b+c)*(f+g) := by decide

theorem weighted_transform : forall a b c d e f g h : F3,
    a+b+c+d=0 -> e+f+g+h=0 ->
    e*a*a+f*b*b+g*c*c+h*d*d =
      -((e+f)*(a+c)*(b+c)+(e+g)*(a+b)*(b+c)+(f+g)*(a+b)*(a+c)) := by decide

theorem eliminate (z A H V W N E : F3)
    (hF : E+A*A*H+A*W=0)
    (hQ : 2*A*(V+z*H)+N+z*W=0)
    (hL : z*H=V) : z*E=A*N := by
  -- A fixed, tiny field identity. The coefficientwise polynomial use is
  -- justified by the ring expansion in the manuscript, not by evaluation.
  revert z A H V W N E
  decide

#print axioms markov_zero
#print axioms two_squares
#print axioms norm_product
#print axioms transform_injective
#print axioms dot_transform
#print axioms weighted_transform
#print axioms eliminate

end BoundaryMarkov25
