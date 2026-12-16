import Std
namespace PLRSWitness46

def cs : List Nat := [1,0,2,2,1,4,1,4,2,2,3,1,2]
def next (xs : List Nat) : Nat := (List.zipWith Nat.mul cs xs.reverse).sum + (if xs.length<cs.length then 1 else 0)
def pref : Nat → List Nat
| 0 => []
| n+1 => pref n ++ [next (pref n)]

def B (n : Nat) : Int := (1:Int) + ((pref n).sum : Int) - (next (pref n) : Int)

theorem coefficients : cs.length=13 ∧ cs[0]?=some 1 ∧ cs[12]?=some 2 := by decide
theorem witness_values : pref 29 = [1,2,3,6,13,25,50,101,202,403,807,1614,3228,6455,12910,25820,51641,103281,206563,413126,826252,1652503,3305007,6610013,13220027,26440053,52880106,105760212,211520426] := by decide
-- Direct first-failure finite evaluation uses one recursive pref and accumulates its terms.
def gaps (xs : List Nat) : List Int := (xs.foldl (fun (acc : Int × List Int) (h : Nat) => (acc.1+h,acc.2++[1+acc.1-h])) (0,[])).2
theorem witness_gaps : gaps (pref 29) = [0,0,1,1,0,1,1,0,0,1,0,0,0,1,1,1,0,1,0,0,0,1,0,1,0,1,1,1,-1] := by decide
theorem witness_missing : (pref 28).sum = 211520424 ∧ next (pref 28)=211520426 := by decide
#print axioms coefficients
#print axioms witness_values
#print axioms witness_gaps
#print axioms witness_missing
end PLRSWitness46
