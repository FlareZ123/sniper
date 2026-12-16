import Std

namespace PairReplacement6

abbrev Profile := List (Nat × Nat)
abbrev Word := List Nat
abbrev Content := List Nat

def mass (v : Profile) : Nat := (v.map Prod.fst).sum

def weightsL (v : Profile) (T : Nat) : List Nat :=
  v.map Prod.fst ++ List.replicate (T - mass v) 1

def weightsR (v : Profile) (T : Nat) : List Nat :=
  v.map Prod.snd ++ List.replicate (T - mass v) 1

def decode (p L c : Nat) : Word :=
  (List.range L).map fun i => (c / p^(L-1-i)) % p

def content (p : Nat) (w : Word) (weights : List Nat) : Content :=
  (List.range p).map fun l => ((w.zip weights).map fun (a,b) => if a == l then b else 0).sum

def singletonSlots (c : Content) (w : Word) : List (Nat × Nat) :=
  ((List.range w.length).map fun i => (i,w[i]!)).filter fun (_,a) => c[a]! == 1

def repeated (c : Content) : Bool := c.all (fun a => a >= 2)

def checkEdge (v : Profile) (p T : Nat) (edge : Nat × Nat) : Bool × Content × Content :=
  let a := weightsL v T
  let b := weightsR v T
  let L := a.length
  let u := decode p L edge.1
  let w := decode p L edge.2
  let x := content p u a
  let y := content p w a
  let r := content p u b
  let s := content p w b
  (edge.1 < p^L && edge.2 < p^L && repeated x && repeated y && r == s && singletonSlots r u == singletonSlots s w, x, y)

def comps : Nat → Nat → List Content
  | _, 0 => []
  | n, 1 => [[n]]
  | n, k+2 => (List.range (n+1)).flatMap fun a => (comps (n-a) (k+1)).map (a :: ·)

def repeatedContents (p T : Nat) : List Content :=
  (comps (T-2*p) p).map fun c => c.map (·+2)

def reach (v : Profile) (p T : Nat) : List (Nat × Nat) → List Content → Option (List Content)
  | [], seen => some seen
  | edge::es, seen =>
    let (ok,x,y) := checkEdge v p T edge
    if ok && seen.contains x then reach v p T es (y::seen) else none

def checkGraph (v : Profile) (p T : Nat) (edges : List (Nat × Nat)) : Bool :=
  T >= mass v && T >= 2*p && p >= 2 &&
  (v.map Prod.fst).sum == (v.map Prod.snd).sum &&
  v.all (fun (a,b) => a > 0 && b > 0) &&
  match reach v p T edges [List.replicate (p-1) 2 ++ [T-2*p+2]] with
  | none => false
  | some seen => (repeatedContents p T).all seen.contains

def groupCost (v : Profile) : Nat :=
  let a := mass v
  let b := (v.map Prod.snd).sum
  a + (2 - min a b) - 2

def checkPromotion (v : Profile) (p bound j : Nat) (gs : List Profile) : Bool :=
  let r := (v.zipIdx.filter fun (_,i) => i != j).map Prod.fst
  let l := gs.flatten
  let z := v[j]!
  j < v.length && z.1 == 1 && z.2 >= 2 &&
  gs.length <= p && gs.all (fun g => !g.isEmpty) &&
  l.length == r.length && r.all (fun x => l.count x == r.count x) &&
  (gs.map groupCost).sum <= bound

end PairReplacement6
