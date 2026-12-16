import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace C6Split43
-- Binary group F2^4 encoded 0..15; ternary F3^4 encoded 0..80 in base 3.
def addT (x y : Nat) : Nat :=
  ((x%3+y%3)%3) + 3*((x/3%3+y/3%3)%3) +
  9*((x/9%3+y/9%3)%3) + 27*((x/27%3+y/27%3)%3)
def negT (x : Nat) : Nat := addT x x

def singletons : List Nat := [5,56,57,57,39,39,52,52,44,44,45,45]
def binarySum (mask : Fin 4096) : Nat :=
  (List.range 12).foldl (fun g j => if mask.val.testBit j then g ^^^ (j+4) else g) 0
def ternarySum (mask : Fin 4096) : Nat :=
  (List.range 12).foldl (fun t j => if mask.val.testBit j then addT t (singletons[j]!) else t) 0
def basisSum (mask : Fin 16) : Nat :=
  (List.range 4).foldl (fun t j => if mask.val.testBit j then addT t (3^j) else t) 0

def coverMasks (g : Fin 16) : List (Fin 4096) := match g.val with
  | 0 => [0,273,3324,51,477,204,85,1165,831,15,771,4095]
  | 1 => [3,1090,3903,48,86,3087,1391,192,819,3327,478]
  | 2 => [5,201,283,57,3935,54,80,826,3081,3274]
  | 3 => [6,202,445,773,822,1551,3077,92,96,197]
  | 4 => [1,287,194,50,1088,3841,781,4094,205,3325]
  | 5 => [2,275,3326,62,242,829,87,1091,3853,88,253]
  | 6 => [4,200,55,56,1281,199,3268,3471,335]
  | 7 => [7,203,877,248,1823,3847,1097,383,110,823]
  | 8 => [16,224,306,44,4079,561,220,765,787,1885]
  | 9 => [19,70,236,562,1227,1220,3597,509,1901,28]
  | 10 => [21,64,793,26,1500,124,3215,1025,2817,79]
  | 11 => [22,218,789,112,3151,847,3339,959,2242]
  | 12 => [17,68,307,45,575,3580,221,1005,316,271,1225]
  | 13 => [18,226,572,259,319,527,71,237,1221,3587,29]
  | 14 => [20,216,310,78,261,1228,1999,114,313,2300]
  | _ => [23,66,795,126,958,212,367,1351,2819,77]

-- A difference is a subset of the four normalized basis elements exactly
-- when every ternary digit is 0 or 1. This computes the corresponding mask.
def basisMask (x : Nat) : Fin 16 := Fin.ofNat 16
  (x%3 + 2*(x/3%3) + 4*(x/9%3) + 8*(x/27%3))
def basisDigits (x : Nat) : Bool :=
  x%3 != 2 && x/3%3 != 2 && x/9%3 != 2 && x/27%3 != 2

def goodMask (g : Fin 16) (t : Fin 81) (m : Fin 4096) : Bool :=
  binarySum m == g.val &&
    addT (ternarySum m) (basisSum (basisMask (addT t.val (negT (ternarySum m))))) == t.val

-- Verify all 1296 group targets using only 164 literal singleton masks.
theorem coverCheck : ∀ (g : Fin 16) (t : Fin 81),
    (coverMasks g).any (goodMask g t) = true := by decide

-- A witness is a literal subset of the twelve singleton terms together
-- with a literal subset of the four basis pair terms. No quotient/reachability
-- predicate is assumed to imply actual subset-sum representation.
theorem reachAll (g : Fin 16) (t : Fin 81) : ∃ (m : Fin 4096) (b : Fin 16),
    binarySum m = g.val ∧ addT (ternarySum m) (basisSum b) = t.val := by
  obtain ⟨m, _, hm⟩ := List.any_eq_true.mp (coverCheck g t)
  have he : (binarySum m == g.val) = true ∧
      (addT (ternarySum m) (basisSum (basisMask (addT t.val (negT (ternarySum m))))) == t.val) = true := by
    simpa [goodMask, Bool.and_eq_true] using hm
  exact ⟨m, basisMask (addT t.val (negT (ternarySum m))), by simpa using he.1, by simpa using he.2⟩

#print axioms coverCheck
#print axioms reachAll
end C6Split43
