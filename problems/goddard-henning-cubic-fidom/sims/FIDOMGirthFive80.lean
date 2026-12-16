import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FIDOMGirthFive80

abbrev Pattern := Nat × List Nat
abbrev Adj := Array Nat

def bit (i : Nat) : Nat := 1 <<< i
def members (n m : Nat) : List Nat := (List.range n).filter (fun i => m.testBit i)
def byteCounts : Array Nat := (List.range 256 |>.map (fun i => (members 8 i).length)).toArray
def count (m : Nat) : Nat := byteCounts[m &&& 255]! + byteCounts[(m >>> 8) &&& 255]! + byteCounts[(m >>> 16) &&& 255]!
def edge (a : Adj) (i j : Nat) : Adj :=
  (a.set! i (a[i]! ||| bit j)).set! j (a[j]! ||| bit i)
def coreTree : Adj := Id.run do
  let mut a := Array.replicate 22 0
  for i in [0,1,2] do
    a := edge a 0 (i+1)
    a := edge a (i+1) (2*i+4)
    a := edge a (i+1) (2*i+5)
  return a

def pairs : List (Nat × Nat) := (List.range 6).flatMap (fun i => ((List.range 6).filter (i < ·)).map (i, ·))
def pairIndex (i j : Nat) : Nat := i*(11-i)/2 + j-i-1

def graph (p : Pattern) : Adj := Id.run do
  let mut a := coreTree
  for (i,j) in pairs do
    if p.1.testBit (pairIndex i j) then a := edge a (i+4) (j+4)
  for (m,j) in p.2.zipIdx do
    for k in members 6 m do
      a := edge a (k+4) (j+10)
  return a

-- A factor of 22! pads every local neighborhood to the same size.
def fac : Nat := 1124000727777607680000

def subsets : Array (List Nat) := (List.range 1024 |>.map (members 10)).toArray
def weights : Array Int := (List.range 1024 |>.map (fun s =>
    let k := ([0,1,2] : List Nat).countP (fun i => (s &&& (3 <<< (4+2*i))) != 0)
    let w : Int := ([30,-6,3,-3] : List Int)[k]!
    if (members 10 s).length % 2 == 0 then w else -w)).toArray

def compute (a : Adj) : Int := Id.run do
  let mut ps : Array Nat := #[fac]
  let mut ns : Array Nat := #[0]
  let mut independent : Array Bool := #[true]
  let mut result : Int := 15 * (fac : Int) + 30 * (fac : Int)
  for s in List.range 1023 do
    let s := s+1
    let vs := subsets[s]!
    let v := vs.head!
    let t := s-bit v
    let n := ns[t]! ||| a[v]!
    let ok := independent[t]! && (a[v]! &&& t == 0)
    ns := ns.push n
    independent := independent.push ok
    let z := if ok then (vs.foldl (fun w i => w + ps[s-bit i]!) 0) / (vs.length+count n) else 0
    ps := ps.push z
    result := result + weights[s]! * (z : Int)
  return result

def bound (p : Pattern) : Bool := compute (graph p) * 58800 <= 23479 * 60 * (fac : Int)

def extremal : Pattern := (0, [21,26,38,41])
-- A different exhaustive generator, using only adjacency masks and remaining degree.
def permitted (a : Adj) (i j : Nat) : Bool :=
  !(a[i]!.testBit j) && (a[i]! &&& a[j]! == 0) &&
  (members 22 a[i]!).all (fun k => a[k]! &&& a[j]! == 0)

def free (a : Adj) (i : Nat) : Nat := 3 - count a[i+4]!

def attach (a : Adj) (j : Nat) (ks : List Nat) : Option Adj :=
  ks.foldlM (fun b k => if free b k > 0 && permitted b (k+4) j then some (edge b (k+4) j) else none) a

-- At the least index with unfilled degree, choose successive incident leaf
-- masks in nondecreasing order until that index is saturated.
def leafGraphs (fuel : Nat) (a : Adj) (j lower : Nat) : List Adj :=
  match (List.range 6).find? (fun i => free a i > 0) with
  | none => [a]
  | some i => match fuel with
    | 0 => []
    | f+1 => (List.range 63).flatMap (fun x =>
      let m := x+1
      let ks := members 6 m
      if m >= lower && ks.head! == i && ks.length <= 3 then
        match attach a j ks with
        | none => []
        | some b => leafGraphs f b (j+1) (if free b i > 0 then m else 1)
      else [])

def innerGraphs (a : Adj) : List (Nat × Nat) → List Adj
  | [] => leafGraphs 12 a 10 1
  | (i,j)::es => innerGraphs a es ++
      (if free a i > 0 && free a j > 0 && permitted a (i+4) (j+4)
      then innerGraphs (edge a (i+4) (j+4)) es else [])

def allGraphs : List Adj := innerGraphs coreTree (pairs.filter (fun (i,j) => i/2 != j/2))

def census : Nat × Int := allGraphs.foldl (fun (k,m) a => (k+1,max m (compute a))) (0,0)

-- Small identities kernel-checked independently of the executable census.
def penalty (d : Nat) : Int := [60,45,36,30][d]!
def choose (n k : Nat) : Nat := if k > n then 0 else (List.range k).foldl (fun a i => a*(n-i)) 1 / (List.range k).foldl (fun a i => a*(i+1)) 1

theorem multilinear_coefficients : ∀ d : Fin 4,
  penalty d.val = 60 - 15*(d.val : Int) + 6*(choose d.val 2 : Int) - 3*(choose d.val 3 : Int) := by decide +kernel

theorem strict_bound : 23479*5 < 58800*2 := by decide

theorem exact_denominator : fac = (List.range 22).foldl (fun a i => a*(i+1)) 1 := by decide +kernel

theorem maximum_arithmetic : (26928992946418827264000 : Int) * 58800 = 23479 * 60 * (fac : Int) := by decide +kernel

#print axioms multilinear_coefficients
#print axioms strict_bound
#print axioms exact_denominator
#print axioms maximum_arithmetic

end FIDOMGirthFive80

-- Run `lean --run FIDOMGirthFive80.lean` to replay the whole exact census.
def main : IO Unit := do
  let (k,m) := FIDOMGirthFive80.census
  IO.println s!"patterns {k}, max numerator {m}, denominator {60*FIDOMGirthFive80.fac}"
  if k != 17058 || m != 26928992946418827264000 then
    throw (IO.userError "census disagrees with certified arithmetic target")
