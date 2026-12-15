import Lean

set_option warningAsError true

namespace RootedHall24

def score (a e1 e2 e3 f1 f2 f3 g : Int) : Int :=
  12*a + 6*(e1+e2+e3) + 4*(f1+f2+f3) + 3*g

theorem fourCliqueAllocation
    (a b c d ab ac ad bc bd cd abc abd acd bcd abcd : Int) :
    score a ab ac ad abc abd acd abcd +
    score b ab bc bd abc abd bcd abcd +
    score c ac bc cd abc acd bcd abcd +
    score d ad bd cd abd acd bcd abcd =
    12*(a+b+c+d+ab+ac+ad+bc+bd+cd+abc+abd+acd+bcd+abcd) := by
  unfold score
  omega

theorem fourCliqueSupport
    (a b c d ab ac ad bc bd cd abc abd acd bcd abcd m : Int)
    (ha : score a ab ac ad abc abd acd abcd ≤ m)
    (hb : score b ab bc bd abc abd bcd abcd ≤ m)
    (hc : score c ac bc cd abc acd bcd abcd ≤ m)
    (hd : score d ad bd cd abd acd bcd abcd ≤ m) :
    12*(a+b+c+d+ab+ac+ad+bc+bd+cd+abc+abd+acd+bcd+abcd) ≤ 4*m := by
  have h := fourCliqueAllocation a b c d ab ac ad bc bd cd abc abd acd bcd abcd
  omega

theorem triangleAllocation (a b c ab ac bc abc : Int) :
    (6*a+3*(ab+ac)+2*abc) + (6*b+3*(ab+bc)+2*abc) +
    (6*c+3*(ac+bc)+2*abc) = 6*(a+b+c+ab+ac+bc+abc) := by omega

theorem strictExample :
    (39693027 : Int) ≤ 4*4887088+6*5514125+4*3711403+1407730 ∧
    12*(39693027 : Int) > 321052020 := by decide

theorem markedExteriorBound (q t nu rest alpha : Nat)
    (hbase : alpha + nu ≤ q + t) (h : t + rest < nu) :
    alpha + rest < q := by omega

end RootedHall24
#print axioms RootedHall24.fourCliqueAllocation
#print axioms RootedHall24.fourCliqueSupport
#print axioms RootedHall24.triangleAllocation
#print axioms RootedHall24.strictExample
#print axioms RootedHall24.markedExteriorBound
