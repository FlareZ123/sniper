import Std

def types : List Nat := [1,5,9,13,2,6,10,14,3,7,11,15]
def xorSumMask (mask : Nat) : Nat :=
  (List.range 12).foldl (fun s i =>
    if Nat.testBit mask i then Nat.xor s (types.getD i 0) else s) 0
def codewords : List Nat :=
  (List.range 4096).filter (fun m => xorSumMask m == 0)
def properCodewords : List Nat :=
  codewords.filter (fun m => m != 0 && m != 4095)
def maxBit (m : Nat) : Nat :=
  (List.range 12).foldl (fun n i =>
    if Nat.testBit m i then i else n) 0
def byMax (d : Nat) : List Nat :=
  properCodewords.filter (fun m => maxBit m == d)
def sumMaskPrefix (vals : List Nat) (mask : Nat) : Nat :=
  (List.range vals.length).foldl (fun s i =>
    if Nat.testBit mask i then (s + vals.getD i 0) % 5 else s) 0
def search (depth : Nat) (vals : List Nat) (total : Nat) : Bool :=
  if depth == 12 then total % 5 == 4
  else
    (List.range 5).any (fun x =>
      let vals' := vals ++ [x]
      let good := (byMax depth).all (fun m =>
        let s := sumMaskPrefix vals' m
        s != 0 && s != 4)
      good && search (depth + 1) vals' (total + x))
def noScalarSolution : Bool := !(search 0 [] 0)
theorem no_scalar_solution_full : noScalarSolution = true := by decide
