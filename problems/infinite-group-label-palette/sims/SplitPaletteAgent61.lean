import Std

/- Finite witness generator and kernel checker for the complete split graph
   theorem. Vertices 0,...,s-1 form the clique; s,s+1 are two independent
   anchors, and s+2 is an additional all-background independent vertex.
   All edge colors in this file are non-background coordinates. -/
namespace SplitPaletteAgent61

abbrev Edge := Nat × Nat
abbrev Colored := Nat × Nat × Nat

def canon (u v : Nat) : Edge := (min u v, max u v)
def codeSet (s r : Nat) : List Nat := Id.run do
  let n := 2^r
  let all := List.range n
  if s == n then return all
  if s == n-1 then return all.drop 1
  if s == n-2 then return (all.drop 1).filter (· != 1)
  if s == n-3 then return (all.drop 1).filter (fun x => x != 1 && x != 2)
  let U := [0,1,n-2,n-1]
  let W := all.filter (fun x => x < 8 || x >= n-8)
  let T := [n-1,1,n-2,2,4,6]
  let F := [n-1,1,2,4,n-8]
  let (base, forbidden) :=
    if s % 4 == 0 then ([],U)
    else if s % 4 == 3 then ([1,n-2,n-1],U)
    else if s % 4 == 1 then
      (if s >= 9 then W.filter (fun x => x != 0 && !T.contains x)
       else all.filter F.contains, W)
    else
      (if s == n-6 then W.filter (fun x => x != 0 && !F.contains x)
       else all.filter T.contains, W)
  let coset (x : Nat) := all.filter (fun y => U.contains (x ^^^ y))
  let reps := all.filter (fun x => !forbidden.contains x && (coset x).head? == some x)
  return base ++ ((reps.take ((s-base.length)/4)).flatMap coset)

def findMatching (used : List Edge) (fuel : Nat) (vs : List Nat) : Option (List Edge) :=
  match fuel, vs with
  | _, [] => some []
  | 0, _ => none
  | f+1, v::rest => rest.findSome? (fun w =>
      let e := canon v w
      if used.contains e then none
      else (findMatching used f (rest.erase w)).map (e :: ·))

def witness (s r : Nat) : Option (List Colored) := do
  let cs := codeSet s r
  let (es, _) ← (List.range r).foldlM (fun (es, repairs) j => do
    let V := (List.range s).filter (fun i => (cs[i]!).testBit j)
    let (fixed, V) := if s == 2^r && j == 0 then
      ([(0,V[0]!), (0,V[1]!)], V.drop 2) else ([],V)
    let (V, repairs) := if V.length % 2 == 1 then
      (V ++ [s+repairs], repairs+1) else (V,repairs)
    if repairs > 2 then none else do
      let M ← findMatching (es.map (fun (a,b,_) => (a,b))) V.length V
      return (es ++ ((fixed ++ M).map (fun (a,b) => (a,b,j))),repairs)
    ) (([] : List Colored),0)
  return es

def profile (es : List Colored) (r v : Nat) : List Nat :=
  (List.range r).map (fun j => es.countP (fun (a,b,c) => c == j && (a == v || b == v)))
def sep (allowTwo : Bool) (x y : List Nat) : Bool :=
  (x.zip y).any (fun (a,b) => let d := max a b - min a b; d == 1 || (allowTwo && d == 2))
def pairUnique (es : List Colored) : Bool :=
  let ps := es.map (fun (a,b,_) => (a,b))
  ps.eraseDups.length == ps.length

def verify (s r : Nat) (evenM : Bool) (es : List Colored) : Bool :=
  let t := if evenM then s else s+1
  let P := (List.range (s+3)).map (profile es r)
  let clique := List.range s
  (r > 0) && (2^(r-1) < t) && (t <= 2^r) && pairUnique es &&
  es.all (fun (a,b,c) => a < b && a < s && b < s+2 && c < r) &&
  clique.all (fun u => (List.range u).all (fun v => sep false P[u]! P[v]!)) &&
  clique.all (fun u => [s,s+1,s+2].all (fun v => sep evenM P[u]! P[v]!))

def rank (t : Nat) : Nat := ((List.range 10).find? (fun r => t <= 2^r)).getD 10
def check (s : Nat) (evenM : Bool) : Bool :=
  let r := rank (if evenM then s else s+1)
  match witness s r with
  | none => false
  | some es => verify s r evenM es

def rangeCheck (lo count : Nat) : Bool :=
  (List.range count).all (fun i => check (lo+i) true && check (lo+i) false)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small3to10 : rangeCheck 3 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small11to18 : rangeCheck 11 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small19to26 : rangeCheck 19 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small27to33 : rangeCheck 27 7 = true := by decide

#print axioms small3to10
#print axioms small11to18
#print axioms small19to26
#print axioms small27to33
end SplitPaletteAgent61
