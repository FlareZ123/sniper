import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace CentralCorank102
def neg (v : List Int) : List Int := v.map (fun x => -x)
def sub (u v : List Int) : List Int := List.zipWith (fun x y => x-y) u v
def diffs (A : List (List Int)) : List (List Int) :=
  (A.flatMap (fun x => A.map (sub x))).eraseDups
def sym (V : List (List Int)) : List (List Int) := V ++ V.map neg
def cube4 : List (List Int) :=
  [-1,1].flatMap fun a => [-1,1].flatMap fun b =>
  [-1,1].flatMap fun c => [-1,1].map fun d => [a,b,c,d]
def center3 : List (List Int) := [0,0,0] :: sym
  [[-1,-1,-1],[-1,1,1],[1,0,0],[0,-1,-2],[0,-1,-1],[0,1,0],[0,0,1]]
def center2 : List (List Int) := [0,0] :: sym
  [[1,1],[1,-1],[0,2],[1,2],[-1,0],[0,-1]]
theorem cube4_size : cube4.eraseDups.length = 16 := by decide
theorem cube4_differences : (diffs cube4).length = 81 := by decide
theorem cube4_delete_pair :
  (diffs (cube4.filter (fun v => v != [1,1,1,1] && v != [-1,-1,-1,-1]))).length = 71 := by decide
theorem center3_size : center3.eraseDups.length = 15 := by decide
theorem center3_differences : (diffs center3).length = 65 := by decide
theorem center2_size : center2.eraseDups.length = 13 := by decide
theorem center2_differences : (diffs center2).length = 39 := by decide
#print axioms cube4_size
#print axioms cube4_differences
#print axioms cube4_delete_pair
#print axioms center3_size
#print axioms center3_differences
#print axioms center2_size
#print axioms center2_differences
end CentralCorank102
