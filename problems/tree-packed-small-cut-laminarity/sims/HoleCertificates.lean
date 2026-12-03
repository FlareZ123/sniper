import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace HoleCertificates

abbrev Edge := Nat × Nat
abbrev Tree := List Edge

-- Vertex names are their integer membership signatures.
def q (m i : Nat) : Nat := 2^i + 2^((i+1)%m)
def r (i : Nat) : Nat := 2^i

def vertices (m : Nat) (singles : List Nat) (hub : Bool) : List Nat :=
  (List.range m).map (q m) ++ singles.map r ++ (if hub then [0] else [])

def reachableStep (es : Tree) (rs : List Nat) : List Nat :=
  es.foldl (fun seen e =>
    if seen.contains e.1 || seen.contains e.2 then
      (if seen.contains e.1 then seen else e.1 :: seen) |> fun seen' =>
      if seen'.contains e.2 then seen' else e.2 :: seen'
    else seen) rs

def reachable (es : Tree) (root steps : Nat) : List Nat :=
  (List.range steps).foldl (fun rs _ => reachableStep es rs) [root]

def treeValid (vs : List Nat) (es : Tree) : Bool :=
  es.length + 1 == vs.length &&
  es.all (fun e => vs.contains e.1 && vs.contains e.2 && e.1 != e.2) &&
  (let seen := reachable es vs.head! vs.length; vs.all seen.contains)

def cutLoad (i : Nat) (es : Tree) : Nat :=
  es.foldl (fun acc e => acc + if e.1.testBit i != e.2.testBit i then 1 else 0) 0

def packValid (m : Nat) (singles : List Nat) (hub : Bool) (ts : List Tree) : Bool :=
  ts.all (treeValid (vertices m singles hub)) &&
  (List.range m).all (fun i => 3 * (ts.foldl (fun acc es => acc + cutLoad i es) 0) <= 5 * ts.length)

def q5 := q 5
def q6 := q 6

def pack5a : List Tree :=
  let c := [(r 0,q5 0),(r 0,q5 4)]
  [c ++ [(q5 0,q5 1),(q5 2,q5 3),(r 0,q5 2)],
   c ++ [(q5 1,q5 2),(q5 0,q5 1),(q5 4,q5 3)],
   c ++ [(q5 1,q5 2),(q5 2,q5 3),(q5 3,q5 4)]]

def pack5b : List Tree :=
  let c := [(r 1,q5 1),(r 0,q5 4),(q5 0,r 0),(q5 0,r 1)]
  [c ++ [(q5 1,q5 2),(q5 4,q5 3)],
   c ++ [(q5 2,q5 3),(q5 1,q5 2)],
   c ++ [(q5 2,q5 3),(q5 4,q5 3)]]

def pack5c : List Tree :=
  let c := [(r 0,q5 0),(r 2,q5 2),(r 0,q5 4)]
  [c ++ [(q5 0,q5 1),(q5 2,q5 3),(r 0,r 2)],
   c ++ [(r 2,q5 1),(q5 4,q5 3),(q5 2,q5 3)],
   c ++ [(r 2,q5 1),(q5 4,q5 3),(r 0,r 2)]]

def pack5d : List Tree :=
  let c := [(r 2,q5 2),(r 0,q5 4),(r 0,q5 0),(r 1,q5 0),(r 1,q5 1)]
  [c ++ [(q5 2,q5 3),(q5 1,r 2)],
   c ++ [(q5 3,q5 4),(q5 2,q5 3)],
   c ++ [(q5 3,q5 4),(q5 1,r 2)]]

def pack6 : List Tree :=
  let c := [(r 0,q6 5),(r 0,q6 0),(r 3,q6 2),(r 3,q6 3)]
  [c ++ [(r 0,r 3),(q6 0,q6 1),(q6 3,q6 4)],
   c ++ [(q6 1,q6 2),(q6 3,q6 4),(q6 4,q6 5)],
   c ++ [(q6 0,q6 1),(q6 1,q6 2),(q6 4,q6 5)]]

theorem cert5a : packValid 5 [0] false pack5a = true := by decide
theorem cert5b : packValid 5 [0,1] false pack5b = true := by decide
theorem cert5c : packValid 5 [0,2] false pack5c = true := by decide
theorem cert5d : packValid 5 [0,1,2] false pack5d = true := by decide
theorem cert6 : packValid 6 [0,3] false pack6 = true := by decide

-- Exact arithmetic in the antichain lower bound and long-gap obstruction.
theorem degreeBudget (n p s ew : Nat)
    (hs : s <= n) (hp : 3*n <= 2*p) (hw : 3*(n-s) <= p+ew) :
    2*n <= p+s+ew := by omega

theorem longGapBudget (k : Nat) (hk : 7 <= k) :
    5*k < 3*(2*k-2) := by omega

#print axioms cert5a
#print axioms cert5b
#print axioms cert5c
#print axioms cert5d
#print axioms cert6
#print axioms degreeBudget
#print axioms longGapBudget

end HoleCertificates
