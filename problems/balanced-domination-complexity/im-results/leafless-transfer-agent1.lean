import Std

namespace BalancedDominationAgent1

def Ternary (x : Int) : Prop := -1 <= x /\ x <= 1

-- All twelve equations of the fixed leaf replacement, with external label x.
theorem leafless_unique
    (x a b c d e f g h i j k l : Int)
    (h0 : a + g + h + i = 0)
    (h1 : b + h + k + l = 0)
    (h2 : c + k + l + x = 0)
    (h3 : d + j + k = 0)
    (h4 : e + g + i = 0)
    (h5 : f + g + j + l = 0)
    (h6 : g + a + e + f = 0)
    (h7 : h + a + b = 0)
    (h8 : i + a + e = 0)
    (h9 : j + d + f = 0)
    (h10 : k + b + c + d = 0)
    (h11 : l + b + c + f = 0) :
    a = 0 /\ b = x /\ c = -x /\ d = -x /\ e = -x /\
    f = x /\ g = 0 /\ h = -x /\ i = x /\ j = 0 /\ k = x /\ l = -x /\
    a+b+c+d+e+f+g+h+i+j+k+l = -x := by
  omega

-- Exact extension and weight preservation for a seven-edge subdivision.
theorem path_contract
    (a b c d e f g h : Int)
    (h1 : a+b+c=0) (h2 : b+c+d=0) (h3 : c+d+e=0)
    (h4 : d+e+f=0) (h5 : e+f+g=0) (h6 : f+g+h=0) :
    b=h /\ c= -a-h /\ d=a /\ e=h /\ f= -a-h /\ g=a /\
    b+c+d+e+f+g=0 := by omega

theorem path_extension (a h : Int) (ha : Ternary a) (hh : Ternary h)
    (safe : a+h <= 1 /\ -1 <= a+h) :
    Ternary (-a-h) /\ a+h+(-a-h)=0 /\ h+(-a-h)+a=0 /\
    (-a-h)+a+h=0 /\ h+(-a-h)+a+h+(-a-h)+a=0 := by
  unfold Ternary at *
  omega

theorem boolean_domain (x z u : Int) (hx : Ternary x) (hz : Ternary z)
    (hu : Ternary u) (eq : 2*x-z-u=0) :
    (z=0 -> x=0 /\ u=0) /\
    (z=1 -> (x=0 \/ x=1)) /\ (z= -1 -> (x=0 \/ x= -1)) := by
  unfold Ternary at *
  omega

#print axioms leafless_unique
#print axioms path_contract
#print axioms path_extension
#print axioms boolean_domain

end BalancedDominationAgent1
