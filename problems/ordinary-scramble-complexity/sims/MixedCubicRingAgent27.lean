import Std

/-! Independent finite checks for the three positive mixed-cubic-ring bases.
    Analytic proof in mixed-cubic-ring-agent27.md. -/
namespace MixedCubicRing

abbrev Mask := UInt32

def bit (v : Nat) : Mask := (1 : Mask) <<< v.toUInt32

def has (m : Mask) (v : Nat) : Bool := (m &&& bit v) != 0

def unitSize (b : Bool) : Nat := if b then 4 else 2

def starts (w : List Bool) : Array Nat :=
  (w.foldl (fun (p : Nat × Array Nat) b => (p.1 + unitSize b, p.2.push p.1)) (0, #[])).2

def vertexCount (w : List Bool) : Nat := w.foldl (fun n b => n + unitSize b) 0

def edges (w : List Bool) : List (Nat × Nat) := Id.run do
  let a := w.toArray
  let s := starts w
  let mut es := []
  for i in [:a.size] do
    let l := s[i]!
    let r := l + (if a[i]! then 2 else 0)
    let j := s[(i+1) % a.size]!
    es := (r, j) :: (r+1, j+1) :: es
    if a[i]! then
      es := (l,r) :: (l,r+1) :: (l+1,r) :: (l+1,r+1) :: es
    else
      es := (l,l+1) :: es
  return es

def adjacency (w : List Bool) : Array Mask := Id.run do
  let mut a := Array.replicate (vertexCount w) (0 : Mask)
  for (u,v) in edges w do
    a := a.set! u (a[u]! ||| bit v)
    a := a.set! v (a[v]! ||| bit u)
  return a

def expand (a : Array Mask) (live c : Mask) : Mask := Id.run do
  let mut r := c
  for v in [:a.size] do
    if has c v then r := r ||| (a[v]! &&& live)
  return r

def flood (a : Array Mask) (live : Mask) : Nat → Mask → Mask
  | 0, c => c
  | k+1, c => let r := expand a live c; if r == c then c else flood a live k r

def projection (w : List Bool) (c : Mask) : List Nat := Id.run do
  let s := starts w
  let a := w.toArray
  let mut marks := []
  for i in [:a.size] do
    if a[i]! && (List.range 4).any (fun j => has c (s[i]! + j)) then
      marks := i :: marks
  return marks

def eligible (w : List Bool) (mode : Nat) (c : Mask) : Bool :=
  let p := projection w c
  if mode == 0 then p.length >= 3
  else if mode == 1 then p.length >= 2
  else p.length >= 3 || (p.contains 1 && (p.contains 3 || p.contains 5))

def checkDeletion (w : List Bool) (a : Array Mask) (mode : Nat) (d : Mask) : Bool := Id.run do
  let live := (bit a.size - 1) &&& (~~~d)
  let mut remaining := live
  for v in [:a.size] do
    if has remaining v then
      let c := flood a live a.size (bit v)
      if eligible w mode c then return true
      remaining := remaining &&& (~~~c)
  return false

def allFour (w : List Bool) (mode : Nat) : Bool := Id.run do
  let a := adjacency w
  let n := a.size
  for i in [:n] do
    for j in [i+1:n] do
      for k in [j+1:n] do
        for l in [k+1:n] do
          if !(checkDeletion w a mode (bit i ||| bit j ||| bit k ||| bit l)) then
            return false
  return true

set_option maxHeartbeats 0 in
theorem fiveB : allFour [true,true,true,true,true] 0 = true := by native_decide
set_option maxHeartbeats 0 in
theorem threeSeparatedB : allFour [false,true,false,true,false,true] 1 = true := by native_decide
set_option maxHeartbeats 0 in
theorem fourBIsolated : allFour [false,true,false,true,true,true] 2 = true := by native_decide

#print axioms fiveB
#print axioms threeSeparatedB
#print axioms fourBIsolated
end MixedCubicRing
