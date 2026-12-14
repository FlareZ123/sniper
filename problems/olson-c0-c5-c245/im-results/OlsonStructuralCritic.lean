import Std

namespace OlsonStructuralCritic

theorem twoLineFive (a b z : Nat) (h : a+b+z=252) (hz : z<=2) :
    z+(a+1)/5+(b+1)/5 >= 50 := by omega

theorem longestFiber (n e : Nat) (hn : n>=42) : (n+e+1)/5>=8 := by omega

theorem preservedRepeats (n e : Nat) (hn : n>=42) (he : e<=11) :
    n-e-20>=11 := by omega

theorem protectDeletion (n b w : Nat) (hn : n>=250) (hb : b>=28)
    (hw : w<=24) : n-w>=24 /\ b-w>=4 := by omega

theorem ceilingGate (t r e : Nat) (hr : r<=252) (h : e+16>=4*t+r) :
    252-r+t+e > 5*(47+t) := by omega

theorem smallComplement (b e : Nat) (hb : b<=15)
    (h : 253-b+e<=244) :
    b>=9 /\ 245-(253-b+e)<=7 := by omega

theorem kernelWeights (a b : Nat) (ha : a>=1) (hb : b>=1)
    (h : 5*a+5*b-2<=11) : a=1 /\ b=1 := by omega

theorem sparseAveraging (t r e : Nat) (ht : t=3) (hr : r<=4) :
    e+16>=4*t+r := by omega

#print axioms twoLineFive
#print axioms longestFiber
#print axioms preservedRepeats
#print axioms protectDeletion
#print axioms ceilingGate
#print axioms smallComplement
#print axioms kernelWeights
#print axioms sparseAveraging
end OlsonStructuralCritic
