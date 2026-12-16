import Std
namespace LocalFour35
def f (d : Nat) : Nat := (d+1)*(29-d)
def normSq : Nat := ((List.range 29).map (fun d => f d * f d)).sum
def cross : Nat := ((List.range 28).map (fun d => f d * f (d+1))).sum
theorem pythagorean : (20 : Nat)^2 + 21^2 = 29^2 := by decide
theorem norm_value : normSq = 809999 := by decide
theorem cross_value : cross = 805504 := by decide
theorem ratio : cross * 901 = normSq * 896 := by decide
theorem group_size : (30 : Nat) * (2^30 - 1) = 32212254690 := by decide
theorem margin : (4 : Int)*29^2*5*15 - 2*12^2*901 = -7188 := by decide
theorem corrected_margin : (-2396 : Int)*10 + 3*4505 = -10445 := by decide
theorem strict_negative : (-10445 : Int) < 0 := by decide
#print axioms pythagorean
#print axioms norm_value
#print axioms cross_value
#print axioms ratio
#print axioms group_size
#print axioms margin
#print axioms corrected_margin
#print axioms strict_negative
end LocalFour35
