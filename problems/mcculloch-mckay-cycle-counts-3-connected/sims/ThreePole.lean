import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev Edge := Nat × Nat
def adj (es : List Edge) (u v : Nat) : Bool :=
  es.contains (u,v) || es.contains (v,u)
def paths (es : List Edge) (v t : Nat) (unused : List Nat) (fuel : Nat) : Nat :=
  if v == t then 1 else
  match fuel with
  | 0 => 0
  | f+1 => (unused.filter (adj es v)).foldl
      (fun s u => s + paths es u t (unused.filter (· != u)) f) 0
def pcount (n : Nat) (es : List Edge) (u v : Nat) : Nat :=
  paths es u v ((List.range n).filter (· != u)) n
def cycleOriented (es : List Edge) (s v : Nat) (unused : List Nat)
    (len fuel : Nat) : Nat :=
  let close := if len >= 3 && adj es v s then 1 else 0
  match fuel with
  | 0 => close
  | f+1 => close + (unused.filter (adj es v)).foldl
      (fun z u => z + cycleOriented es s u (unused.filter (· != u)) (len+1) f) 0
def ccount (n : Nat) (es : List Edge) : Nat :=
  ((List.range n).foldl (fun z s => z + cycleOriented es s s
    ((List.range n).filter (· > s)) 1 n) 0) / 2
def allPairs (xs : List Nat) : List (Nat × Nat) :=
  xs.flatMap (fun x => xs.map (fun y => (x,y)))
def reach (es : List Edge) (vs found : List Nat) (fuel : Nat) : List Nat :=
  match fuel with
  | 0 => found
  | f+1 => reach es vs (vs.filter (fun v => found.contains v || found.any (fun u => adj es u v))) f
def connectedWithout (n : Nat) (es : List Edge) (a b : Nat) : Bool :=
  let vs := (List.range n).filter (fun x => x != a && x != b)
  match vs with
  | [] => true
  | h::_ => (reach es vs [h] n).length == vs.length
def extend (n : Nat) (es : List Edge) (a b c : Nat) : List Edge :=
  es ++ [(n,n+1),(n,n+2),(n+1,n+2),(n,a),(n+1,b),(n+2,c)]
def threeConnected (n : Nat) (es : List Edge) : Bool :=
  n >= 4 && (allPairs (List.range (n+1))).all
    (fun (a,b) => connectedWithout n es a b)
def cert (n : Nat) (es : List Edge) (a b c p k : Nat) : Bool :=
  pcount n es a b == p && pcount n es a c == p && pcount n es b c == p &&
  ccount n es == k && threeConnected (n+3) (extend n es a b c)
def poleA : List Edge := [(0,1),(0,2),(0,4),(0,5),(1,2),(1,3),(1,5),(2,3),(2,4)]
def poleB : List Edge := [(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),(2,3)]
theorem singleton_cert : cert 1 [] 0 0 0 1 0 = true := by decide +kernel
theorem triangle_cert : cert 3 [(0,1),(0,2),(1,2)] 0 1 2 2 1 = true := by decide +kernel
theorem bipartite_cert : cert 5 [(0,2),(0,3),(0,4),(1,2),(1,3),(1,4)] 2 3 4 4 3 = true := by decide +kernel
theorem clique_cert : cert 4 [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)] 0 1 2 5 7 = true := by decide +kernel
theorem poleA_cert : cert 6 poleA 3 4 5 10 11 = true := by decide +kernel
theorem poleB_cert : cert 6 poleB 2 4 5 10 12 = true := by decide +kernel
#print axioms singleton_cert
#print axioms triangle_cert
#print axioms bipartite_cert
#print axioms clique_cert
#print axioms poleA_cert
#print axioms poleB_cert
