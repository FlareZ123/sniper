import Std
namespace MultiUnpair21

def exps : Nat -> List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range 5).flatMap (fun x => (exps n).map (fun xs => x::xs))
def weight (xs : List Nat) : Nat := (xs.map (fun x => 5-x)).prod
def minSupport (n d : Nat) : Nat :=
  if d >= 4*n then 1 else (5-d%4) * 5^(n-d/4-1)
def check (n : Nat) : Bool :=
  (List.range 10).all (fun d => (exps n).all (fun xs =>
    xs.sum > d || minSupport n d <= weight xs))
theorem support1 : check 1 = true := by decide
theorem support2 : check 2 = true := by decide
theorem support3 : check 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem support4 : check 4 = true := by decide

def basisSize (k : Nat) : Nat :=
  ((exps 4).filter (fun xs => xs.sum <= k+3 && xs.sum%2 == (13-k)%2)).length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basisSizes : (List.range 7).map basisSize = [24,46,76,114,156,199,236] := by decide

theorem saturatingAddition (a b : Nat) :
  min 2 (min 2 a + min 2 b) = min 2 (a+b) := by omega

theorem targetComplement (h s : Int) : (h-s)*2-h = -(s*2-h) := by omega

#print axioms support1
#print axioms support2
#print axioms support3
#print axioms support4
#print axioms basisSizes
#print axioms saturatingAddition
#print axioms targetComplement
end MultiUnpair21
