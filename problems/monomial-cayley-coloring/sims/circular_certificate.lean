import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def f : List Int := [1,0,-1,-1,-1,0,1]

def lambdas : List (List Int) := [
 [1,-1,1,-1,1,-1,1,0,0,0],
 [0,1,0,0,1,-1,1,-1,1,-1],
 [0,1,-1,1,0,1,0,1,-1,1],
 [0,0,1,-1,0,0,1,-1,0,1],
 [0,0,0,1,-1,0,1,0,0,0],
 [1,-1,1,0,1,0,1,-1,1,0],
 [1,0,0,1,-1,1,-1,1,-1,0],
 [0,0,1,0,1,0,0,1,0,0],
 [0,1,0,0,0,1,0,0,1,0],
 [0,1,0,1,1,-1,-1,0,-1,0],
 [1,0,1,1,-1,-1,0,-1,0,0],
 [0,0,1,0,1,1,-1,-1,0,-1],
 [1,0,1,-1,0,0,-1,1,0,1]]

def dot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum

def conv (a b : List Int) : List Int :=
  (List.range (a.length + b.length - 1)).map fun k =>
    ((List.range a.length).map fun i =>
      if i ≤ k then a[i]! * (b[k-i]?.getD 0) else 0).sum

def l1 (a : List Int) : Nat := (a.map Int.natAbs).sum

def signs (n : Nat) : List Int :=
  1 :: (List.range 9).map (fun i => if (n / 2^i) % 2 = 0 then -1 else 1)

def covered (n : Nat) : Bool :=
  lambdas.any fun a => decide (7 * Int.natAbs (dot a (signs n)) ≥ 3 * l1 (conv a f))

theorem convolution_norms : lambdas.map (fun a => l1 (conv a f)) =
  [7,7,7,7,7,7,7,7,7,14,14,14,14] := by decide

theorem all_sign_words_covered : (List.range 512).all covered = true := by decide

#print axioms convolution_norms
#print axioms all_sign_words_covered
