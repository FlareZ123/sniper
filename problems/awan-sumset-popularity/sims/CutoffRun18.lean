import Std.Tactic
set_option linter.unusedVariables false
namespace CutoffRun18
theorem compressedLow (H e v l s : Int)
    (hH : 0<=H) (he : 7*e=H) (hv : 4*v<=3*H)
    (hl : l<=2*e) (hs : s+v<=H+l) :
    14*(7*v+2*s)<=99*H := by omega
theorem compressedFirst (H e v l s : Int)
    (hH : 0<=H) (he : 7*e=H) (hv : 4*v<=3*H+2*e)
    (hl : l<=2*e) (hs : s+v<=H+l) :
    14*(7*v+2*s)<=99*H := by omega
theorem compressedGoodSecond (H e v l s : Int)
    (hH : 0<=H) (he : 7*e=H) (hl : 0<=l)
    (hv : 4*v+2*l<=3*H+6*e) (hs : s+v<=H+l) :
    14*(7*v+2*s)<=99*H := by omega
theorem compressedBad (H e v l s : Int)
    (hH : 0<=H) (he : 7*e=H) (hl : l<=2*e)
    (hs : l<=s) (hv : v+s<=H+l) :
    14*(2*v+s)<=33*H := by omega
theorem highNonaxis (H e l g : Int)
    (hH : 0<=H) (he : 7*e=H) (hl : l<=g) (hg : 2*g+l<=2*e) :
    14*(2*H+3*l)<=33*H := by omega
theorem highAxisIrred (H e l : Int)
    (he : 7*e=H) (hl : l<=2*e) : 14*(3*H+6*l)<=66*H := by omega
theorem highAxisReducible (H e l : Int)
    (hH : 0<=H) (he : 7*e=H) (hl : l<=2*e) :
    14*(2*H+l)<=33*H := by omega
theorem doubleWedgeSlack (H e v l g b j : Int)
    (he : 7*e=H) (hH : 0<=H) (hv : 3*H<=4*v)
    (hl : 0<=l) (hlg : l<=g) (hg : 2*g+l<=2*e)
    (hb : b<=g) (hj : j<=g+2*l) :
    4*b<=v ∧ 2*j<=v := by omega
theorem nearAxisSlack (H e v l g j : Int)
    (he : 7*e=H) (hH : 0<=H) (hv : 3*H<=4*v)
    (hl : l<=2*e) (hg : 2*g+l<=2*e) (hj : 2*j<=g+2*l) :
    2*l<=v ∧ 2*j<=v := by omega
theorem mixedElimination (u v c0 c1 c2 c3 c4 c5 c6 cZ : Int) :
    v*(c0+c1*v+c3*u+c4*2*u*v+c6*u*u+3*cZ*u*u*v) -
    u*(c2+c3*v+c4*v*v+c5*u+c6*2*u*v+3*cZ*u*v*v) =
    c0*v+c1*v*v-c2*u+c4*u*v*v-c5*u*u-c6*u*u*v := by grind
#print axioms compressedLow
#print axioms compressedFirst
#print axioms compressedGoodSecond
#print axioms compressedBad
#print axioms highNonaxis
#print axioms highAxisIrred
#print axioms highAxisReducible
#print axioms doubleWedgeSlack
#print axioms nearAxisSlack
#print axioms mixedElimination
end CutoffRun18
