import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option warningAsError true
namespace GridDebt133
abbrev Fr := Nat × Nat
abbrev Bounds := Nat × Nat
abbrev Table := Array Bounds
def fac : Nat → Nat | 0 => 1 | n+1 => (n+1)*fac n
def pUpper (n : Nat) : Fr := (n^n*100000^n,fac n*271828^n)
def edge (u v : Nat) : Fr := (v*fac (u+v)*u^u*v^v,fac u*fac v*(u+v)^(u+v+1))
def up (u v : Nat) : Fr := if v == 3 then pUpper u else edge u v
def mul (a b : Fr) : Fr := (a.1*b.1,a.2*b.2)
def lt (a b : Fr) : Bool := decide (a.1*b.2 < b.1*a.2)
def M : Nat := 1000000000000
def ceilDiv (a b : Nat) : Nat := (a+b-1)/b
def idx (s v : Nat) : Nat := 3*s+(v-1)
def initial : Table := (Array.replicate 105 (0,0)).set! (idx 1 1) (M,M) |>.set! (idx 2 2) (M,M) |>.set! (idx 3 3) (M,M)
def S (r : Nat) : Nat := if r%2 == 0 then (3^r-1)/2 else (3^r+1)/2
-- State: (positive lower bound for Z_j/Z_(j-1) times M,
-- upper bound for rho/Z_j times M). The all-zero state is unreachable.
-- Every reachable transition must have a positive predicted lower bound;
-- the supplied next state must enclose both outward-rounded values.
def coversStep (infl : Fr) (s u v : Nat) (a b : Bounds) : Bool :=
  if a.1 == 0 then a.2 == 0 else
  let e := mul infl (up u v)
  let p := mul infl (up s v)
  let d := ceilDiv (e.1*M*M) (e.2*a.1)
  if M ≤ d then false else
  let lo := M-d
  let hi := ceilDiv (a.2*p.1*M) (p.2*lo)
  b.1 > 0 && b.1 ≤ lo && hi ≤ b.2

def verifyLayer (infl cap : Fr) (r : Nat) (old next : Table) : Bool :=
  old.size == 105 && next.size == 105 &&
  (List.range (3*r+1)).all (fun s => (List.range 3).all (fun i =>
    let u := i+1
    let a := old[idx s u]!
    (List.range 3).all (fun j =>
      let v := j+1
      coversStep infl s u v a next[idx (s+v) v]!))) &&
  next.toList.all (fun a => (a.1 > 0 || a.2 == 0) &&
    (r < 2 || lt (a.2*S r,M) cap) &&
    (r != 10 || lt (a.2*S r,M) (1,20))) &&
  (next.toList.filter (fun a => a.1 > 0)).length == 6*r+3

def tailFactor (infl : Fr) (n : Nat) : Fr := mul (mul (301,25) infl) (pUpper n)
def tailProd (infl : Fr) (n : Nat) : Fr := ((List.range n).map fun i => tailFactor infl (i+11)).foldl mul (1,1)
theorem original_grid_tail : (List.range 15).all (fun n => lt (tailProd (401,400) n) (10,1)) = true := by decide
theorem stronger_grid_tail : (List.range 15).all (fun n => lt (tailProd (181,180) n) (10,1)) = true := by decide
theorem original_factor25 : lt (tailFactor (401,400) 25) (1,1) = true := by decide
theorem stronger_factor25 : lt (tailFactor (181,180) 25) (1,1) = true := by decide
#print axioms original_grid_tail
#print axioms stronger_grid_tail
#print axioms original_factor25
#print axioms stronger_factor25
