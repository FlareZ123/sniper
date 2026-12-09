import Std
namespace Fixed321Laurent103

abbrev Poly := List Int
abbrev Hist := List (Nat × Nat)

def add : Poly → Poly → Poly
  | [], ys => ys
  | xs, [] => xs
  | x::xs, y::ys => (x+y)::add xs ys

def scale (c : Int) (xs : Poly) : Poly := xs.map (c * ·)

def mul : Poly → Poly → Poly
  | [], _ => []
  | x::xs, ys => add (scale x ys) (0::mul xs ys)

def shift (k : Nat) (xs : Poly) : Poly := List.replicate k 0 ++ xs

def trim (xs : Poly) : Poly := (xs.reverse.dropWhile (· == 0)).reverse

def zm1Pow : Nat → Poly
  | 0 => [1]
  | n+1 => add (scale (-1) (zm1Pow n)) (shift 1 (zm1Pow n))

/-- The canonical walk Green polynomial in the Catalan variable z. -/
def green (a b : Nat) : Poly :=
  (List.range (min a b)).foldl
    (fun p i => add p (shift 2 (zm1Pow (a+b-2*(i+1)))))
    (shift 1 (zm1Pow (a+b)))

structure Cluster where
  cost : Nat
  enter : Nat
  exit : Nat
  len : Nat
  count : Nat
  deriving Repr, DecidableEq

/-- Agent48's root histograms encode key=(cost*9+exit)*9+length.
The outer array is indexed by initial height 1,...,8. -/
def decode (a : Nat) (h : Hist) : List Cluster :=
  h.map fun (k,v) => ⟨k/81,a,k/9%9,k%9,v⟩

def clusters : Nat → List Hist → List Cluster
  | _, [] => []
  | a, h::hs => decode a h ++ clusters (a+1) hs

/-- U_r(a)=z^(2r) T_r(a), where T is the cluster Laurent recurrence.
Substitution x=(z-1)/z^2 makes each transfer an ordinary polynomial
z^(2(j-l)) (z-1)^l G(a,b), multiplied by the number of histories. -/
def term (a : Nat) (k : Cluster) : Poly :=
  scale (Int.ofNat k.count)
    (shift (2*(k.cost-k.len)) (mul (green a k.enter) (zm1Pow k.len)))

def transfer (cs : List Cluster) (j a c : Nat) : Poly :=
  trim (cs.foldl (fun p k =>
    if k.cost == j && k.exit == c then add p (term a k) else p) [])

/-- Rows r=0,...,8 and heights a<=8-r suffice for F_7 and F_8.
At a step j>0 an exiting height c is at most j, hence the child row
r-j contains it. -/
def row0 : List Poly := (List.range 9).map fun a => green a 0

def fromRow (cs : List Cluster) (prev : List (List Poly)) (r a : Nat) : Poly :=
  trim ((List.range r).foldl (fun p i =>
    (List.range (i+1)).foldl (fun q c0 =>
      let c := c0+1
      let child := (prev.getD (r-(i+1)) []).getD c []
      add q (mul (transfer cs (i+1) a c) child)) p) [])

def newRow (cs : List Cluster) (prev : List (List Poly)) (r : Nat) : List Poly :=
  (List.range (9-r)).map (fromRow cs prev r)

def build (cs : List Cluster) : Nat → List (List Poly)
  | 0 => [row0]
  | r+1 => let prev := build cs r; prev ++ [newRow cs prev (r+1)]

def result (hs : List Hist) (r : Nat) : Poly :=
  ((build (clusters 1 hs) r).getD r []).getD 0 []

end Fixed321Laurent103
