import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

-- Literal vertex-distance implementation: no missing-boundary formulas.
def mass (w : List Nat) (a b : Nat) : Nat := ((w.drop a).take (b-a)).sum

def reach (w : List Nat) (r p : Nat) : Nat :=
  if p >= w.length then w.length else
    (List.range w.length).foldl (fun best c =>
      if p <= c && mass w (p+1) (c+1) <= r then
        (List.range w.length).foldl (fun best' j =>
          if c <= j && mass w c j <= r then max best' (j+1) else best') best
      else best) p

-- Precompute vertex-index reach tables, then take the exact two-way DP.
def table (w : List Nat) (r : Nat) : Array Nat :=
  ((List.range (w.length+1)).map (reach w r)).toArray

def covered (w os : List Nat) : Nat := os.foldl (fun p r => reach w r p) 0

def bestBitonic (w : List Nat) (H : Nat) : Nat :=
  let init := (List.range (w.length+1)).toArray
  let dp := (List.range H).reverse.foldl (fun (k : Array Nat) r =>
    let f := table w r
    ((List.range (w.length+1)).map (fun p => max (k[f[p]!]!) (f[k[p]!]!))).toArray) init
  dp[0]!

def word (S : Nat) (missing : List Nat) : List Nat :=
  let cuts := (List.range (S+1)).filter (fun k => !missing.contains k)
  (cuts.zip (cuts.drop 1)).map (fun (a,b) => b-a)

def w7 := word 49 [3,7,10,12,18,20,22,25,27,29,31,37,39,42,46]
def w8 := word 64 [3,7,9,12,14,20,22,27,29,35,37,42,44,50,52,55,57,61]
def w9 := word 81 [3,7,9,12,14,20,22,27,29,35,37,44,46,52,54,59,61,67,69,72,74,78]

#eval (w7, w8, w9)
#eval (bestBitonic w7 7, bestBitonic w8 8, bestBitonic w9 9)
#eval (covered w7 [5,0,2,3,4,1,6], covered w8 [5,0,2,3,4,1,6,7], covered w9 [5,0,2,3,4,1,6,7,8])

theorem binaryWitnesses :
  w7.sum = 49 ∧ w8.sum = 64 ∧ w9.sum = 81 ∧
  w7.length = 34 ∧ w8.length = 46 ∧ w9.length = 59 ∧
  w7.all (fun x => x == 1 || x == 2) = true ∧
  w8.all (fun x => x == 1 || x == 2) = true ∧
  w9.all (fun x => x == 1 || x == 2) = true := by decide

theorem bitonicFails : bestBitonic w7 7 = 33 ∧ bestBitonic w8 8 = 45 ∧ bestBitonic w9 9 = 58 := by decide

theorem unrestrictedSucceeds :
  covered w7 [5,0,2,3,4,1,6] = 34 ∧
  covered w8 [5,0,2,3,4,1,6,7] = 46 ∧
  covered w9 [5,0,2,3,4,1,6,7,8] = 59 := by decide
#print axioms binaryWitnesses
#print axioms bitonicFails
#print axioms unrestrictedSucceeds


def w10 := word 100 [3,7,9,12,14,20,22,27,29,35,37,44,46,54,56,63,65,71,73,78,80,86,88,91,93,97]

theorem binaryWitness10 : w10.sum = 100 ∧ w10.length = 74 ∧ w10.all (fun x => x == 1 || x == 2) = true := by decide

theorem bitonicFails10 : bestBitonic w10 10 = 73 := by decide

theorem unrestrictedSucceeds10 : covered w10 [7,9,5,3,4,8,6,2,1,0] = 74 := by decide

#print axioms binaryWitness10
#print axioms bitonicFails10
#print axioms unrestrictedSucceeds10
