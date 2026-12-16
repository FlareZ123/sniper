import Std

namespace LauCensus84
abbrev TreeCode := Nat × Nat -- order, balanced-parenthesis binary code
abbrev Entry := Nat × String -- graph code, vertex labels then edge labels

-- A forest is a list of child codes sorted by numeric code. A fuel at least
-- its total order suffices, since each child has positive order.
def forests (available : List TreeCode) : Nat → Nat → Nat → List (List TreeCode)
  | 0, rem, _ => if rem = 0 then [[]] else []
  | fuel+1, rem, lo => if rem = 0 then [[]] else
      available.flatMap fun t =>
        if t.1 ≤ rem && lo ≤ t.2 then
          (forests available fuel (rem-t.1) t.2).map (t :: ·)
        else []

def concatCode (ts : List TreeCode) (start : Nat := 0) : Nat :=
  ts.foldl (fun a t => a * 4^t.1 + t.2) start

def trees : Nat → List TreeCode
  | 0 => []
  | n+1 => let prev := trees n
    prev ++ (forests prev (n+1) n 0).map (fun ts => (n+1,2*concatCode ts 1))

-- Ordered sequences with a specified total order and length.
def sequences (available : List TreeCode) : Nat → Nat → List (List TreeCode)
  | 0, rem => if rem = 0 then [[]] else []
  | c+1, rem => available.flatMap fun t =>
      if t.1+c ≤ rem then (sequences available c (rem-t.1)).map (t :: ·) else []

def lexLE : List Nat → List Nat → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as, b::bs => if a=b then lexLE as bs else a<b

def rotate (xs : List α) (j : Nat) : List α := xs.drop j ++ xs.take j

def dihedralMin (ts : List TreeCode) : Bool :=
  let xs := ts.map Prod.snd
  (List.range xs.length).all (fun j => lexLE xs (rotate xs j) && lexLE xs (rotate xs.reverse j))

def graphCodes (n : Nat) : List Nat :=
  let available := trees (n-2)
  ((List.range (n+1)).filter (fun c => 3≤c && c%2=1)).flatMap fun c =>
    ((sequences available c n).filter dihedralMin).map (fun ts => concatCode ts)

structure ParseState where
  next : Nat := 0
  roots : List Nat := [] -- reversed
  stack : List Nat := []
  edges : List (Nat × Nat) := [] -- reversed tree edges
  deriving Inhabited

def readBit (s : ParseState) (b : Bool) : Option ParseState :=
  if b then
    let es := match s.stack with | p::_ => (p,s.next)::s.edges | [] => s.edges
    let rs := if s.stack.isEmpty then s.next::s.roots else s.roots
    some { next := s.next+1, roots := rs, stack := s.next::s.stack, edges := es }
  else match s.stack with
    | [] => none
    | _::stk => some {s with stack := stk}

def decode (n code : Nat) : Option (List (Nat × Nat)) := do
  let bits := ((List.range (2*n)).reverse).map (fun j => code.testBit j)
  let st ← bits.foldlM readBit ({} : ParseState)
  let rs := st.roots.reverse
  if st.next ≠ n || !st.stack.isEmpty || rs.length < 3 || rs.length % 2 = 0 then none else
    some ((rs.zip (rs.drop 1 ++ rs.take 1)) ++ st.edges.reverse)

def labels (s : String) : Array Nat := (s.toList.map (fun c => c.toNat-96)).toArray

def weights (n : Nat) (es : List (Nat × Nat)) (ls : Array Nat) : List Nat :=
  (List.range n).map fun v => ls[v]! +
    ((es.zipIdx).filterMap fun (e,j) => if e.1=v || e.2=v then some ls[n+j]! else none).sum

def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x≤y then x::y::ys else y::insert x ys

def sort : List Nat → List Nat
  | [] => []
  | x::xs => insert x (sort xs)

def unique (xs : List Nat) : List Nat := xs.foldl (fun acc x => if acc.contains x then acc else x::acc) []

def validWitness (n : Nat) (row : Entry) : Bool :=
  match decode n row.1 with
  | none => false
  | some es =>
    let ls := labels row.2
    let ws := (weights n es ls).toArray
    es.length == n &&
    es.all (fun e => e.1 < n && e.2 < n && e.1 ≠ e.2) &&
    sort ls.toList == (List.range (2*n)).map (·+1) &&
    es.all (fun e => ws[e.1]! != ws[e.2]!) &&
    (unique ws.toList).length == 3

def sameCodes (n : Nat) (rows : List Entry) : Bool :=
  rows.map Prod.fst == sort (graphCodes n)


-- Check that a binary word encodes a rooted forest with every child list
-- sorted by canonical tree code, and that its cyclic root list is the
-- dihedral minimum. This is independent of the graph enumerator above.
structure Frame where
  size : Nat := 1
  code : Nat := 1
  last : Nat := 0
  deriving Inhabited

structure CanonState where
  stack : List Frame := []
  roots : List TreeCode := [] -- reversed
  deriving Inhabited

def canonBit (s : CanonState) (b : Bool) : Option CanonState :=
  if b then some {s with stack := ({} : Frame)::s.stack}
  else match s.stack with
    | [] => none
    | f::[] => some {stack := [], roots := (f.size,2*f.code)::s.roots}
    | f::p::ps =>
      let q := 2*f.code
      if q < p.last then none else
        some {s with stack := {size:=p.size+f.size,code:=p.code*4^f.size+q,last:=q}::ps}

def canonicalCode (n code : Nat) : Bool :=
  match ((List.range (2*n)).reverse.map (fun j => code.testBit j)).foldlM canonBit ({} : CanonState) with
  | none => false
  | some st =>
    let ts := st.roots.reverse
    st.stack.isEmpty && ts.length ≥ 3 && ts.length%2=1 &&
      (ts.map Prod.fst).sum == n && concatCode ts == code && dihedralMin ts

def checkedRow (n : Nat) (row : Entry) : Bool := canonicalCode n row.1 && validWitness n row

def strictlyIncreasing : List Nat → Bool
  | [] => true
  | [_] => true
  | x::y::xs => x<y && strictlyIncreasing (y::xs)

-- Rooted-tree counts by the product x*prod (1-x^s)^(-t_s).
-- Choose is Pascal recursion, not a trusted external library.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def multisetsCount : List (Nat × Nat) → Nat → Nat
  | [], rem => if rem=0 then 1 else 0
  | (size,count)::ts, rem =>
      ((List.range (rem/size+1)).map fun j =>
        choose (count+j-1) j * multisetsCount ts (rem-j*size)).sum

def rootedCounts : Nat → List (Nat × Nat)
  | 0 => []
  | n+1 => let prev := rootedCounts n
    prev ++ [(n+1,multisetsCount prev n)]

-- Number of ordered d-tuples of rooted trees of total order n when each
-- entry occurs scale times in a fixed cycle permutation.
def fixedSeq (tab : List (Nat × Nat)) (scale : Nat) : Nat → Nat → Nat
  | 0, n => if n=0 then 1 else 0
  | d+1, n =>
      (tab.map fun (s,t) => if scale*s≤n then t*fixedSeq tab scale d (n-scale*s) else 0).sum

def rotations (tab : List (Nat × Nat)) (n c : Nat) : Nat :=
  ((List.range c).map fun j =>
    let d := Nat.gcd c j
    fixedSeq tab (c/d) d n).sum

def reflections (tab : List (Nat × Nat)) (n c : Nat) : Nat :=
  (tab.map fun (s,t) => if s≤n then t*fixedSeq tab 2 ((c-1)/2) (n-s) else 0).sum

def orbitCount (n c : Nat) : Nat :=
  let tab := rootedCounts (n-2)
  (rotations tab n c + c*reflections tab n c)/(2*c)

def totalClasses (n : Nat) : Nat :=
  (((List.range (n+1)).filter fun c => 3≤c && c%2=1).map (orbitCount n)).sum

end LauCensus84
