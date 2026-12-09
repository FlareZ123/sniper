import Std

namespace PeriodicComb22

-- Integer amplitude scaled by 5120, residual scaled by 5120*320.
def weights : List Nat := [0,15,1,14,3,10,0,4,5,13,12,8,2,11,6,9,7]
def w (u : Nat) : Nat := weights[u % 17]?.getD 0
def t (u : Nat) : Int := if u % 17 == 0 then 5120 else w u
def r (u : Nat) : Int := 320*t (6*u % 17) + t ((u+16)%17) - 320*t u
def S : Int := ((List.range 17).map (fun u => t u * t u)).sum
def R : Int := ((List.range 17).map (fun u => r u * r u)).sum

theorem primitive3 : (List.range 16).map (fun i => 3^i % 17) =
    [1,3,9,10,13,5,15,11,16,14,8,7,4,12,2,6] := by decide
theorem inverse3 : (3*6)%17 = 1 := by decide
theorem comb_weights : ((List.range 16).map (fun i => w ((3^i)%17))) =
    (List.range 16).map (fun i => 15-i) := by decide
theorem exact_residual : (List.range 17).all (fun u =>
    r u == ((if u == 0 then (0:Int) else 320) + (w ((u+16)%17) : Int))) = true := by decide
theorem exact_S : S = 26215640 := by decide
theorem exact_R : R = 1711960 := by decide

def num : Int := 2*(15*R-S)
def den : Int := 15*320^2*S

theorem exact_local : num*251670144000 = -6703*den := by decide
theorem strict_margin : num*(7^12)*(10^18) + 30*den*(10^18) +
    6*(544+4)*544*den*(7^12) < 0 := by decide
theorem denominator_positive : den > 0 := by decide
theorem size_group : 17*16*2 = 544 := by decide
theorem reduction_mod7 : 30 % 7 = 2 := by decide
theorem denominators_prime_to_7 : (4800^2*10^18 : Nat)%7 != 0 := by decide

#print axioms primitive3
#print axioms inverse3
#print axioms comb_weights
#print axioms exact_residual
#print axioms exact_S
#print axioms exact_R
#print axioms exact_local
#print axioms strict_margin
#print axioms denominator_positive
#print axioms size_group
#print axioms reduction_mod7
#print axioms denominators_prime_to_7

end PeriodicComb22
