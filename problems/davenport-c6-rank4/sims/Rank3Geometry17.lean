import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev F := Fin 5

def pt (n : Nat) : Array F := #[Fin.ofNat 5 n, Fin.ofNat 5 (n/5), Fin.ofNat 5 (n/25)]
def y : Array Nat := #[17,17,23,23,55,55,80,80,68,68,93,93]
def triples : List (Nat × Nat × Nat) := [(0,0,0),(0,0,1),(0,0,2),(0,1,1),(0,1,2),(0,2,2),(1,1,1),(1,1,2),(1,2,2),(2,2,2)]
def sort3 (i j k : Nat) : Nat × Nat × Nat :=
  let a := min i (min j k); let c := max i (max j k)
  (a,i+j+k-a-c,c)

def coeff (a b c : Nat) (t : Nat × Nat × Nat) : F :=
  (List.range 3).foldl (fun s i =>
    (List.range 3).foldl (fun s j =>
      (List.range 3).foldl (fun s k =>
        if sort3 i j k = t then s+(pt y[a]!)[i]!*(pt y[b]!)[j]!*(pt y[c]!)[k]! else s) s) s) 0

def selected : List (List (Nat × Nat × Nat)) := [
  [(0,1,2)],[(0,2,3)],[(4,5,6)],[(4,6,7)],[(8,9,10)],[(8,10,11)],
  [(0,4,8),(1,5,9),(2,6,10),(3,7,11)],
  [(0,4,10),(1,5,11),(2,6,8),(3,7,9)],
  [(0,6,8),(1,7,9),(2,4,10),(3,5,11)],
  [(0,6,10),(1,7,11),(2,4,8),(3,5,9)]]

def actualMatrix : Array (Array F) := (selected.map (fun ts =>
  (triples.map (fun t => ts.foldl (fun s (a,b,c) => s+coeff a b c t) 0)).toArray)).toArray

def M : Array (Array F) := #[
  #[2,2,0,0,0,0,1,0,0,0],#[3,0,0,4,0,0,3,0,0,0],
  #[0,0,0,0,0,0,1,2,1,2],#[0,0,0,0,0,0,1,3,1,3],
  #[2,1,3,1,1,3,2,3,3,2],#[2,1,2,1,4,3,2,2,3,3],
  #[0,0,3,2,2,0,2,4,1,0],#[0,0,3,2,0,0,2,2,4,0],
  #[0,0,2,2,0,0,2,3,4,0],#[0,0,2,2,3,0,2,1,1,0]]

def inverseMat : Array (Array F) := #[
  #[0,2,1,1,0,0,1,2,2,1],#[3,3,0,0,0,0,1,1,1,1],
  #[0,0,4,1,1,4,2,3,2,3],#[0,0,2,2,0,0,1,3,3,1],
  #[0,0,1,4,4,1,2,4,1,3],#[4,1,0,0,1,1,4,2,2,4],
  #[0,0,3,3,0,0,1,4,4,1],#[0,0,4,1,1,4,2,2,3,3],
  #[0,0,0,0,0,0,4,1,1,4],#[0,0,0,0,4,1,3,3,2,2]]

def multEntry (A B : Array (Array F)) (i j : Nat) : F :=
  (List.range 10).foldl (fun s k => s+A[i]![k]!*B[k]![j]!) 0

theorem matrix_correct : actualMatrix = M := by decide

theorem inverse_check : (List.range 10).all (fun i => (List.range 10).all (fun j =>
    multEntry inverseMat M i j == (if i=j then 1 else 0))) = true := by decide

def cubic (v : Array F) : F :=
  let x := v[0]!; let y := v[1]!; let z := v[2]!
  x*x*x + 2*x*x*y + 3*x*z*z + y*y*y

def normal (v : Array F) : Bool :=
  if v[0]! != 0 then v[0]! == 1 else if v[1]! != 0 then v[1]! == 1 else v[2]! == 1

def projectiveZeros : List Nat := (List.range 125).filter (fun n => normal (pt n) && cubic (pt n) == 0)
theorem projective_zero_list : projectiveZeros = [25,61,71,86,96] := by decide

def selfContraction (v : Array F) : Array F :=
  let x := v[0]!; let y := v[1]!; let z := v[2]!
  #[x*x+3*x*y+z*z,4*x*x+y*y,2*x*z]

theorem no_self_null : (List.range 124).all (fun n => (selfContraction (pt (n+1))).toList.any (fun c => c != 0)) = true := by decide

#print axioms matrix_correct
#print axioms inverse_check
#print axioms projective_zero_list
#print axioms no_self_null
