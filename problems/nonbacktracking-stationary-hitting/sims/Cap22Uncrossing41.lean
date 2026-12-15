import Std
namespace Cap22Uncrossing41

def f (k s t : Nat) : Int :=
  (s : Int) * (9 - (s : Int)) - (8 - (k : Int)) * (t : Int)
    + 2 * (t : Int) * max 0 ((s : Int) - 1 - (k : Int))

def lower (n k K a s root : Nat) : Nat :=
  let m := min s (n - s)
  let z := Int.toNat (max 0 (max (f k s root) (f k (n - s) (1 - root))))
  max z (if m >= 2 then K + (if m < a then 2 else 0) else 0)

def candidates (n : Nat) : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  (List.range 3).flatMap fun ik =>
  (List.range 3).flatMap fun iK =>
  (List.range (n / 2 + 1 - 9)).flatMap fun ia =>
  (List.range (n / 2 + 1 - 9)).flatMap fun ic =>
  let k := 2 + 2 * ik
  let K := 2 + 2 * iK
  let a := 9 + ia
  let c := 9 + ic
  (List.range (min a c - 1)).flatMap fun ii =>
  let i := ii + 1
  (List.range 4).map fun root => (k, K, a, c, i, root)

def atoms (n a c i : Nat) : List Nat := [i, a-i, c-i, n+i-a-c]

def isException (n : Nat) (q : Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (k,K,a,c,i,root) := q
  let ss := atoms n a c i
  if i >= a || i >= c || n+i < a+c || ss.any (fun s => s == 0) then false
  else
    let ls := ss.zipIdx.map fun (s,j) => lower n k K a s (if j == root then 1 else 0)
    match ls with
    | [x,y,z,w] => x+w <= K+6 && y+z <= K+6
    | _ => false

def exceptions (n : Nat) : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  (candidates n).filter (isException n)

def expected21 : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  [(2,4,10,10,9,1),(2,4,10,10,9,2)]
def expected22 : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  [(2,4,10,10,9,1),(2,4,10,10,9,2)]

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem order20_no_crossing_exception : exceptions 20 = [] := by decide
set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem order21_two_exceptions : exceptions 21 = expected21 := by decide
set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem order22_two_exceptions : exceptions 22 = expected22 := by decide

#print axioms order20_no_crossing_exception
#print axioms order21_two_exceptions
#print axioms order22_two_exceptions
end Cap22Uncrossing41
