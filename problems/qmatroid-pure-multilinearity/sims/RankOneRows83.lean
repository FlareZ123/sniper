import Std

/-! Independent finite checks for the rank-one row boundary.  Matrices are
column-packed, low coordinate first.  No native_decide or sorry. -/
namespace RankOneRows83
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def nz : List Nat := (List.range 7).map (· + 1)
def app (m v : Nat) : Nat :=
  (if v &&& 1 != 0 then m &&& 7 else 0) ^^^
  (if v &&& 2 != 0 then (m >>> 3) &&& 7 else 0) ^^^
  (if v &&& 4 != 0 then (m >>> 6) &&& 7 else 0)
def full (m : Nat) : Bool := nz.all fun x => app m x != 0
def rk2 (m : Nat) : Bool := (nz.filter fun x => app m x == 0).length == 1
def transpose (m : Nat) : Nat :=
  (List.range 9).foldl (fun a i =>
    a ||| (((m >>> i) &&& 1) <<< ((i % 3) * 3 + i / 3))) 0
def fieldMat (t : Nat) : Nat := [0,273,226,499,412,141,382,111][t]!

def thirdBasisCandidates : List Nat := (List.range 512).filter fun b =>
  [0,273,226,499].all fun a => full (b ^^^ a)

theorem normalizedThreePencil : thirdBasisCandidates = [111,141,382,412] := by decide

def outsideCandidates : List Nat := (List.range 512).filter fun e =>
  full e && nz.all (fun t => rk2 (e ^^^ fieldMat t))

theorem outsideCount : outsideCandidates.length = 14 := by decide

def kernelVector (m : Nat) : Nat := (nz.find? fun x => app m x == 0).getD 0

def tensor (t k : Nat) : Nat :=
  (List.range 4).foldl (fun a i =>
    if (t >>> i) &&& 1 != 0 then a ^^^ (k <<< (3*i)) else a) 0

def parityMask (e : Nat) (left : Bool) : Nat :=
  nz.foldl (fun a t =>
    let m := e ^^^ fieldMat t
    let k := kernelVector (if left then transpose m else m)
    a ^^^ tensor (8+t) k) 0

/-- The seven row or column constraints have zero sum of coefficients.
    Their prescribed RHS is seven ones, which is not zero over F2. -/
theorem zeroSumSide : outsideCandidates.all (fun e =>
    parityMask e false == 0 || parityMask e true == 0) = true := by decide

theorem bothFieldAndTranspose :
    (outsideCandidates.filter fun e => parityMask e false == 0).length = 7 ∧
    (outsideCandidates.filter fun e => parityMask e true == 0).length = 7 := by decide

end RankOneRows83
#print axioms RankOneRows83.normalizedThreePencil
#print axioms RankOneRows83.outsideCount
#print axioms RankOneRows83.zeroSumSide
#print axioms RankOneRows83.bothFieldAndTranspose
