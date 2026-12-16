import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace TerminalHeavy64

def coeff : List Int := [1,0,2,1,3,3,3,4,2,3,1,1,1,0,2,1,3,3,3,4,2,3,1,0,2,0,4,2,6,6,6,8,4,6,2,4]
def next (rev : List Int) : Int :=
  (if rev.length < coeff.length then 1 else 0) +
  ((coeff.zip rev).map fun (a,b) => a*b).sum

def step (state : List Int × Int × List Int) : List Int × Int × List Int :=
  let (rev, s, gaps) := state
  let h := next rev
  (h :: rev, s+h, (1+s-h) :: gaps)

def gaps (n : Nat) : List Int := (((List.range n).foldl (fun st _ => step st) ([],0,[])).2.2).reverse

theorem coeff_valid : coeff.length = 36 ∧ coeff.head? = some 1 ∧ coeff.getLast? = some 4 ∧ coeff.all (fun c => c ≥ 0) = true := by decide

theorem root_two : ((coeff.zip ((List.range 36).reverse.map fun i => (2 : Int)^i)).map fun (a,b) => a*b).sum = (2 : Int)^36 := by decide

theorem initial_gap_pass : (gaps 72).all (fun b => b ≥ 0) = true := by decide

theorem first_negative : (gaps 73).getLast? = some (-1) := by decide

theorem binary_startup : (gaps 36).all (fun b => b = 0 || b = 1) = true := by decide

theorem ordinary_excess : coeff.sum - 4 - 35 = 58 := by decide

#print axioms coeff_valid
#print axioms root_two
#print axioms initial_gap_pass
#print axioms first_negative
#print axioms binary_startup
#print axioms ordinary_excess
end TerminalHeavy64
