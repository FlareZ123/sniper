import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SokalNecklace12

def coeff (a : List Int) (n : Nat) : Int := a[n]?.getD 0

def mul (N : Nat) (a b : List Int) : List Int :=
  (List.range (N+1)).map fun n =>
    ((List.range (n+1)).map fun k => coeff a k * coeff b (n-k)).sum

def one (N : Nat) : List Int := 1 :: List.replicate N 0

def pw (N : Nat) (a : List Int) : Nat → List Int
  | 0 => one N
  | j+1 => mul N (pw N a j) a

def thetaStep (N : Nat) (a : List Int) : List Int :=
  let terms := (List.range (N+2)).filter fun j => 2 ≤ j && j*(j-1)/2 ≤ N
  let ps := terms.map fun j => (j, pw N a j)
  (List.range (N+1)).map fun n => (if n=0 then 1 else 0) +
    (ps.map fun (j,p) => if j*(j-1)/2 ≤ n then
      (if j%2=0 then 1 else -1) * coeff p (n-j*(j-1)/2) else 0).sum

def xiPrefix : List Int := [1,1,2,4,9,21,52,133,351,948,2610,7298,20672]

def eulerPrefix : List Int := [0,1,1,2,4,10,23,61,157,426,1163,3253,9172]

def logNumerator (n : Nat) : Int :=
  ((List.range (n+1)).filter fun d => 0 < d && n%d=0).map
    (fun d => Int.ofNat d * coeff eulerPrefix d) |>.sum

def fourth (a : List Int) (n : Nat) : Int :=
  coeff a n - 4*coeff a (n-1) + 6*coeff a (n-2) - 4*coeff a (n-3) + coeff a (n-4)

theorem literalThetaPrefix : thetaStep 12 xiPrefix = xiPrefix := by decide

theorem literalEulerPrefix : ((List.range 12).map fun i =>
    let n : Nat := i+1
    Int.ofNat n * coeff xiPrefix n == ((List.range n).map fun j =>
      logNumerator (j+1)*coeff xiPrefix (n-j-1)).sum).all id = true := by decide

theorem initialFourth : ((List.range 8).map fun i => fourth eulerPrefix (i+5)) =
    [3,0,15,15,82,180,590,1591] := by decide

-- Use the recursion 2^n = sum_{d|n} d p_d, avoiding a separate Mobius evaluator.
def primitiveCount (a : List Int) (n : Nat) : Int :=
  ((2:Int)^n - (((List.range n).filter fun d => 0 < d && n%d=0).map
      (fun d => Int.ofNat d * coeff a d)).sum) / Int.ofNat n

def primitivePrefix : List Int := (List.range 27).foldl
  (fun a i => a ++ [primitiveCount a (i+1)]) [0]

theorem primitiveRecurrence : ((List.range 27).map fun i =>
    let n : Nat := i+1
    (((List.range (n+1)).filter fun d => 0<d && n%d=0).map
      (fun d => Int.ofNat d * coeff primitivePrefix d)).sum == (2:Int)^n).all id = true := by decide

theorem binaryFourth : ((List.range 15).map fun i => fourth primitivePrefix (i+13)) =
    [66,6,164,133,468,605,1588,2433,5496,9543,19728,36269,72658,136980,270126] := by decide

-- Multiply the correction-ratio bound by (n+1)*2^n.
def weight4 (j : Nat) : Nat := [1,4,6,4,1][j]?.getD 0

def corrNum (n : Nat) : Nat := ((List.range (n-1)).map fun i =>
  let d := i+2
  ((List.range 5).map fun j => if (n-j)%d=0 then
    weight4 j * (1+(n-j)/d) * 2^((n-j)/d) else 0).sum).sum

theorem correctionFinite : ((List.range 15).map fun i =>
  let n : Nat := i+5
  decide (corrNum n < (n+1)*2^n)).all id = true := by decide

theorem correctionTailBases : 16*19 < 2^10 ∧ 16*20 < 2^11 := by decide

theorem binaryTailBase : 2^14 = 16384 ∧ 2*3^3 < 4^3 := by decide

#print axioms literalThetaPrefix
#print axioms literalEulerPrefix
#print axioms initialFourth
#print axioms primitiveRecurrence
#print axioms binaryFourth
#print axioms correctionFinite
#print axioms correctionTailBases
#print axioms binaryTailBase

end SokalNecklace12
