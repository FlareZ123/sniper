import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def insertAll (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: ((insertAll x ys).map (fun zs => y :: zs))

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (permutations xs).flatMap (insertAll x)

def P : List (Nat × Nat) := [(0,4),(0,5),(1,4),(1,5),(2,4),(2,5),(3,4),(3,5)]
def Q : List (Nat × Nat) := [(1,3),(2,3),(0,4),(2,4),(0,5),(1,5)]
def labelsP : List Nat := [6,3,4,1,2,5]
def labelsQ : List Nat := [5,2,3,1,4,6]
def isExt (edges : List (Nat × Nat)) (p : List Nat) : Bool :=
  edges.all (fun e => p.idxOf e.1 < p.idxOf e.2)

def mask (labels : List Nat) : List Nat → Nat
  | [] => 0
  | [_] => 0
  | x :: y :: ys => (if labels[x]! > labels[y]! then 1 else 0) + 2 * mask labels (y :: ys)

def sig (edges : List (Nat × Nat)) (labels : List Nat) : List Nat :=
  let masks := ((permutations (List.range 6)).filter (isExt edges)).map (mask labels)
  (List.range 32).map (fun m => masks.count m)

def expected : List Nat := [0,0,0,0,1,2,2,1,1,3,5,3,2,3,1,0,0,1,3,2,3,5,3,1,1,2,2,1,0,0,0,0]

 theorem p_signature : sig P labelsP = expected := by decide
 theorem q_signature : sig Q labelsQ = expected := by decide
 theorem equal_signatures : sig P labelsP = sig Q labelsQ := p_signature.trans q_signature.symm
 theorem permutation_count : (permutations (List.range 6)).length = 720 := by decide
 theorem n_induced : Q.filter (fun e => [0,2,3,4].contains e.1 && [0,2,3,4].contains e.2) = [(2,3),(0,4),(2,4)] := by decide
#print axioms p_signature
#print axioms q_signature
#print axioms equal_signatures
#print axioms permutation_count
#print axioms n_induced
