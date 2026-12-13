import DepthFiveBaseAgent35
open DepthFiveAgent35
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace RepeatDepthFive35

def multi (a : List Nat) : Nat := fact a.sum / (a.map fact).prod
def ty (k : Nat) (w : Word) : List Nat := (List.range k).map (fun i => (w.filter (· == i)).length)
def contribution (a : List Nat) (w : Word) : Nat :=
  let b := ty a.length w
  if w.all (· < a.length) && (a.zip b).all (fun (x,y) => y ≤ x)
  then multi ((a.zip b).map fun (x,y) => x-y) else 0
def repScore (a : List Nat) (C : List Word) : Nat := (C.map (contribution a)).sum
def repStock (a : List Nat) (C : List Word) : Int := (multi a : Int) - (repScore a C : Int)
def C0 : List Word := [[0, 0, 1, 1, 2], [0, 0, 1, 2], [0, 0, 1, 2, 1], [0, 0, 2, 1], [0, 0, 2, 1, 1], [0, 1, 0, 1, 2], [0, 1, 0, 2], [0, 1, 0, 2, 1], [0, 1, 1], [0, 1, 1, 0, 2], [0, 1, 2, 0], [0, 1, 2, 0, 1], [0, 1, 2, 1, 0], [0, 2, 1, 0, 1], [0, 2, 1, 1, 0], [1, 0, 2, 0], [1, 0, 2, 0, 1], [1, 0, 2, 1, 0], [1, 1, 0, 0, 2], [1, 1, 2, 0, 0], [2], [2, 1, 0, 0], [2, 1, 0, 0, 1], [2, 1, 0, 1, 0], [2, 1, 1, 0]]
def R0 : List Word := [[0, 2], [0, 2, 0], [0, 2, 0, 1], [0, 2, 1, 0], [1], [1, 0, 0], [1, 0, 0, 1], [1, 0, 0, 2], [1, 0, 1], [1, 0, 1, 0], [1, 1, 0], [1, 2, 0, 0]]
theorem closed0 : closedCheck C0 R0 = true := by decide
theorem ud0 : UD (fun w => w ∈ C0) := closed_ud _ _ (closedCheck_sound _ _ closed0)
theorem distinct0 : C0.Nodup := by decide
theorem stock0 : repStock [2, 2, 1] C0 = -1 := by decide
theorem score0 : repScore [2, 2, 1] C0 = 31 := by decide
def C1 : List Word := [[0, 0, 1, 2], [0, 0, 1, 2, 3], [0, 0, 1, 3], [0, 0, 1, 3, 2], [0, 0, 2, 1], [0, 0, 2, 1, 3], [0, 0, 2, 3, 1], [0, 0, 3, 1], [0, 0, 3, 1, 2], [0, 0, 3, 2, 1], [0, 1, 2, 0, 3], [0, 1, 2, 3, 0], [0, 1, 3, 0, 2], [0, 1, 3, 2, 0], [0, 2, 0, 1], [0, 2, 0, 1, 3], [0, 2, 0, 3, 1], [0, 2, 1, 0], [0, 2, 1, 0, 3], [0, 2, 1, 3, 0], [0, 2, 3], [0, 2, 3, 0, 1], [0, 3, 0, 1], [0, 3, 0, 1, 2], [0, 3, 0, 2, 1], [0, 3, 1, 0], [0, 3, 1, 0, 2], [0, 3, 1, 2, 0], [0, 3, 2], [0, 3, 2, 0, 1], [1], [1, 2, 0, 0], [1, 2, 0, 0, 3], [1, 2, 0, 3, 0], [1, 2, 3, 0], [1, 3, 0, 0], [1, 3, 0, 0, 2], [1, 3, 0, 2, 0], [1, 3, 2, 0], [2, 0, 1, 0], [2, 0, 1, 0, 3], [2, 0, 1, 3, 0], [2, 3, 0, 0, 1], [2, 3, 1, 0, 0], [3, 0, 1, 0], [3, 0, 1, 0, 2], [3, 0, 1, 2, 0], [3, 2, 0, 0, 1], [3, 2, 1, 0, 0]]
def R1 : List Word := [[0, 1], [0, 1, 0], [0, 1, 0, 2], [0, 1, 0, 3], [0, 1, 2, 0], [0, 1, 3, 0], [2], [2, 0, 0], [2, 0, 0, 1], [2, 0, 0, 3], [2, 0, 3], [2, 0, 3, 0], [2, 1, 0, 0], [2, 3, 0], [3], [3, 0, 0], [3, 0, 0, 1], [3, 0, 0, 2], [3, 0, 2], [3, 0, 2, 0], [3, 1, 0, 0], [3, 2, 0]]
theorem closed1 : closedCheck C1 R1 = true := by decide
theorem ud1 : UD (fun w => w ∈ C1) := closed_ud _ _ (closedCheck_sound _ _ closed1)
theorem distinct1 : C1.Nodup := by decide
theorem stock1 : repStock [2, 1, 1, 1] C1 = -2 := by decide
theorem score1 : repScore [2, 1, 1, 1] C1 = 62 := by decide
def C2 : List Word := [[0, 0, 1, 2, 3], [0, 0, 2, 1, 3], [0, 0, 3, 1, 2], [0, 0, 3, 2, 1], [0, 1, 3, 0, 2], [0, 1, 3, 2], [0, 1, 3, 2, 0], [0, 2, 3, 0, 1], [0, 2, 3, 1], [0, 2, 3, 1, 0], [1, 0, 0], [1, 0, 0, 2, 3], [1, 0, 2, 0, 3], [1, 0, 2, 3], [1, 0, 2, 3, 0], [1, 0, 3, 0, 2], [1, 0, 3, 2], [1, 0, 3, 2, 0], [1, 2, 0, 0, 3], [1, 2, 0, 3], [1, 2, 0, 3, 0], [1, 2, 3, 0], [1, 2, 3, 0, 0], [1, 3, 0, 0, 2], [1, 3, 0, 2, 0], [2, 0, 0], [2, 0, 0, 1, 3], [2, 0, 1, 0, 3], [2, 0, 1, 3], [2, 0, 1, 3, 0], [2, 0, 3, 0, 1], [2, 0, 3, 1], [2, 0, 3, 1, 0], [2, 1, 0, 0, 3], [2, 1, 0, 3], [2, 1, 0, 3, 0], [2, 1, 3, 0], [2, 1, 3, 0, 0], [2, 3, 0, 0, 1], [2, 3, 0, 1, 0], [3], [3, 0, 0, 1], [3, 0, 0, 2], [3, 0, 1, 0], [3, 0, 1, 2], [3, 0, 1, 2, 0], [3, 0, 2, 0, 1], [3, 0, 2, 1], [3, 0, 2, 1, 0]]
def R2 : List Word := [[0], [0, 0, 1], [0, 0, 2], [0, 1, 0], [0, 1, 2], [0, 1, 2, 0], [0, 1, 2, 3], [0, 2, 0], [0, 2, 0, 1], [0, 2, 1], [0, 2, 1, 0], [0, 2, 1, 3], [0, 3, 1, 2], [0, 3, 2, 1], [1, 3], [1, 3, 0, 2], [1, 3, 2], [1, 3, 2, 0], [2, 3], [2, 3, 0, 1], [2, 3, 1], [2, 3, 1, 0]]
theorem closed2 : closedCheck C2 R2 = true := by decide
theorem ud2 : UD (fun w => w ∈ C2) := closed_ud _ _ (closedCheck_sound _ _ closed2)
theorem distinct2 : C2.Nodup := by decide
theorem stock2 : repStock [2, 1, 1, 1] C2 = -2 := by decide
theorem score2 : repScore [2, 1, 1, 1] C2 = 62 := by decide
#print axioms closed0
#print axioms ud0
#print axioms distinct0
#print axioms stock0
#print axioms score0
#print axioms closed1
#print axioms ud1
#print axioms distinct1
#print axioms stock1
#print axioms score1
#print axioms closed2
#print axioms ud2
#print axioms distinct2
#print axioms stock2
#print axioms score2
end RepeatDepthFive35
