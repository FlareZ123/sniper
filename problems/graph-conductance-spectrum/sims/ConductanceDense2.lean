import Std

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace Dense2

structure Comp where
  size : Nat
  cyc : Bool
  deriving Repr, BEq, DecidableEq

def code (c : Comp) : Nat := 2*(c.size-1) + c.cyc.toNat

def types (n : Nat) : List Comp :=
  (List.range n).flatMap fun i =>
    let l := i+1
    if l < 3 then [⟨l,false⟩] else [⟨l,false⟩,⟨l,true⟩]

def enumAux : Nat → Nat → Nat → List (List Comp)
  | 0, rem, _ => if rem == 0 then [[]] else []
  | fuel+1, rem, lo => if rem == 0 then [[]] else
      ((types rem).filter fun c => lo ≤ code c).flatMap fun c =>
        (enumAux fuel (rem-c.size) (code c)).map (c::·)

def enum (n : Nat) := enumAux n n 0

def missing (cs : List Comp) : Nat :=
  cs.foldl (fun s c => s+c.size-1+c.cyc.toNat) 0

def oddCycles (cs : List Comp) : Nat :=
  cs.countP fun c => c.cyc && c.size%2 == 1

def oddPaths (cs : List Comp) : Nat :=
  cs.countP fun c => !c.cyc && c.size%2 == 1

/-- Necessary high-conductance test from a componentwise maximum cut,
    oriented to be balanced. All comparisons use nonnegative integers. -/
def survives (n : Nat) (cs : List Comp) : Bool :=
  let k := n/2
  let M := missing cs
  let q := oddCycles cs
  let p := oddPaths cs
  if n%2 == 0 then
    4*(M-q)+k*k < 5*k+10*((q+1)/2)
  else
    4*(M-q)+k*k < 9*k+10*((q-(p+1))/2)

structure Profile where
  k : Nat
  s : Nat
  r : Nat
  deriving Repr, BEq, DecidableEq

/-- k = selected vertices, s = sum of complement degrees on selected
    vertices, r = greatest possible number of complement crossing edges. -/
def localProfiles (c : Comp) : List Profile :=
  let l := c.size
  if l == 1 then [⟨0,0,0⟩,⟨1,0,0⟩]
  else if c.cyc then
    (List.range (l+1)).map fun k => ⟨k,2*k,2*min k (l-k)⟩
  else
    (List.range (l+1)).flatMap fun k =>
      ((List.range 3).filter fun e => e ≤ k && k ≤ l-2+e).map fun e =>
        ⟨k,2*k-e,min (2*k-e) (2*(l-k)-(2-e))⟩

def insertMax (p : Profile) : List Profile → List Profile
  | [] => [p]
  | q::qs => if p.k == q.k && p.s == q.s then
      (if p.r ≥ q.r then p else q)::qs
    else q::insertMax p qs

def sumProf (a b : Profile) : Profile := ⟨a.k+b.k,a.s+b.s,a.r+b.r⟩

def convolve (as bs : List Profile) : List Profile :=
  as.foldl (fun acc a => bs.foldl (fun acc b => insertMax (sumProf a b) acc) acc) []

def profiles (cs : List Comp) : List Profile :=
  cs.foldl (fun acc c => convolve acc (localProfiles c)) [⟨0,0,0⟩]

abbrev Ratio := Nat × Nat

def norm (a b : Nat) : Ratio := let g := a.gcd b; (a/g,b/g)

def lt (a b : Ratio) : Bool := a.1*b.2 < b.1*a.2

/-- Minimum over all nontrivial cuts in the complete graph minus the
    complement components. A disconnected graph has score zero. -/
def score (n : Nat) (cs : List Comp) : Ratio :=
  let m := n*(n-1)/2 - missing cs
  let ps := (profiles cs).filter fun p => p.k > 0 && p.k < n
  ps.foldl (fun best p =>
    let a := p.k*(n-p.k)-p.r
    let v := (n-1)*p.k-p.s
    let b := min v (2*m-v)
    if a == 0 || b == 0 then (0,1)
    else if lt (a,b) best then norm a b else best) (1,1)

def high (n : Nat) : List Ratio :=
  ((enum n).filter (survives n)).map (score n) |>.filter (lt (5,9))

def check (n total : Nat) (hist : List (Ratio × Nat)) : Bool :=
  let hs := high n
  (enum n).length == total &&
  hs.length == hist.foldl (fun s p => s+p.2) 0 &&
  hist.all (fun p => hs.count p.1 == p.2)

-- Each histogram counts isomorphism types of the complement. The only
-- pruning test is survives, justified by the balanced alternating cut.
theorem n2 : check 2 2 [((1,1),1)] = true := by decide
theorem n3 : check 3 4 [((1,1),2)] = true := by decide
theorem n4 : check 4 7 [((3,5),1),((2,3),1),((1,1),1)] = true := by decide
theorem n5 : check 5 11 [((3,5),3),((2,3),3),((5,7),1),((3,4),1)] = true := by decide
theorem n6 : check 6 19 [((4,7),1),((3,5),2),((7,11),1)] = true := by decide
theorem n7 : check 7 29 [((4,7),9),((3,5),4),((5,8),3),((11,17),1),((2,3),1)] = true := by decide
theorem n8 : check 8 46 [((13,23),1),((4,7),1),((7,12),1)] = true := by decide
theorem n9 : check 9 70 [((4,7),10),((7,12),1),((17,29),4),((3,5),3),((19,31),1),((5,8),1)] = true := by decide
theorem n10 : check 10 106 [((23,41),1)] = true := by decide
theorem n11 : check 11 156 [((23,41),1),((13,23),10),((27,47),4),((7,12),3),((29,49),1),((3,5),1)] = true := by decide
theorem n13 : check 13 334 [((19,34),10),((13,23),4),((4,7),3),((41,71),1),((7,12),1)] = true := by decide
theorem n15 : check 15 686 [((53,95),4),((9,16),3),((55,97),1),((4,7),1)] = true := by decide
theorem n17 : check 17 1357 [((71,127),1),((9,16),1)] = true := by decide

#print axioms n2
#print axioms n3
#print axioms n4
#print axioms n5
#print axioms n6
#print axioms n7
#print axioms n8
#print axioms n9
#print axioms n10
#print axioms n11
#print axioms n13
#print axioms n15
#print axioms n17
end Dense2
