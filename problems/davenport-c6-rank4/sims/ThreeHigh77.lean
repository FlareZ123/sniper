import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ThreeHigh77

def crt (b x : Nat) : Nat := if x % 2 == b then x else x + 5

theorem crt_cancel : (List.range 2).all (fun b => (List.range 5).all (fun x =>
  (((10-crt b x)%10 <= 7) == !(x == (if b == 1 then 1 else 2))))) = true := by decide

theorem two_nonzero : (List.range 4).all (fun a => (List.range 4).all (fun b =>
  2*(a+1)*(b+1)%5 != 0)) = true := by decide

def digit (a j : Nat) : Nat := (a / 5^j) % 5

def lc (code j : Nat) : Nat := (code >>> (2*j)) &&& 3

def lowBin (types : List Nat) (code : Nat) : Nat :=
  (List.range 4).foldl (fun b j => if lc code j % 2 == 1 then b ^^^ types[j]! else b) 0

def highBin (types : List Nat) (par : Nat) : Nat :=
  (List.range 3).foldl (fun b j => if par.testBit j then b ^^^ types[j]! else b) 0

def lowOdd (labels : List Nat) (code j : Nat) : Nat :=
  (List.range 4).foldl (fun s i => s + lc code i * digit labels[i]! j) 0

-- The high labels are the first three standard basis vectors, each with seven copies.
-- For a fixed choice of four low counts (each <=3), cancel the odd and binary sums
-- using the unique CRT residue of the required high count in each coordinate.
def boxWitness (hi lo labels : List Nat) (g a code : Nat) : Bool :=
  (lowOdd labels code 3 + digit a 3)%5 == 0 &&
  (List.range 8).any (fun par => highBin hi par == (g ^^^ lowBin lo code) &&
    (List.range 3).all (fun j => crt ((par >>> j) &&& 1)
      ((5-(lowOdd labels code j+digit a j)%5)%5) <= 7))

def pureHi : List Nat := [4,5,7]
def pureLo : List Nat := [8,9,10,12]
def pureLabels : List Nat := [125,129,424,145]
def pureG : Nat := 6
def pureBoxes : List Nat := [128,80,208,160,112,216,120,248,253,215,20,148,156,60,228,0,32,8,40,188,240,196,52,28,65,97,213,245,95,250,190]

def mixedHi : List Nat := [6,7,8]
def mixedLo : List Nat := [4,5,9,12]
def mixedG : Nat := 10
def mixedBoxes : List Nat := [64,192,200,205,207,96,224,245,221,223,120,49,250,179,239,114,247,232,80,20,255]
def mixedTypes := mixedHi ++ mixedLo

def mixedLow : List Nat := [125, 194, 86, 153]
def mixedY : List Nat := [125, 194, 1, 5, 25, 86, 0, 0, 153, 0, 0, 0]

-- Coefficient of the 4-factor product complementary to the three added basis factors.
def tensorEntry (i j k : Nat) : Nat :=
  let terms := (List.range 256).filter (fun a =>
    (List.range 4).all (fun c =>
      let lowCount := ((List.range 4).filter (fun r => (a >>> (2*r)) &&& 3 == c)).length
      let highCount := if c < 3 then 3 else 0
      let extra := [i,j,k].count c
      lowCount + highCount + extra == 4))
  (2 * terms.foldl (fun s a => s + (List.range 4).foldl (fun v r =>
     v * digit mixedLow[r]! ((a >>> (2*r)) &&& 3)) 1) 0) % 5

def tensor (a b c : Nat) : Nat :=
  ((List.range 64).foldl (fun s r =>
    let i := r % 4; let j := r / 4 % 4; let k := r / 16
    s + digit a i * digit b j * digit c k * tensorEntry i j k) 0) % 5

def value (a : Nat) (t : Nat × Nat × Nat) : Nat :=
  let y := fun i => if i + 4 == mixedG then a else mixedY[i]!
  tensor (y t.1) (y t.2.1) (y t.2.2)

def mixedFails : List (Nat × List (Nat × Nat × Nat)) := [(139, [(4,5,6)]), (164, [(4,5,6)]), (189, [(4,5,6)]), (204, [(4,5,6)]), (209, [(4,5,6)]), (214, [(4,5,6)]), (219, [(4,5,6)]), (224, [(4,5,6)]), (239, [(4,5,6)])]

def tripMask (t : Nat × Nat × Nat) : Nat := 2^t.1 + 2^t.2.1 + 2^t.2.2

def dualWords : List Nat := [0,2730,3276,1638,3855,1445,963,2409,4080,1370,828,2454,255,2645,3123,1689]

def weight (m : Nat) : Nat := (List.range 12).foldl (fun s j => s + ((m >>> j) &&& 1)) 0

def validClass (ts : List (Nat × Nat × Nat)) : Bool :=
  let ms := ts.map tripMask
  let coset := (dualWords.map (fun d => ms.head! ^^^ d))
  let allowed := mixedTypes.map (· - 4) ++ [mixedG-4]
  !ms.isEmpty && (ms.all (fun m => weight m == 3 && coset.contains m)) &&
  (coset.all (fun m => weight m >= 3 && (weight m != 3 || ms.contains m))) &&
  (ts.all (fun t => [t.1,t.2.1,t.2.2].all (fun i => allowed.contains i)))

theorem mixed_class_checks : mixedFails.all (fun p => validClass p.2) = true := by decide
#print axioms mixed_class_checks

theorem pure_domain_empty : (List.range 624).all (fun a =>
  pureBoxes.any (boxWitness pureHi pureLo pureLabels pureG (a+1))) = true := by decide

theorem mixed_domain_cover : (List.range 624).all (fun a =>
  (mixedBoxes.any (boxWitness mixedHi mixedLo mixedLow mixedG (a+1))) ||
  (mixedFails.map Prod.fst).contains (a+1)) = true := by decide

theorem mixed_character_checks : mixedFails.all (fun (a,ts) => (ts.foldl (fun s t => s + value a t) 0)%5 != 1) = true := by decide
#print axioms pure_domain_empty
#print axioms mixed_domain_cover
#print axioms mixed_character_checks
#print axioms crt_cancel
#print axioms two_nonzero
end ThreeHigh77
