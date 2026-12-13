import Std

namespace LiteralEight58

def dict : List Nat := [31,14,9,17,27,8,24,29]
def negMask : Nat := 69
def cover : List Nat := [78,45,58,30,170,142,43,15,101,180,86,53,198,165,178,150,105,184,90,57,202,169,75,154,240,212,113,85,225,197,210,177]

def bit (m j : Nat) : Nat := (m / 2^j) % 2

def weight (m t : Nat) : Nat := ((List.range t).map (bit m)).foldl (· + ·) 0

def coordSum (m j : Nat) : Nat :=
  ((List.range 8).map (fun i => bit m i * bit (dict[i]!) j)).foldl (· + ·) 0

def isMatch (x m : Nat) : Bool :=
  (m < 256) && weight m 8 == weight negMask 8 + 1 &&
  (List.range 5).all (fun j => coordSum m j == coordSum negMask j + bit x j)

def witnessCheck : Bool := (List.range 32).all (fun x => isMatch x (cover[x]!))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem literalFiveWitness : witnessCheck = true := by decide

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def sliceCount (t k a h : Nat) : Nat :=
  if h ≤ a && h ≤ k && k-h ≤ t-a then choose a h * choose (t-a) (k-h) else 0

def possibleSlice (t n k a h : Nat) : Bool :=
  (choose t k ≥ 2^n) && (sliceCount t k a h ≥ 2^(n-1)) &&
  (sliceCount t k a (h+1) ≥ 2^(n-1))

def sliceProfiles (t n : Nat) : List (Nat × Nat × Nat) :=
  (List.range (t+1)).flatMap (fun k =>
    (List.range (t+1)).flatMap (fun a =>
      ((List.range (t+1)).filter (possibleSlice t n k a)).map (fun h => (k,a,h))))

set_option maxRecDepth 10000 in
theorem sevenNoFive : sliceProfiles 7 5 = [] := by decide
set_option maxRecDepth 10000 in
theorem eightOnlySingleton : sliceProfiles 8 6 = [(4,1,0),(4,7,3)] := by decide

#eval witnessCheck
#eval sliceProfiles 7 5
#eval sliceProfiles 8 6
#print axioms literalFiveWitness
#print axioms sevenNoFive
#print axioms eightOnlySingleton
end LiteralEight58
