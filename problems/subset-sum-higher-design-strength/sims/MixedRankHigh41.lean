import Std

namespace MixedRankHigh41

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun z i => z * (n-i)) 1) /
      ((List.range k).foldl (fun z i => z * (i+1)) 1)

theorem high_numeric :
    32*120^3 < choose 120 18 ∧
    16*121^5 < choose 121 18 ∧
    1024*38^4 < choose 38 18 := by decide +kernel

theorem prime_numeric :
    32*322^3 < choose 322 7 ∧
    16*323^5 < choose 323 10 ∧
    64*162^4 < choose 162 7 := by decide +kernel

def chars : List Nat → List (List Nat)
  | [] => [[]]
  | d :: ds => (List.range d).flatMap (fun x => (chars ds).map (fun xs => x :: xs))

def ord (ds xs : List Nat) : Nat :=
  (List.zipWith (fun d x => d / Nat.gcd x d) ds xs).foldl Nat.lcm 1

def termBound (m k q h : Nat) : Nat :=
  if h > k then 0 else
  if q > k then 2*(k-h+1) else
  let M := m/q
  q*(choose (2*M-2) ((k-h)/q) + choose (M-1) ((k-h)/(2*q)))

def coeff (ds : List Nat) (k : Nat) (xi : List Nat) (skipOrder : Nat) : Nat :=
  let m := ds.foldl (·*·) 1
  (chars ds).foldl (fun acc th =>
    let q := ord ds th
    if q == 1 || q == skipOrder then acc else
      (List.range (min q (k+1)-1)).foldl (fun z i =>
        let h := i+1
        if List.zipWith (fun d x => h*x%d) ds th == xi then
          z + termBound m k q h else z) acc) 0

def tailBound (ds : List Nat) (k p : Nat) : Nat :=
  (chars ds).foldl (fun a eta => if ord ds eta == p then max a (coeff ds k eta p) else a) 0

def maxBound (ds : List Nat) (k : Nat) : Nat :=
  coeff ds k (ds.map (fun _ => 1)) 0

def residual (ds : List Nat) (k : Nat) (tailMax maxCoeff : Nat) : Bool :=
  tailBound ds k 3 == tailMax && maxBound ds k == maxCoeff

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem terminal1 : residual [3,3,5] 10 56 66 = true ∧
    residual [3,3,5] 12 88 90 = true ∧
    residual [3,3,5] 16 240 285 = true ∧
    residual [3,3,7] 10 48 72 = true ∧
    residual [3,3,7] 12 72 100 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem terminal2 : residual [3,3,11] 10 0 80 = true ∧
    residual [3,3,11] 12 40 108 = true ∧
    residual [3,3,13] 10 0 80 = true ∧
    residual [3,3,13] 12 0 112 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem terminal3 : residual [3,3,3,5] 12 88 90 = true ∧
    residual [3,9,5] 12 2599 90 = true ∧
    residual [3,3,17] 12 0 112 = true := by decide +kernel

end MixedRankHigh41

#print axioms MixedRankHigh41.high_numeric
#print axioms MixedRankHigh41.prime_numeric
#print axioms MixedRankHigh41.terminal1
#print axioms MixedRankHigh41.terminal2
#print axioms MixedRankHigh41.terminal3
