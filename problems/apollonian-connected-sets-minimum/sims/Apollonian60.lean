import Std
namespace Apollonian60
/- Independent scalar corner certificate: branch 0 empty, 1..6 ranked positive. -/
def orders : List (List Nat) := [[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]]
def masks : List Nat := List.range' 1 7
def subset (a b : Nat) : Bool := (a &&& b) == a
def bits (a : Nat) : List Nat := (List.range 3).filter (fun i => a.testBit i)
def upper (u : Nat) : Bool := masks.all fun s =>
  !u.testBit (s-1) || masks.all (fun t => !subset s t || u.testBit (t-1))
def upperGenerated : List (List Nat) := ((List.range' 1 127).filter upper).map fun u =>
  masks.filter fun s => u.testBit (s-1)
def uppers : List (List Nat) := [[7],[3,7],[5,7],[3,5,7],[1,3,5,7],[6,7],[3,6,7],[2,3,6,7],[5,6,7],[3,5,6,7],[1,3,5,6,7],[2,3,5,6,7],[1,2,3,5,6,7],[4,5,6,7],[3,4,5,6,7],[1,3,4,5,6,7],[2,3,4,5,6,7],[1,2,3,4,5,6,7]]
theorem uppers_exact : uppers = upperGenerated := by decide
theorem upper_count : uppers.length = 18 := by decide

def abc : Nat → Int × Int × Int
  | 0 => (1,1,1)
  | n+1 => let (a,b,c) := abc n; (1+c,a+c,b+c)
def signatureSpec (n p s : Nat) : Int :=
  if s == 0 then 1 else
  let r := ((bits s).map fun i => (orders[p]!).getD i 0).foldl max 0
  let (a,b,c) := abc n
  if r == 0 then a else if r == 1 then b else c
def rankTable : Array (Array Nat) := #[#[0, 0, 1, 1, 2, 2, 2, 2], #[0, 0, 2, 2, 1, 1, 2, 2], #[0, 1, 0, 1, 2, 2, 2, 2], #[0, 1, 2, 2, 0, 1, 2, 2], #[0, 2, 0, 2, 1, 2, 1, 2], #[0, 2, 1, 2, 0, 2, 1, 2]]
def abcTable : Array (Array Int) := #[#[1, 1, 1], #[2, 2, 2], #[3, 4, 4], #[5, 7, 8], #[9, 13, 15], #[16, 24, 28], #[29, 44, 52], #[53, 81, 96], #[97, 149, 177], #[178, 274, 326], #[327, 504, 600], #[601, 927, 1104], #[1105, 1705, 2031], #[2032, 3136, 3736]]
def signature (n p s : Nat) : Int := if s == 0 then 1 else abcTable[n]![rankTable[p]![s]!]!
set_option maxHeartbeats 0 in
theorem signature_exact : (List.range 14).all (fun n => (List.range 6).all (fun p => (List.range 8).all (fun s => signature n p s == signatureSpec n p s))) = true := by decide
def retainedSpec (d s : Nat) : Nat :=
  (((List.range 3).filter (· != d)).zipIdx).foldl
    (fun z (i,j) => if s.testBit i then z + 2^j else z) 0
def retainedTable : Array (Array Nat) := #[#[0, 0, 1, 1, 2, 2, 3, 3], #[0, 1, 0, 1, 2, 3, 2, 3], #[0, 1, 2, 3, 0, 1, 2, 3]]
def retained (d s : Nat) : Nat := retainedTable[d]![s]!
theorem retained_exact : (List.range 3).all (fun d => (List.range 8).all (fun s => retained d s == retainedSpec d s)) = true := by decide
def coords (branch : Nat) : List Nat := if branch == 0 then [0] else List.range 4
def atMask (b n s : Nat) : Int := signature n (b-1) s
def tetra (b c d i j k s : Nat) : Int :=
  let x := retained 0 s; let y := retained 1 s; let z := retained 2 s
  atMask b i x * atMask c j y * atMask d k z +
  atMask b i (x+4) * atMask c j (y+4) * atMask d k (z+4)
def parallel (b c i j s : Nat) : Int := atMask b i s * atMask c j s
-- Mixed corners of products factor into one-axis differences.
def baseLength (b q : Nat) : Nat := if b == 0 then 0 else max 1 q
def isDiff (b q : Nat) : Nat := if b != 0 && q != 0 then 1 else 0
def diffs (n p s : Nat) : Nat → Int
  | 0 => signature n p s
  | r+1 => diffs (n+1) p s r - diffs n p s r
def factor (b q s : Nat) : Int := diffs (baseLength b q) (b-1) s (isDiff b q)
def tetraCorner (b c d p u v w s : Nat) : Int :=
  let x := retained 0 s; let y := retained 1 s; let z := retained 2 s
  factor b u x * factor c v y * factor d w z +
  factor b u (x+4) * factor c v (y+4) * factor d w (z+4) -
  diffs (1 + baseLength b u + baseLength c v + baseLength d w) p s
    (isDiff b u + isDiff c v + isDiff d w)
def parallelCorner (b c p u v s : Nat) : Int :=
  factor b u s * factor c v s -
  diffs (baseLength b u + baseLength c v) p s (isDiff b u + isDiff c v)
def allUpper (xs : List Int) : Bool := uppers.all fun u =>
  (u.map fun s => xs[s-1]!).sum >= 0
def tetraOK (b c d p : Nat) : Bool :=
  (coords b).all fun u => (coords c).all fun v => (coords d).all fun w =>
    allUpper (masks.map fun s => tetraCorner b c d p u v w s)
def parallelOK (b c p : Nat) : Bool :=
  (coords b).all fun u => (coords c).all fun v =>
    allUpper (masks.map fun s => parallelCorner b c p u v s)
def positiveCount (bs : List Nat) : Nat := (bs.filter (· != 0)).length
-- Deterministic output orientation: increasing singleton values at anchor length 4.
def anchor (b : Nat) : Nat := if b == 0 then 0 else 4
def rankAt (values : Nat → Int) (i : Nat) : Nat :=
  ((List.range 3).filter fun j => values j < values i || (values j == values i && j < i)).length
def chooseOrder (values : Nat → Int) : Nat :=
  (List.range 6).find? (fun p => orders[p]! == (List.range 3).map (rankAt values)) |>.getD 0
def tetraCase (b c d : Nat) : Bool :=
  tetraOK b c d (chooseOrder fun i => tetra b c d (anchor b) (anchor c) (anchor d) (2^i)) &&
  (positiveCount [b,c,d] < 2 || (masks.map fun s => tetraCorner b c d 0 0 0 0 s).sum > 0)
def parallelCase (b c : Nat) : Bool :=
  parallelOK b c (chooseOrder fun i => parallel b c (anchor b) (anchor c) (2^i)) &&
  (positiveCount [b,c] < 2 || (masks.map fun s => parallelCorner b c 0 0 0 s).sum > 0)
#print axioms upper_count
#print axioms uppers_exact
#print axioms signature_exact
#print axioms retained_exact
end Apollonian60
