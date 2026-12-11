import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace ThinAffine19

theorem noNineteenLargeCutoff (q : Int) (hq : q >= 208) :
    209*(q+6)+198 < 216*q := by omega

theorem initialNoncliqueGap (q : Int) (hq : q <= 59) :
    12*5*q <= 3553 := by omega

theorem singletonLargeDefect (s : Int) (hs : s >= 3) :
    18*66*s + 19*11*(s+1) - 19*66 > 19*18*(s+1) := by omega

theorem singletonIndex19 (j : Int) (hj : 19 <= j) :
    143*(2*(j-1)-11) > 11*15*19 := by omega

theorem singletonIndex38 (j : Int) (hj : 19 <= j) :
    748*(3*(j-1)-11) > 11*57*38 := by omega

theorem smallBcomparison (q : Int) (hq : q >= 19) :
    399*(132*q-627) > 2299*17*q := by omega

-- All possible additional external points violate A+x subset S in C19.
def A : List Nat := [0,1,2,6,7,8,9]
def S : List Nat := [0,1,2,3,4,6,7,8,9,10,11]
theorem externalPoint : (List.range 19).all (fun x => A.contains x || !(A.all (fun a => S.contains ((x+a)%19)))) = true := by decide

#print axioms noNineteenLargeCutoff
#print axioms initialNoncliqueGap
#print axioms singletonLargeDefect
#print axioms singletonIndex19
#print axioms singletonIndex38
#print axioms smallBcomparison
#print axioms externalPoint
end ThinAffine19
