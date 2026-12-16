import Std

namespace BlockRatio133

def valid (n : Nat) (s a v : List Nat) : Bool :=
  decide (0 < n) && decide s.Nodup && decide a.Nodup && decide v.Nodup &&
  (s ++ a ++ v).all (fun t => decide (t < n)) &&
  decide (n < a.length + v.length) &&
  a.all (fun x => decide ((s.filter (fun t => v.contains ((x+n-t)%n))).length ≤ 1)) &&
  v.all (fun y => decide ((s.filter (fun t => a.contains ((y+t)%n))).length ≤ 1))

def a33 : List Nat := [0,2,3,4,6,10,13,14,15,17,21,22,24,25,26,28,32]
def v33 : List Nat := [0,1,5,7,8,9,11,12,16,18,19,20,23,27,29,30,31]
def a27 : List Nat := [0,1,3,4,7,10,12,13,16,18,19,21,22,25]
def v27 : List Nat := [0,2,5,6,8,9,11,14,15,17,20,23,24,26]

-- All input lists are literal, unique canonical residues. The two inequalities
-- count, for each occupied endpoint, its actual possible occupied neighbors.
theorem ratio41_counterexample :
    valid 33 [0,1,7,11] a33 v33 = true ∧ (4*1+7)%33 = (4*0+11)%33 := by decide

theorem ratio32_counterexample :
    valid 27 [0,2,6,9] a27 v27 = true ∧ (3*2+2*6)%27 = (3*0+2*9)%27 := by decide

#print axioms ratio41_counterexample
#print axioms ratio32_counterexample
end BlockRatio133
