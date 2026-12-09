import Std

/-! Anchored length-two Mahonian classification: exact finite integer core.

The seven types (in order) are: first pair, last pair, two endpoints,
first/nonconsecutive, nonconsecutive/last, adjacent interior, nonadjacent
interior. At n=3 only the first three occur; at n=4 the first six occur;
at n=5 all occur. If X_ij is the inversion indicator, the centered score
2 F - binom(n,2) is sum w_ij (2 X_ij - 1). The manuscript proves the
reduction from real pattern coefficients to this integral model and the
all-n positive representation and distribution arguments.
-/
namespace AnchoredTwo47
set_option maxRecDepth 20000
set_option maxHeartbeats 0

/-- Insert the new greatest letter in every position. -/
def permutations : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (permutations n).flatMap fun p =>
      (List.range (n+1)).map fun i => p.insertIdx i n

def pairType (n i j : Nat) : Nat :=
  if i == 0 then
    if j+1 == n then 2 else if j == 1 then 0 else 3
  else if j+1 == n then
    if i+2 == n then 1 else 4
  else if j == i+1 then 5 else 6

def pairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map fun j => (i,j)

def row (p : List Nat) (k : Nat) : List Int :=
  (List.range k).map fun t =>
    ((pairs p.length).filter (fun ij => pairType p.length ij.1 ij.2 == t)).foldl
      (fun z ij => z + if p.getD ij.1 0 > p.getD ij.2 0 then 1 else -1) 0

def rows (n k : Nat) : List (List Int) := (permutations n).map (fun p => row p k)

/-- Literal row tables are checked against the generated permutation rows. -/
def R3 : List (List Int) := [
  [1,1,1],
  [-1,1,1],
  [1,-1,-1],
  [1,-1,1],
  [-1,1,-1],
  [-1,-1,-1]]

def R4 : List (List Int) := [
  [1,1,1,1,1,1],
  [-1,1,1,1,1,1],
  [1,1,1,-1,1,-1],
  [1,-1,-1,1,-1,1],
  [1,1,1,1,1,-1],
  [-1,1,1,-1,1,1],
  [-1,1,1,-1,1,-1],
  [-1,-1,-1,1,-1,1],
  [1,-1,1,1,-1,1],
  [-1,-1,-1,1,1,1],
  [1,1,-1,-1,-1,-1],
  [1,-1,-1,-1,-1,-1],
  [1,-1,1,1,1,1],
  [-1,-1,1,1,1,1],
  [1,1,1,-1,-1,-1],
  [1,-1,-1,1,-1,-1],
  [1,1,1,1,-1,-1],
  [-1,1,-1,-1,1,1],
  [-1,1,-1,-1,1,-1],
  [-1,-1,-1,-1,-1,1],
  [1,-1,1,1,-1,-1],
  [-1,-1,-1,-1,1,1],
  [-1,1,-1,-1,-1,-1],
  [-1,-1,-1,-1,-1,-1]]

def R5 : List (List Int) := [
  [1,1,1,2,2,2,1],
  [-1,1,1,2,2,2,1],
  [1,1,1,0,2,0,1],
  [1,1,1,0,2,0,-1],
  [1,-1,-1,2,-2,2,1],
  [1,1,1,2,2,0,1],
  [-1,1,1,0,2,2,1],
  [-1,1,1,0,2,0,1],
  [-1,1,1,0,2,0,-1],
  [-1,-1,-1,2,-2,2,1],
  [1,1,1,2,2,0,-1],
  [-1,1,1,0,2,0,1],
  [1,1,1,-2,2,0,-1],
  [1,1,1,-2,2,-2,-1],
  [1,-1,-1,0,-2,0,1],
  [1,-1,1,2,-2,2,1],
  [-1,-1,-1,2,0,2,1],
  [1,-1,-1,0,0,0,1],
  [1,1,-1,0,-2,0,-1],
  [1,-1,-1,0,-2,0,-1],
  [1,1,1,2,2,0,1],
  [-1,1,1,2,2,0,1],
  [1,1,1,0,2,0,-1],
  [1,1,1,0,2,-2,-1],
  [1,-1,-1,2,-2,0,1],
  [1,1,1,2,2,0,-1],
  [-1,1,1,-2,2,2,1],
  [-1,1,1,-2,2,0,1],
  [-1,1,1,-2,2,0,-1],
  [-1,-1,-1,0,-2,2,1],
  [1,1,1,2,2,-2,-1],
  [-1,1,1,-2,2,0,1],
  [-1,1,1,-2,2,0,-1],
  [-1,1,1,-2,2,-2,-1],
  [-1,-1,-1,0,-2,0,1],
  [1,-1,1,2,-2,0,1],
  [-1,-1,-1,0,0,2,1],
  [-1,-1,-1,0,0,0,1],
  [-1,1,-1,0,-2,0,-1],
  [-1,-1,-1,0,-2,0,-1],
  [1,-1,1,2,0,2,1],
  [-1,-1,1,2,0,2,1],
  [1,-1,1,0,0,0,1],
  [1,1,1,0,-2,0,-1],
  [1,-1,-1,2,-2,0,-1],
  [1,-1,1,2,0,0,1],
  [-1,-1,-1,0,2,2,1],
  [-1,-1,-1,0,2,0,1],
  [-1,1,-1,0,0,0,-1],
  [-1,-1,-1,0,-2,0,1],
  [1,1,1,2,-2,0,-1],
  [-1,1,-1,0,0,0,1],
  [1,1,-1,-2,0,0,-1],
  [1,1,-1,-2,0,-2,-1],
  [1,-1,-1,-2,-2,0,-1],
  [1,-1,1,2,-2,0,-1],
  [-1,-1,-1,0,0,0,1],
  [1,-1,-1,-2,0,0,-1],
  [1,1,-1,-2,-2,-2,-1],
  [1,-1,-1,-2,-2,-2,-1],
  [1,-1,1,2,2,2,1],
  [-1,-1,1,2,2,2,1],
  [1,-1,1,0,2,0,1],
  [1,1,1,0,0,0,-1],
  [1,-1,-1,2,-2,0,1],
  [1,-1,1,2,2,0,1],
  [-1,-1,1,0,2,2,1],
  [-1,-1,1,0,2,0,1],
  [-1,1,1,0,0,0,-1],
  [-1,-1,-1,2,-2,0,1],
  [1,1,1,2,0,0,-1],
  [-1,1,1,0,0,0,1],
  [1,1,1,-2,0,0,-1],
  [1,1,1,-2,0,-2,-1],
  [1,-1,-1,0,-2,0,-1],
  [1,-1,1,2,-2,0,1],
  [-1,-1,-1,2,0,0,1],
  [1,-1,-1,0,0,0,-1],
  [1,1,-1,0,-2,-2,-1],
  [1,-1,-1,0,-2,-2,-1],
  [1,1,1,2,0,0,1],
  [-1,1,1,2,0,0,1],
  [1,1,1,0,0,0,-1],
  [1,1,1,0,0,-2,-1],
  [1,-1,-1,2,-2,0,-1],
  [1,1,1,2,0,0,-1],
  [-1,1,-1,-2,2,2,1],
  [-1,1,-1,-2,2,0,1],
  [-1,1,-1,-2,2,0,-1],
  [-1,-1,-1,-2,-2,2,1],
  [1,1,1,2,0,-2,-1],
  [-1,1,-1,-2,2,0,1],
  [-1,1,-1,-2,2,0,-1],
  [-1,1,-1,-2,2,-2,-1],
  [-1,-1,-1,-2,-2,0,1],
  [1,-1,1,2,-2,0,-1],
  [-1,-1,-1,-2,0,2,1],
  [-1,-1,-1,-2,0,0,1],
  [-1,1,-1,-2,-2,0,-1],
  [-1,-1,-1,-2,-2,0,-1],
  [1,-1,1,2,0,0,1],
  [-1,-1,1,2,0,0,1],
  [1,-1,1,0,0,0,-1],
  [1,1,1,0,-2,-2,-1],
  [1,-1,-1,2,-2,-2,-1],
  [1,-1,1,2,0,0,-1],
  [-1,-1,-1,-2,2,2,1],
  [-1,-1,-1,-2,2,0,1],
  [-1,1,-1,-2,0,0,-1],
  [-1,-1,-1,-2,-2,0,1],
  [1,1,1,2,-2,-2,-1],
  [-1,1,-1,-2,0,0,1],
  [-1,1,-1,-2,0,0,-1],
  [-1,1,-1,-2,0,-2,-1],
  [-1,-1,-1,-2,-2,0,-1],
  [1,-1,1,2,-2,-2,-1],
  [-1,-1,-1,-2,0,0,1],
  [-1,-1,-1,-2,0,0,-1],
  [-1,1,-1,-2,-2,-2,-1],
  [-1,-1,-1,-2,-2,-2,-1]]

theorem rows3 : rows 3 3 = R3 := by decide +kernel
theorem rows4 : rows 4 6 = R4 := by decide +kernel
theorem rows5 : rows 5 7 = R5 := by decide +kernel

def score (r w : List Int) : Int := (List.zipWith (· * ·) r w).sum

def buckets (N : Nat) (ss : List Int) : List Nat :=
  (List.range (2*N+1)).map fun i => ss.count (Int.ofNat i - Int.ofNat N)

def hist (rs : List (List Int)) (N : Nat) (w : List Int) : List Nat :=
  buckets N (rs.map (fun r => score r w))

def test (rs : List (List Int)) (N : Nat) (target : List Nat) (w : List Int) : Bool :=
  let ss := rs.map (fun r => score r w)
  ss.all (fun s => -(Int.ofNat N) ≤ s && s ≤ Int.ofNat N) && (buckets N ss == target)

def H3 : List Nat := [1,0,2,0,2,0,1]
theorem hist3 : hist R3 3 (List.replicate 3 1) = H3 := by decide +kernel
def H4 : List Nat := [1,0,3,0,5,0,6,0,5,0,3,0,1]
theorem hist4 : hist R4 6 (List.replicate 6 1) = H4 := by decide +kernel
def H5 : List Nat := [1,0,4,0,9,0,15,0,20,0,22,0,20,0,15,0,9,0,4,0,1]
theorem hist5 : hist R5 10 (List.replicate 7 1) = H5 := by decide +kernel

/-- Values of a Mahonian function on the interpolation permutations. -/
def values (m : Nat) : List Int := (List.range (m+1)).map Int.ofNat

def triples (m : Nat) : List (Int × Int × Int) :=
  (values m).flatMap fun a => (values m).flatMap fun b => (values m).map fun c => (a,b,c)

def interp3 (a b c : Int) : List Int :=
  let g := b-a; let h := c-a; [g,h,3-2*a-g-h]

def interp4 (w : List Int) (a b c : Int) : List Int :=
  let g := w.getD 0 0; let h := w.getD 1 0; let j := w.getD 2 0
  let B := b-a; let E := c-a-g; let F := 6-2*a-g-h-j-E-B
  w ++ [E,F,B]

def interp5 (w : List Int) (a : Int) : List Int :=
  let g := w.getD 0 0; let h := w.getD 1 0; let j := w.getD 2 0
  let e := w.getD 3 0; let f := w.getD 4 0; let b := w.getD 5 0
  w ++ [10-2*a-g-h-j-2*(e+f+b)]

def candidates3 : List (List Int) := (triples 3).map fun (a,b,c) => interp3 a b c

def candidates4 (w : List Int) : List (List Int) := (triples 6).map fun (a,b,c) => interp4 w a b c

def candidates5 (w : List Int) : List (List Int) := (values 10).map fun a => interp5 w a

def valid3 : List Int → Bool := test R3 3 H3
def valid4 : List Int → Bool := test R4 6 H4
def valid5 : List Int → Bool := test R5 10 H5

def pass3 : List (List Int) := candidates3.filter valid3

def pass4 : List (List Int) := pass3.flatMap fun w => (candidates4 w).filter valid4

def pass5 : List (List Int) := pass4.flatMap fun w => (candidates5 w).filter valid5

def P3 : List (List Int) := [
  [1,1,1],
  [1,2,0],
  [2,1,0],
  [2,2,-1],
  [-1,0,2],
  [-1,1,1],
  [0,-1,2],
  [0,2,-1],
  [1,-1,1],
  [1,2,-2],
  [2,0,-1],
  [2,1,-2],
  [-2,-1,2],
  [-2,0,1],
  [-1,-2,2],
  [-1,1,-1],
  [0,-2,1],
  [0,1,-2],
  [1,-1,-1],
  [1,0,-2],
  [-2,-2,1],
  [-2,-1,0],
  [-1,-2,0],
  [-1,-1,-1]]

def P4 : List (List Int) := [
  [1,1,1,1,1,1],
  [1,1,1,0,1,2],
  [1,1,1,1,0,2],
  [1,1,1,1,1,-1],
  [1,1,1,-2,1,2],
  [1,1,1,1,-2,2],
  [1,1,1,-1,1,-1],
  [1,1,1,1,-1,-1],
  [1,1,1,-2,1,0],
  [1,1,1,1,-2,0],
  [1,1,1,-3,0,2],
  [1,1,1,0,-3,2],
  [1,1,1,-3,-1,3],
  [1,1,1,-1,-3,3],
  [1,1,1,-1,-1,-1],
  [1,1,1,-3,-1,1],
  [1,1,1,-1,-3,1],
  [1,1,1,-3,-2,2],
  [1,1,1,-2,-3,2],
  [1,2,0,1,-1,3],
  [1,2,0,1,1,-1],
  [1,2,0,1,-1,-1],
  [2,1,0,-1,1,3],
  [2,1,0,1,1,-1],
  [2,1,0,-1,1,-1],
  [2,2,-1,0,2,1],
  [2,2,-1,2,0,1],
  [2,2,-1,-2,0,3],
  [2,2,-1,0,-2,3],
  [2,2,-1,-2,0,1],
  [2,2,-1,0,-2,1],
  [-1,0,2,-1,1,1],
  [-1,0,2,1,-3,1],
  [-1,0,2,-3,-1,1],
  [-1,1,1,2,1,0],
  [-1,1,1,1,1,1],
  [-1,1,1,1,0,2],
  [-1,1,1,2,1,-2],
  [-1,1,1,3,-1,-1],
  [-1,1,1,-1,1,1],
  [-1,1,1,-1,-1,3],
  [-1,1,1,0,1,-2],
  [-1,1,1,-1,1,-1],
  [-1,1,1,2,-3,0],
  [-1,1,1,-1,-3,3],
  [-1,1,1,1,-2,-2],
  [-1,1,1,1,-3,-1],
  [-1,1,1,-2,-3,2],
  [0,-1,2,1,-1,1],
  [0,-1,2,-3,1,1],
  [0,-1,2,-1,-3,1],
  [0,2,-1,2,2,-1],
  [0,2,-1,0,0,3],
  [0,2,-1,2,-2,-1],
  [1,-1,1,1,2,0],
  [1,-1,1,1,1,1],
  [1,-1,1,0,1,2],
  [1,-1,1,1,2,-2],
  [1,-1,1,-1,3,-1],
  [1,-1,1,1,-1,1],
  [1,-1,1,-1,-1,3],
  [1,-1,1,1,0,-2],
  [1,-1,1,1,-1,-1],
  [1,-1,1,-3,2,0],
  [1,-1,1,-3,-1,3],
  [1,-1,1,-2,1,-2],
  [1,-1,1,-3,1,-1],
  [1,-1,1,-3,-2,2],
  [1,2,-2,3,1,-1],
  [1,2,-2,1,-1,3],
  [1,2,-2,-1,-1,3],
  [1,2,-2,1,-1,-1],
  [2,0,-1,2,2,-1],
  [2,0,-1,0,0,3],
  [2,0,-1,-2,2,-1],
  [2,1,-2,1,3,-1],
  [2,1,-2,-1,1,3],
  [2,1,-2,-1,-1,3],
  [2,1,-2,-1,1,-1],
  [-2,-1,2,1,-1,1],
  [-2,-1,2,1,1,-3],
  [-2,-1,2,1,-1,-3],
  [-2,-1,2,-1,-3,1],
  [-2,0,1,2,-2,1],
  [-2,0,1,0,0,-3],
  [-2,0,1,-2,-2,1],
  [-1,-2,2,-1,1,1],
  [-1,-2,2,1,1,-3],
  [-1,-2,2,-1,1,-3],
  [-1,-2,2,-3,-1,1],
  [-1,1,-1,3,2,-2],
  [-1,1,-1,3,-1,1],
  [-1,1,-1,2,-1,2],
  [-1,1,-1,3,1,-3],
  [-1,1,-1,3,-2,0],
  [-1,1,-1,-1,1,1],
  [-1,1,-1,-1,0,2],
  [-1,1,-1,1,1,-3],
  [-1,1,-1,-1,1,-1],
  [-1,1,-1,1,-3,1],
  [-1,1,-1,-1,-2,2],
  [-1,1,-1,0,-1,-2],
  [-1,1,-1,-1,-1,-1],
  [-1,1,-1,-1,-2,0],
  [0,-2,1,-2,2,1],
  [0,-2,1,0,0,-3],
  [0,-2,1,-2,-2,1],
  [0,1,-2,1,3,-1],
  [0,1,-2,3,-1,-1],
  [0,1,-2,-1,1,-1],
  [1,-1,-1,2,3,-2],
  [1,-1,-1,-1,3,1],
  [1,-1,-1,-1,2,2],
  [1,-1,-1,1,3,-3],
  [1,-1,-1,-2,3,0],
  [1,-1,-1,1,-1,1],
  [1,-1,-1,0,-1,2],
  [1,-1,-1,1,1,-3],
  [1,-1,-1,1,-1,-1],
  [1,-1,-1,-3,1,1],
  [1,-1,-1,-2,-1,2],
  [1,-1,-1,-1,0,-2],
  [1,-1,-1,-1,-1,-1],
  [1,-1,-1,-2,-1,0],
  [1,0,-2,3,1,-1],
  [1,0,-2,-1,3,-1],
  [1,0,-2,1,-1,-1],
  [-2,-2,1,0,2,-1],
  [-2,-2,1,2,0,-1],
  [-2,-2,1,0,2,-3],
  [-2,-2,1,2,0,-3],
  [-2,-2,1,-2,0,-1],
  [-2,-2,1,0,-2,-1],
  [-2,-1,0,1,-1,1],
  [-2,-1,0,-1,-1,1],
  [-2,-1,0,1,-1,-3],
  [-1,-2,0,-1,1,1],
  [-1,-2,0,-1,-1,1],
  [-1,-2,0,-1,1,-3],
  [-1,-1,-1,2,3,-2],
  [-1,-1,-1,3,2,-2],
  [-1,-1,-1,1,3,-1],
  [-1,-1,-1,3,1,-1],
  [-1,-1,-1,1,1,1],
  [-1,-1,-1,1,3,-3],
  [-1,-1,-1,3,1,-3],
  [-1,-1,-1,0,3,-2],
  [-1,-1,-1,3,0,-2],
  [-1,-1,-1,-1,2,0],
  [-1,-1,-1,2,-1,0],
  [-1,-1,-1,-1,1,1],
  [-1,-1,-1,1,-1,1],
  [-1,-1,-1,-1,2,-2],
  [-1,-1,-1,2,-1,-2],
  [-1,-1,-1,-1,-1,1],
  [-1,-1,-1,-1,0,-2],
  [-1,-1,-1,0,-1,-2],
  [-1,-1,-1,-1,-1,-1]]

def P5 : List (List Int) := [
  [1,1,1,1,1,1,1],
  [1,1,1,1,1,-1,-1],
  [1,1,1,-1,1,-1,-1],
  [1,1,1,1,-1,-1,-1],
  [1,2,0,1,1,-1,-1],
  [1,2,0,1,-1,-1,-1],
  [2,1,0,1,1,-1,-1],
  [2,1,0,-1,1,-1,-1],
  [-1,0,2,-1,1,1,1],
  [-1,1,1,1,1,1,1],
  [-1,1,1,-1,1,1,1],
  [-1,1,1,-1,1,-1,-1],
  [0,-1,2,1,-1,1,1],
  [1,-1,1,1,1,1,1],
  [1,-1,1,1,-1,1,1],
  [1,-1,1,1,-1,-1,-1],
  [1,2,-2,1,-1,-1,-1],
  [2,1,-2,-1,1,-1,-1],
  [-2,-1,2,1,-1,1,1],
  [-1,-2,2,-1,1,1,1],
  [-1,1,-1,-1,1,1,1],
  [-1,1,-1,-1,1,-1,-1],
  [-1,1,-1,-1,-1,-1,-1],
  [0,1,-2,-1,1,-1,-1],
  [1,-1,-1,1,-1,1,1],
  [1,-1,-1,1,-1,-1,-1],
  [1,-1,-1,-1,-1,-1,-1],
  [1,0,-2,1,-1,-1,-1],
  [-2,-1,0,1,-1,1,1],
  [-2,-1,0,-1,-1,1,1],
  [-1,-2,0,-1,1,1,1],
  [-1,-2,0,-1,-1,1,1],
  [-1,-1,-1,-1,1,1,1],
  [-1,-1,-1,1,-1,1,1],
  [-1,-1,-1,-1,-1,1,1],
  [-1,-1,-1,-1,-1,-1,-1]]

theorem pass3_exact : pass3 = P3 := by decide +kernel

-- Each kernel computation is confined to one fixed n=3 prefix.
theorem pass4_0 : (candidates4 [1,1,1]).filter valid4 = [[1,1,1,1,1,1],[1,1,1,0,1,2],[1,1,1,1,0,2],[1,1,1,1,1,-1],[1,1,1,-2,1,2],[1,1,1,1,-2,2],[1,1,1,-1,1,-1],[1,1,1,1,-1,-1],[1,1,1,-2,1,0],[1,1,1,1,-2,0],[1,1,1,-3,0,2],[1,1,1,0,-3,2],[1,1,1,-3,-1,3],[1,1,1,-1,-3,3],[1,1,1,-1,-1,-1],[1,1,1,-3,-1,1],[1,1,1,-1,-3,1],[1,1,1,-3,-2,2],[1,1,1,-2,-3,2]] := by decide +kernel
theorem pass4_1 : (candidates4 [1,2,0]).filter valid4 = [[1,2,0,1,-1,3],[1,2,0,1,1,-1],[1,2,0,1,-1,-1]] := by decide +kernel
theorem pass4_2 : (candidates4 [2,1,0]).filter valid4 = [[2,1,0,-1,1,3],[2,1,0,1,1,-1],[2,1,0,-1,1,-1]] := by decide +kernel
theorem pass4_3 : (candidates4 [2,2,-1]).filter valid4 = [[2,2,-1,0,2,1],[2,2,-1,2,0,1],[2,2,-1,-2,0,3],[2,2,-1,0,-2,3],[2,2,-1,-2,0,1],[2,2,-1,0,-2,1]] := by decide +kernel
theorem pass4_4 : (candidates4 [-1,0,2]).filter valid4 = [[-1,0,2,-1,1,1],[-1,0,2,1,-3,1],[-1,0,2,-3,-1,1]] := by decide +kernel
theorem pass4_5 : (candidates4 [-1,1,1]).filter valid4 = [[-1,1,1,2,1,0],[-1,1,1,1,1,1],[-1,1,1,1,0,2],[-1,1,1,2,1,-2],[-1,1,1,3,-1,-1],[-1,1,1,-1,1,1],[-1,1,1,-1,-1,3],[-1,1,1,0,1,-2],[-1,1,1,-1,1,-1],[-1,1,1,2,-3,0],[-1,1,1,-1,-3,3],[-1,1,1,1,-2,-2],[-1,1,1,1,-3,-1],[-1,1,1,-2,-3,2]] := by decide +kernel
theorem pass4_6 : (candidates4 [0,-1,2]).filter valid4 = [[0,-1,2,1,-1,1],[0,-1,2,-3,1,1],[0,-1,2,-1,-3,1]] := by decide +kernel
theorem pass4_7 : (candidates4 [0,2,-1]).filter valid4 = [[0,2,-1,2,2,-1],[0,2,-1,0,0,3],[0,2,-1,2,-2,-1]] := by decide +kernel
theorem pass4_8 : (candidates4 [1,-1,1]).filter valid4 = [[1,-1,1,1,2,0],[1,-1,1,1,1,1],[1,-1,1,0,1,2],[1,-1,1,1,2,-2],[1,-1,1,-1,3,-1],[1,-1,1,1,-1,1],[1,-1,1,-1,-1,3],[1,-1,1,1,0,-2],[1,-1,1,1,-1,-1],[1,-1,1,-3,2,0],[1,-1,1,-3,-1,3],[1,-1,1,-2,1,-2],[1,-1,1,-3,1,-1],[1,-1,1,-3,-2,2]] := by decide +kernel
theorem pass4_9 : (candidates4 [1,2,-2]).filter valid4 = [[1,2,-2,3,1,-1],[1,2,-2,1,-1,3],[1,2,-2,-1,-1,3],[1,2,-2,1,-1,-1]] := by decide +kernel
theorem pass4_10 : (candidates4 [2,0,-1]).filter valid4 = [[2,0,-1,2,2,-1],[2,0,-1,0,0,3],[2,0,-1,-2,2,-1]] := by decide +kernel
theorem pass4_11 : (candidates4 [2,1,-2]).filter valid4 = [[2,1,-2,1,3,-1],[2,1,-2,-1,1,3],[2,1,-2,-1,-1,3],[2,1,-2,-1,1,-1]] := by decide +kernel
theorem pass4_12 : (candidates4 [-2,-1,2]).filter valid4 = [[-2,-1,2,1,-1,1],[-2,-1,2,1,1,-3],[-2,-1,2,1,-1,-3],[-2,-1,2,-1,-3,1]] := by decide +kernel
theorem pass4_13 : (candidates4 [-2,0,1]).filter valid4 = [[-2,0,1,2,-2,1],[-2,0,1,0,0,-3],[-2,0,1,-2,-2,1]] := by decide +kernel
theorem pass4_14 : (candidates4 [-1,-2,2]).filter valid4 = [[-1,-2,2,-1,1,1],[-1,-2,2,1,1,-3],[-1,-2,2,-1,1,-3],[-1,-2,2,-3,-1,1]] := by decide +kernel
theorem pass4_15 : (candidates4 [-1,1,-1]).filter valid4 = [[-1,1,-1,3,2,-2],[-1,1,-1,3,-1,1],[-1,1,-1,2,-1,2],[-1,1,-1,3,1,-3],[-1,1,-1,3,-2,0],[-1,1,-1,-1,1,1],[-1,1,-1,-1,0,2],[-1,1,-1,1,1,-3],[-1,1,-1,-1,1,-1],[-1,1,-1,1,-3,1],[-1,1,-1,-1,-2,2],[-1,1,-1,0,-1,-2],[-1,1,-1,-1,-1,-1],[-1,1,-1,-1,-2,0]] := by decide +kernel
theorem pass4_16 : (candidates4 [0,-2,1]).filter valid4 = [[0,-2,1,-2,2,1],[0,-2,1,0,0,-3],[0,-2,1,-2,-2,1]] := by decide +kernel
theorem pass4_17 : (candidates4 [0,1,-2]).filter valid4 = [[0,1,-2,1,3,-1],[0,1,-2,3,-1,-1],[0,1,-2,-1,1,-1]] := by decide +kernel
theorem pass4_18 : (candidates4 [1,-1,-1]).filter valid4 = [[1,-1,-1,2,3,-2],[1,-1,-1,-1,3,1],[1,-1,-1,-1,2,2],[1,-1,-1,1,3,-3],[1,-1,-1,-2,3,0],[1,-1,-1,1,-1,1],[1,-1,-1,0,-1,2],[1,-1,-1,1,1,-3],[1,-1,-1,1,-1,-1],[1,-1,-1,-3,1,1],[1,-1,-1,-2,-1,2],[1,-1,-1,-1,0,-2],[1,-1,-1,-1,-1,-1],[1,-1,-1,-2,-1,0]] := by decide +kernel
theorem pass4_19 : (candidates4 [1,0,-2]).filter valid4 = [[1,0,-2,3,1,-1],[1,0,-2,-1,3,-1],[1,0,-2,1,-1,-1]] := by decide +kernel
theorem pass4_20 : (candidates4 [-2,-2,1]).filter valid4 = [[-2,-2,1,0,2,-1],[-2,-2,1,2,0,-1],[-2,-2,1,0,2,-3],[-2,-2,1,2,0,-3],[-2,-2,1,-2,0,-1],[-2,-2,1,0,-2,-1]] := by decide +kernel
theorem pass4_21 : (candidates4 [-2,-1,0]).filter valid4 = [[-2,-1,0,1,-1,1],[-2,-1,0,-1,-1,1],[-2,-1,0,1,-1,-3]] := by decide +kernel
theorem pass4_22 : (candidates4 [-1,-2,0]).filter valid4 = [[-1,-2,0,-1,1,1],[-1,-2,0,-1,-1,1],[-1,-2,0,-1,1,-3]] := by decide +kernel
theorem pass4_23 : (candidates4 [-1,-1,-1]).filter valid4 = [[-1,-1,-1,2,3,-2],[-1,-1,-1,3,2,-2],[-1,-1,-1,1,3,-1],[-1,-1,-1,3,1,-1],[-1,-1,-1,1,1,1],[-1,-1,-1,1,3,-3],[-1,-1,-1,3,1,-3],[-1,-1,-1,0,3,-2],[-1,-1,-1,3,0,-2],[-1,-1,-1,-1,2,0],[-1,-1,-1,2,-1,0],[-1,-1,-1,-1,1,1],[-1,-1,-1,1,-1,1],[-1,-1,-1,-1,2,-2],[-1,-1,-1,2,-1,-2],[-1,-1,-1,-1,-1,1],[-1,-1,-1,-1,0,-2],[-1,-1,-1,0,-1,-2],[-1,-1,-1,-1,-1,-1]] := by decide +kernel

theorem pass4_exact : pass4 = P4 := by
  rw [pass4, pass3_exact]
  simp only [P3, List.flatMap_cons, List.flatMap_nil, pass4_0, pass4_1, pass4_2, pass4_3, pass4_4, pass4_5, pass4_6, pass4_7, pass4_8, pass4_9, pass4_10, pass4_11, pass4_12, pass4_13, pass4_14, pass4_15, pass4_16, pass4_17, pass4_18, pass4_19, pass4_20, pass4_21, pass4_22, pass4_23]
  rfl

theorem pass5_0 : (candidates5 [1,1,1,1,1,1]).filter valid5 = [[1,1,1,1,1,1,1]] := by decide +kernel
theorem pass5_1 : (candidates5 [1,1,1,0,1,2]).filter valid5 = [] := by decide +kernel
theorem pass5_2 : (candidates5 [1,1,1,1,0,2]).filter valid5 = [] := by decide +kernel
theorem pass5_3 : (candidates5 [1,1,1,1,1,-1]).filter valid5 = [[1,1,1,1,1,-1,-1]] := by decide +kernel
theorem pass5_4 : (candidates5 [1,1,1,-2,1,2]).filter valid5 = [] := by decide +kernel
theorem pass5_5 : (candidates5 [1,1,1,1,-2,2]).filter valid5 = [] := by decide +kernel
theorem pass5_6 : (candidates5 [1,1,1,-1,1,-1]).filter valid5 = [[1,1,1,-1,1,-1,-1]] := by decide +kernel
theorem pass5_7 : (candidates5 [1,1,1,1,-1,-1]).filter valid5 = [[1,1,1,1,-1,-1,-1]] := by decide +kernel
theorem pass5_8 : (candidates5 [1,1,1,-2,1,0]).filter valid5 = [] := by decide +kernel
theorem pass5_9 : (candidates5 [1,1,1,1,-2,0]).filter valid5 = [] := by decide +kernel
theorem pass5_10 : (candidates5 [1,1,1,-3,0,2]).filter valid5 = [] := by decide +kernel
theorem pass5_11 : (candidates5 [1,1,1,0,-3,2]).filter valid5 = [] := by decide +kernel
theorem pass5_12 : (candidates5 [1,1,1,-3,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_13 : (candidates5 [1,1,1,-1,-3,3]).filter valid5 = [] := by decide +kernel
theorem pass5_14 : (candidates5 [1,1,1,-1,-1,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_15 : (candidates5 [1,1,1,-3,-1,1]).filter valid5 = [] := by decide +kernel
theorem pass5_16 : (candidates5 [1,1,1,-1,-3,1]).filter valid5 = [] := by decide +kernel
theorem pass5_17 : (candidates5 [1,1,1,-3,-2,2]).filter valid5 = [] := by decide +kernel
theorem pass5_18 : (candidates5 [1,1,1,-2,-3,2]).filter valid5 = [] := by decide +kernel
theorem pass5_19 : (candidates5 [1,2,0,1,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_20 : (candidates5 [1,2,0,1,1,-1]).filter valid5 = [[1,2,0,1,1,-1,-1]] := by decide +kernel
theorem pass5_21 : (candidates5 [1,2,0,1,-1,-1]).filter valid5 = [[1,2,0,1,-1,-1,-1]] := by decide +kernel
theorem pass5_22 : (candidates5 [2,1,0,-1,1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_23 : (candidates5 [2,1,0,1,1,-1]).filter valid5 = [[2,1,0,1,1,-1,-1]] := by decide +kernel
theorem pass5_24 : (candidates5 [2,1,0,-1,1,-1]).filter valid5 = [[2,1,0,-1,1,-1,-1]] := by decide +kernel
theorem pass5_25 : (candidates5 [2,2,-1,0,2,1]).filter valid5 = [] := by decide +kernel
theorem pass5_26 : (candidates5 [2,2,-1,2,0,1]).filter valid5 = [] := by decide +kernel
theorem pass5_27 : (candidates5 [2,2,-1,-2,0,3]).filter valid5 = [] := by decide +kernel
theorem pass5_28 : (candidates5 [2,2,-1,0,-2,3]).filter valid5 = [] := by decide +kernel
theorem pass5_29 : (candidates5 [2,2,-1,-2,0,1]).filter valid5 = [] := by decide +kernel
theorem pass5_30 : (candidates5 [2,2,-1,0,-2,1]).filter valid5 = [] := by decide +kernel
theorem pass5_31 : (candidates5 [-1,0,2,-1,1,1]).filter valid5 = [[-1,0,2,-1,1,1,1]] := by decide +kernel
theorem pass5_32 : (candidates5 [-1,0,2,1,-3,1]).filter valid5 = [] := by decide +kernel
theorem pass5_33 : (candidates5 [-1,0,2,-3,-1,1]).filter valid5 = [] := by decide +kernel
theorem pass5_34 : (candidates5 [-1,1,1,2,1,0]).filter valid5 = [] := by decide +kernel
theorem pass5_35 : (candidates5 [-1,1,1,1,1,1]).filter valid5 = [[-1,1,1,1,1,1,1]] := by decide +kernel
theorem pass5_36 : (candidates5 [-1,1,1,1,0,2]).filter valid5 = [] := by decide +kernel
theorem pass5_37 : (candidates5 [-1,1,1,2,1,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_38 : (candidates5 [-1,1,1,3,-1,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_39 : (candidates5 [-1,1,1,-1,1,1]).filter valid5 = [[-1,1,1,-1,1,1,1]] := by decide +kernel
theorem pass5_40 : (candidates5 [-1,1,1,-1,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_41 : (candidates5 [-1,1,1,0,1,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_42 : (candidates5 [-1,1,1,-1,1,-1]).filter valid5 = [[-1,1,1,-1,1,-1,-1]] := by decide +kernel
theorem pass5_43 : (candidates5 [-1,1,1,2,-3,0]).filter valid5 = [] := by decide +kernel
theorem pass5_44 : (candidates5 [-1,1,1,-1,-3,3]).filter valid5 = [] := by decide +kernel
theorem pass5_45 : (candidates5 [-1,1,1,1,-2,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_46 : (candidates5 [-1,1,1,1,-3,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_47 : (candidates5 [-1,1,1,-2,-3,2]).filter valid5 = [] := by decide +kernel
theorem pass5_48 : (candidates5 [0,-1,2,1,-1,1]).filter valid5 = [[0,-1,2,1,-1,1,1]] := by decide +kernel
theorem pass5_49 : (candidates5 [0,-1,2,-3,1,1]).filter valid5 = [] := by decide +kernel
theorem pass5_50 : (candidates5 [0,-1,2,-1,-3,1]).filter valid5 = [] := by decide +kernel
theorem pass5_51 : (candidates5 [0,2,-1,2,2,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_52 : (candidates5 [0,2,-1,0,0,3]).filter valid5 = [] := by decide +kernel
theorem pass5_53 : (candidates5 [0,2,-1,2,-2,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_54 : (candidates5 [1,-1,1,1,2,0]).filter valid5 = [] := by decide +kernel
theorem pass5_55 : (candidates5 [1,-1,1,1,1,1]).filter valid5 = [[1,-1,1,1,1,1,1]] := by decide +kernel
theorem pass5_56 : (candidates5 [1,-1,1,0,1,2]).filter valid5 = [] := by decide +kernel
theorem pass5_57 : (candidates5 [1,-1,1,1,2,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_58 : (candidates5 [1,-1,1,-1,3,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_59 : (candidates5 [1,-1,1,1,-1,1]).filter valid5 = [[1,-1,1,1,-1,1,1]] := by decide +kernel
theorem pass5_60 : (candidates5 [1,-1,1,-1,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_61 : (candidates5 [1,-1,1,1,0,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_62 : (candidates5 [1,-1,1,1,-1,-1]).filter valid5 = [[1,-1,1,1,-1,-1,-1]] := by decide +kernel
theorem pass5_63 : (candidates5 [1,-1,1,-3,2,0]).filter valid5 = [] := by decide +kernel
theorem pass5_64 : (candidates5 [1,-1,1,-3,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_65 : (candidates5 [1,-1,1,-2,1,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_66 : (candidates5 [1,-1,1,-3,1,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_67 : (candidates5 [1,-1,1,-3,-2,2]).filter valid5 = [] := by decide +kernel
theorem pass5_68 : (candidates5 [1,2,-2,3,1,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_69 : (candidates5 [1,2,-2,1,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_70 : (candidates5 [1,2,-2,-1,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_71 : (candidates5 [1,2,-2,1,-1,-1]).filter valid5 = [[1,2,-2,1,-1,-1,-1]] := by decide +kernel
theorem pass5_72 : (candidates5 [2,0,-1,2,2,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_73 : (candidates5 [2,0,-1,0,0,3]).filter valid5 = [] := by decide +kernel
theorem pass5_74 : (candidates5 [2,0,-1,-2,2,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_75 : (candidates5 [2,1,-2,1,3,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_76 : (candidates5 [2,1,-2,-1,1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_77 : (candidates5 [2,1,-2,-1,-1,3]).filter valid5 = [] := by decide +kernel
theorem pass5_78 : (candidates5 [2,1,-2,-1,1,-1]).filter valid5 = [[2,1,-2,-1,1,-1,-1]] := by decide +kernel
theorem pass5_79 : (candidates5 [-2,-1,2,1,-1,1]).filter valid5 = [[-2,-1,2,1,-1,1,1]] := by decide +kernel
theorem pass5_80 : (candidates5 [-2,-1,2,1,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_81 : (candidates5 [-2,-1,2,1,-1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_82 : (candidates5 [-2,-1,2,-1,-3,1]).filter valid5 = [] := by decide +kernel
theorem pass5_83 : (candidates5 [-2,0,1,2,-2,1]).filter valid5 = [] := by decide +kernel
theorem pass5_84 : (candidates5 [-2,0,1,0,0,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_85 : (candidates5 [-2,0,1,-2,-2,1]).filter valid5 = [] := by decide +kernel
theorem pass5_86 : (candidates5 [-1,-2,2,-1,1,1]).filter valid5 = [[-1,-2,2,-1,1,1,1]] := by decide +kernel
theorem pass5_87 : (candidates5 [-1,-2,2,1,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_88 : (candidates5 [-1,-2,2,-1,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_89 : (candidates5 [-1,-2,2,-3,-1,1]).filter valid5 = [] := by decide +kernel
theorem pass5_90 : (candidates5 [-1,1,-1,3,2,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_91 : (candidates5 [-1,1,-1,3,-1,1]).filter valid5 = [] := by decide +kernel
theorem pass5_92 : (candidates5 [-1,1,-1,2,-1,2]).filter valid5 = [] := by decide +kernel
theorem pass5_93 : (candidates5 [-1,1,-1,3,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_94 : (candidates5 [-1,1,-1,3,-2,0]).filter valid5 = [] := by decide +kernel
theorem pass5_95 : (candidates5 [-1,1,-1,-1,1,1]).filter valid5 = [[-1,1,-1,-1,1,1,1]] := by decide +kernel
theorem pass5_96 : (candidates5 [-1,1,-1,-1,0,2]).filter valid5 = [] := by decide +kernel
theorem pass5_97 : (candidates5 [-1,1,-1,1,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_98 : (candidates5 [-1,1,-1,-1,1,-1]).filter valid5 = [[-1,1,-1,-1,1,-1,-1]] := by decide +kernel
theorem pass5_99 : (candidates5 [-1,1,-1,1,-3,1]).filter valid5 = [] := by decide +kernel
theorem pass5_100 : (candidates5 [-1,1,-1,-1,-2,2]).filter valid5 = [] := by decide +kernel
theorem pass5_101 : (candidates5 [-1,1,-1,0,-1,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_102 : (candidates5 [-1,1,-1,-1,-1,-1]).filter valid5 = [[-1,1,-1,-1,-1,-1,-1]] := by decide +kernel
theorem pass5_103 : (candidates5 [-1,1,-1,-1,-2,0]).filter valid5 = [] := by decide +kernel
theorem pass5_104 : (candidates5 [0,-2,1,-2,2,1]).filter valid5 = [] := by decide +kernel
theorem pass5_105 : (candidates5 [0,-2,1,0,0,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_106 : (candidates5 [0,-2,1,-2,-2,1]).filter valid5 = [] := by decide +kernel
theorem pass5_107 : (candidates5 [0,1,-2,1,3,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_108 : (candidates5 [0,1,-2,3,-1,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_109 : (candidates5 [0,1,-2,-1,1,-1]).filter valid5 = [[0,1,-2,-1,1,-1,-1]] := by decide +kernel
theorem pass5_110 : (candidates5 [1,-1,-1,2,3,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_111 : (candidates5 [1,-1,-1,-1,3,1]).filter valid5 = [] := by decide +kernel
theorem pass5_112 : (candidates5 [1,-1,-1,-1,2,2]).filter valid5 = [] := by decide +kernel
theorem pass5_113 : (candidates5 [1,-1,-1,1,3,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_114 : (candidates5 [1,-1,-1,-2,3,0]).filter valid5 = [] := by decide +kernel
theorem pass5_115 : (candidates5 [1,-1,-1,1,-1,1]).filter valid5 = [[1,-1,-1,1,-1,1,1]] := by decide +kernel
theorem pass5_116 : (candidates5 [1,-1,-1,0,-1,2]).filter valid5 = [] := by decide +kernel
theorem pass5_117 : (candidates5 [1,-1,-1,1,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_118 : (candidates5 [1,-1,-1,1,-1,-1]).filter valid5 = [[1,-1,-1,1,-1,-1,-1]] := by decide +kernel
theorem pass5_119 : (candidates5 [1,-1,-1,-3,1,1]).filter valid5 = [] := by decide +kernel
theorem pass5_120 : (candidates5 [1,-1,-1,-2,-1,2]).filter valid5 = [] := by decide +kernel
theorem pass5_121 : (candidates5 [1,-1,-1,-1,0,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_122 : (candidates5 [1,-1,-1,-1,-1,-1]).filter valid5 = [[1,-1,-1,-1,-1,-1,-1]] := by decide +kernel
theorem pass5_123 : (candidates5 [1,-1,-1,-2,-1,0]).filter valid5 = [] := by decide +kernel
theorem pass5_124 : (candidates5 [1,0,-2,3,1,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_125 : (candidates5 [1,0,-2,-1,3,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_126 : (candidates5 [1,0,-2,1,-1,-1]).filter valid5 = [[1,0,-2,1,-1,-1,-1]] := by decide +kernel
theorem pass5_127 : (candidates5 [-2,-2,1,0,2,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_128 : (candidates5 [-2,-2,1,2,0,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_129 : (candidates5 [-2,-2,1,0,2,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_130 : (candidates5 [-2,-2,1,2,0,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_131 : (candidates5 [-2,-2,1,-2,0,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_132 : (candidates5 [-2,-2,1,0,-2,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_133 : (candidates5 [-2,-1,0,1,-1,1]).filter valid5 = [[-2,-1,0,1,-1,1,1]] := by decide +kernel
theorem pass5_134 : (candidates5 [-2,-1,0,-1,-1,1]).filter valid5 = [[-2,-1,0,-1,-1,1,1]] := by decide +kernel
theorem pass5_135 : (candidates5 [-2,-1,0,1,-1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_136 : (candidates5 [-1,-2,0,-1,1,1]).filter valid5 = [[-1,-2,0,-1,1,1,1]] := by decide +kernel
theorem pass5_137 : (candidates5 [-1,-2,0,-1,-1,1]).filter valid5 = [[-1,-2,0,-1,-1,1,1]] := by decide +kernel
theorem pass5_138 : (candidates5 [-1,-2,0,-1,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_139 : (candidates5 [-1,-1,-1,2,3,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_140 : (candidates5 [-1,-1,-1,3,2,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_141 : (candidates5 [-1,-1,-1,1,3,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_142 : (candidates5 [-1,-1,-1,3,1,-1]).filter valid5 = [] := by decide +kernel
theorem pass5_143 : (candidates5 [-1,-1,-1,1,1,1]).filter valid5 = [] := by decide +kernel
theorem pass5_144 : (candidates5 [-1,-1,-1,1,3,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_145 : (candidates5 [-1,-1,-1,3,1,-3]).filter valid5 = [] := by decide +kernel
theorem pass5_146 : (candidates5 [-1,-1,-1,0,3,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_147 : (candidates5 [-1,-1,-1,3,0,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_148 : (candidates5 [-1,-1,-1,-1,2,0]).filter valid5 = [] := by decide +kernel
theorem pass5_149 : (candidates5 [-1,-1,-1,2,-1,0]).filter valid5 = [] := by decide +kernel
theorem pass5_150 : (candidates5 [-1,-1,-1,-1,1,1]).filter valid5 = [[-1,-1,-1,-1,1,1,1]] := by decide +kernel
theorem pass5_151 : (candidates5 [-1,-1,-1,1,-1,1]).filter valid5 = [[-1,-1,-1,1,-1,1,1]] := by decide +kernel
theorem pass5_152 : (candidates5 [-1,-1,-1,-1,2,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_153 : (candidates5 [-1,-1,-1,2,-1,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_154 : (candidates5 [-1,-1,-1,-1,-1,1]).filter valid5 = [[-1,-1,-1,-1,-1,1,1]] := by decide +kernel
theorem pass5_155 : (candidates5 [-1,-1,-1,-1,0,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_156 : (candidates5 [-1,-1,-1,0,-1,-2]).filter valid5 = [] := by decide +kernel
theorem pass5_157 : (candidates5 [-1,-1,-1,-1,-1,-1]).filter valid5 = [[-1,-1,-1,-1,-1,-1,-1]] := by decide +kernel

theorem pass5_exact : pass5 = P5 := by
  rw [pass5, pass4_exact]
  simp only [P4, List.flatMap_cons, List.flatMap_nil, pass5_0, pass5_1, pass5_2, pass5_3, pass5_4, pass5_5, pass5_6, pass5_7, pass5_8, pass5_9, pass5_10, pass5_11, pass5_12, pass5_13, pass5_14, pass5_15, pass5_16, pass5_17, pass5_18, pass5_19, pass5_20, pass5_21, pass5_22, pass5_23, pass5_24, pass5_25, pass5_26, pass5_27, pass5_28, pass5_29, pass5_30, pass5_31, pass5_32, pass5_33, pass5_34, pass5_35, pass5_36, pass5_37, pass5_38, pass5_39, pass5_40, pass5_41, pass5_42, pass5_43, pass5_44, pass5_45, pass5_46, pass5_47, pass5_48, pass5_49, pass5_50, pass5_51, pass5_52, pass5_53, pass5_54, pass5_55, pass5_56, pass5_57, pass5_58, pass5_59, pass5_60, pass5_61, pass5_62, pass5_63, pass5_64, pass5_65, pass5_66, pass5_67, pass5_68, pass5_69, pass5_70, pass5_71, pass5_72, pass5_73, pass5_74, pass5_75, pass5_76, pass5_77, pass5_78, pass5_79, pass5_80, pass5_81, pass5_82, pass5_83, pass5_84, pass5_85, pass5_86, pass5_87, pass5_88, pass5_89, pass5_90, pass5_91, pass5_92, pass5_93, pass5_94, pass5_95, pass5_96, pass5_97, pass5_98, pass5_99, pass5_100, pass5_101, pass5_102, pass5_103, pass5_104, pass5_105, pass5_106, pass5_107, pass5_108, pass5_109, pass5_110, pass5_111, pass5_112, pass5_113, pass5_114, pass5_115, pass5_116, pass5_117, pass5_118, pass5_119, pass5_120, pass5_121, pass5_122, pass5_123, pass5_124, pass5_125, pass5_126, pass5_127, pass5_128, pass5_129, pass5_130, pass5_131, pass5_132, pass5_133, pass5_134, pass5_135, pass5_136, pass5_137, pass5_138, pass5_139, pass5_140, pass5_141, pass5_142, pass5_143, pass5_144, pass5_145, pass5_146, pass5_147, pass5_148, pass5_149, pass5_150, pass5_151, pass5_152, pass5_153, pass5_154, pass5_155, pass5_156, pass5_157]
  rfl

def normal : List (List Int) := [
  [-2,-1,0,-1,-1,1,1],
  [-2,-1,0,1,-1,1,1],
  [-2,-1,2,1,-1,1,1],
  [-1,-2,0,-1,-1,1,1],
  [-1,-2,0,-1,1,1,1],
  [-1,-2,2,-1,1,1,1],
  [-1,-1,-1,-1,-1,1,1],
  [-1,-1,-1,-1,1,1,1],
  [-1,-1,-1,1,-1,1,1],
  [-1,0,2,-1,1,1,1],
  [-1,1,-1,-1,1,1,1],
  [-1,1,1,-1,1,1,1],
  [-1,1,1,1,1,1,1],
  [0,-1,2,1,-1,1,1],
  [1,-1,-1,1,-1,1,1],
  [1,-1,1,1,-1,1,1],
  [1,-1,1,1,1,1,1],
  [1,1,1,1,1,1,1]]

def complement (w : List Int) : List Int := w.map (- ·)

theorem classification : P5.length = 36 ∧
    P5.all (fun w => normal.contains w || (normal.map complement).contains w) = true ∧
    normal.length = 18 ∧ (normal.map complement).all P5.contains = true ∧ normal.all P5.contains = true := by decide +kernel

theorem finite_counts : pass3.length = 24 ∧ pass4.length = 158 ∧ pass5.length = 36 := by
  rw [pass3_exact, pass4_exact, pass5_exact]
  decide +kernel

/-- The selected word values determine all weights at each stage. -/
theorem reconstruct3 (g h j a b c : Int)
    (ha : 2*a-3 = -g-h-j) (hb : 2*b-3 = g-h-j) (hc : 2*c-3 = -g+h-j) :
    interp3 a b c = [g,h,j] := by
  have hg : b-a = g := by omega
  have hh : c-a = h := by omega
  simp [interp3, hg, hh]
  omega

theorem reconstruct4 (g h j e f d a b c : Int)
    (ha : 2*a-6 = -g-h-j-e-f-d)
    (hb : 2*b-6 = -g-h-j-e-f+d)
    (hc : 2*c-6 = g-h-j+e-f-d) :
    interp4 [g,h,j] a b c = [g,h,j,e,f,d] := by
  have hd : b-a = d := by omega
  have he : c-a-g = e := by omega
  simp [interp4, hd, he]
  omega

theorem reconstruct5 (g h j e f d v a : Int)
    (ha : 2*a-10 = -g-h-j-2*e-2*f-2*d-v) :
    interp5 [g,h,j,e,f,d] a = [g,h,j,e,f,d,v] := by
  simp [interp5]
  omega

theorem mem_values (m : Nat) (a : Int) (h0 : 0 ≤ a) (hm : a ≤ Int.ofNat m) :
    a ∈ values m := by
  have h : Int.ofNat a.toNat = a := Int.toNat_of_nonneg h0
  apply List.mem_map.mpr
  refine ⟨a.toNat, List.mem_range.mpr ?_, h⟩
  exact Nat.lt_succ_of_le (Int.toNat_le.mpr (by simpa only [Int.ofNat_eq_coe] using hm))

theorem mem_triples (m : Nat) (a b c : Int)
    (ha : a ∈ values m) (hb : b ∈ values m) (hc : c ∈ values m) :
    (a,b,c) ∈ triples m := by
  apply List.mem_flatMap.mpr
  refine ⟨a,ha,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨b,hb,?_⟩
  exact List.mem_map.mpr ⟨c,hc,rfl⟩

/-- Exhaustiveness for every integral seven-weight model with the Mahonian
values on the interpolation words and the three exact finite histograms.
The manuscript derives these hypotheses directly from real anchored input. -/
theorem exhaustive (g h j e f d v : Int)
    (a3 b3 c3 a4 b4 c4 a5 : Int)
    (ha3 : a3 ∈ values 3) (hb3 : b3 ∈ values 3) (hc3 : c3 ∈ values 3)
    (ha4 : a4 ∈ values 6) (hb4 : b4 ∈ values 6) (hc4 : c4 ∈ values 6)
    (ha5 : a5 ∈ values 10)
    (r3a : 2*a3-3 = -g-h-j) (r3b : 2*b3-3 = g-h-j) (r3c : 2*c3-3 = -g+h-j)
    (r4a : 2*a4-6 = -g-h-j-e-f-d) (r4b : 2*b4-6 = -g-h-j-e-f+d)
    (r4c : 2*c4-6 = g-h-j+e-f-d)
    (r5a : 2*a5-10 = -g-h-j-2*e-2*f-2*d-v)
    (t3 : valid3 [g,h,j] = true) (t4 : valid4 [g,h,j,e,f,d] = true)
    (t5 : valid5 [g,h,j,e,f,d,v] = true) : [g,h,j,e,f,d,v] ∈ P5 := by
  have m3 : [g,h,j] ∈ pass3 := by
    apply List.mem_filter.mpr
    refine ⟨?_, t3⟩
    exact List.mem_map.mpr ⟨(a3,b3,c3),mem_triples 3 _ _ _ ha3 hb3 hc3,reconstruct3 _ _ _ _ _ _ r3a r3b r3c⟩
  have m4 : [g,h,j,e,f,d] ∈ pass4 := by
    apply List.mem_flatMap.mpr
    refine ⟨[g,h,j],m3,List.mem_filter.mpr ⟨?_,t4⟩⟩
    exact List.mem_map.mpr ⟨(a4,b4,c4),mem_triples 6 _ _ _ ha4 hb4 hc4,reconstruct4 _ _ _ _ _ _ _ _ _ r4a r4b r4c⟩
  have m5 : [g,h,j,e,f,d,v] ∈ pass5 := by
    apply List.mem_flatMap.mpr
    refine ⟨[g,h,j,e,f,d],m4,List.mem_filter.mpr ⟨?_,t5⟩⟩
    exact List.mem_map.mpr ⟨a5,ha5,reconstruct5 _ _ _ _ _ _ _ _ r5a⟩
  rwa [pass5_exact] at m5

#print axioms rows3
#print axioms rows4
#print axioms rows5
#print axioms pass3_exact
#print axioms pass4_exact
#print axioms pass5_exact
#print axioms classification
#print axioms exhaustive

end AnchoredTwo47
