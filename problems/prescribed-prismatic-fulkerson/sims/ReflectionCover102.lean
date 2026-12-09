import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def oneOK (n s : Nat) : Bool :=
  let h := (n + 2*(s+1)-1)/(2*(s+1))
  2*(s-1)*h <= n

def oddEvenOK (n s : Nat) : Bool :=
  (List.range ((n-1)/4+1)).any fun k =>
    k%2 == 1 && ((s-1)*k+n-1)/n*n <= (s+1)*k

def exceptions : List (Nat × Nat) :=
  (List.range 204).flatMap fun n =>
    if n%2 == 1 && 5 <= n then
      (List.range ((n-1)/2+1)).filterMap fun s =>
        if 2 <= s && !(oneOK n s) && !(oddEvenOK n s) then some (n,s) else none
    else []

theorem exactSmallExceptions : exceptions = [(11,4),(17,7),(19,8),(27,12),(41,15),(43,16)] := by decide

def rim (n : Nat) : List Nat :=
  0 :: (List.range ((n-1)/2)).flatMap (fun i => [2*(i+1), n-2*(i+1)])

def gapOdd (n : Nat) (p : List Nat) : Bool :=
  match p with
  | [] => false
  | a :: xs =>
    let next := xs ++ [a+n]
    (List.zip p next).all fun (x,y) => (y-x)%2 == 1

def positions (A C : List Nat) : List Nat :=
  (List.range C.length).filter fun i => A.contains (C[i]?.getD C.length)

def good (n s : Nat) (A : List Nat) : Bool :=
  gapOdd n (positions A (rim n)) && gapOdd n (positions A ((rim n).map fun x => (x+s)%n))

def literalCover (n s : Nat) (parts : List (List Nat)) : Bool :=
  let rest := (List.range n).filter fun x => !(parts.flatten.contains x)
  let C := parts ++ [rest]
  C.length == 5 && C.flatten.length == n &&
  (List.range n).all (fun x => (C.flatten.filter (· == x)).length == 1) &&
  C.all (good n s)

theorem exception11 : literalCover 11 4 [[0],[2],[6,7,3],[10]] = true := by decide
theorem exception17 : literalCover 17 7 [[1],[0],[14],[5,9,10,6,13]] = true := by decide
theorem exception19 : literalCover 19 8 [[1],[0],[16,11,6],[5,10,15]] = true := by decide
theorem exception27 : literalCover 27 12 [[1],[0],[24,19,6],[5,10,14,15,11,18,23]] = true := by decide
theorem exception41 : literalCover 41 15 [[0],[1],[31,20,11],[10,21,30]] = true := by decide
theorem exception43 : literalCover 43 16 [[0],[1],[33,22,11],[10,21,32]] = true := by decide

#print axioms exactSmallExceptions
#print axioms exception11
#print axioms exception17
#print axioms exception19
#print axioms exception27
#print axioms exception41
#print axioms exception43
