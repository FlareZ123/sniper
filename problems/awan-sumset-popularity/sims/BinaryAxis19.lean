import Std.Tactic
set_option linter.unusedVariables false
namespace BinaryAxis19
def disc (a b c d : Int) : Int :=
  b*b*c*c - 4*a*c*c*c - 4*b*b*b*d - 27*a*a*d*d + 18*a*b*c*d
theorem wholeRunDiscriminant : disc 1 4 6 4 = -16 := by decide
theorem halfRunDiscriminant : disc 7 24 24 0 = -55296 := by decide
theorem wholeRunFactors (x y : Int) :
    x*x*x + 4*x*x*y + 6*x*y*y + 4*y*y*y =
      (x+2*y)*(x*x+2*x*y+2*y*y) := by grind
theorem halfRunFactors (x y : Int) :
    7*x*x*x + 24*x*x*y + 24*x*y*y =
      x*(7*x*x+24*x*y+24*y*y) := by grind
theorem prefix1 (n : Int) :
    (n+1)*n - n*(n-1) = 2*n := by grind
theorem prefix2 (n : Int) :
    n*(n+1)*(2*n+1) - (n-1)*n*(2*n-1) = 6*n*n := by grind
theorem prefix3 (n : Int) :
    n*n*(n+1)*(n+1) - n*n*(n-1)*(n-1) = 4*n*n*n := by grind
theorem compressedLow (H e v l s : Int)
    (hH : 0<=H) (he : 6*e=H) (hv : 4*v<=3*H)
    (hl : l<=2*e) (hs : s+v<=H+l) :
    7*v+2*s<=7*H := by omega
theorem compressedFirst (H e v l s : Int)
    (hH : 0<=H) (he : 6*e=H) (hv : 4*v<=3*H+2*e)
    (hl : l<=2*e) (hs : s+v<=H+l) :
    7*v+2*s<=7*H := by omega
theorem compressedGoodSecond (H e v l s : Int)
    (hH : 0<=H) (he : 6*e=H) (hl : 0<=l)
    (hv : 4*v+2*l<=3*H+6*e) (hs : s+v<=H+l) :
    7*v+2*s<=7*H := by omega
theorem compressedBad (H e v l s : Int)
    (hH : 0<=H) (he : 6*e=H) (hl : l<=2*e)
    (hs : l<=s) (hv : v+s<=H+l) :
    3*(2*v+s)<=7*H := by omega
theorem highNonaxis (H e l g : Int)
    (hH : 0<=H) (he : 6*e=H) (hl : l<=g) (hg : 2*g+l<=2*e) :
    3*(2*H+3*l)<=7*H := by omega
theorem highAxisIrred (H e l : Int)
    (hH : 0<=H) (he : 6*e=H) (hl : l<=2*e) :
    3*(3*H+4*l)<=14*H := by omega
theorem highAxisReducible (H e l : Int)
    (he : 6*e=H) (hl : l<=2*e) :
    3*(2*H+l)<=7*H := by omega
theorem doubleWedgeSlack (H e v l g b j : Int)
    (he : 6*e=H) (hH : 0<=H) (hv : 3*H<=4*v)
    (hl : 0<=l) (hlg : l<=g) (hg : 2*g+l<=2*e)
    (hb : b<=g) (hj : j<=g+2*l) :
    4*b<=v ∧ 2*j<=v := by omega
theorem nearAxisSlack (H e v l g j : Int)
    (he : 6*e=H) (hH : 0<=H) (hv : 3*H<=4*v)
    (hl : l<=2*e) (hg : 2*g+l<=2*e) (hj : 2*j<=g+2*l) :
    2*l<=v ∧ 2*j<=v := by omega
#print axioms wholeRunDiscriminant
#print axioms halfRunDiscriminant
#print axioms wholeRunFactors
#print axioms halfRunFactors
#print axioms prefix1
#print axioms prefix2
#print axioms prefix3
#print axioms compressedLow
#print axioms compressedFirst
#print axioms compressedGoodSecond
#print axioms compressedBad
#print axioms highNonaxis
#print axioms highAxisIrred
#print axioms highAxisReducible
#print axioms doubleWedgeSlack
#print axioms nearAxisSlack
end BinaryAxis19
