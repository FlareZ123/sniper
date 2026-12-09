import Std

namespace SingletonAVSP
abbrev Point := Nat × Nat × Nat

def pts : List Point := (List.range 3).flatMap fun t => (List.range 3).flatMap fun x => (List.range 3).map fun y => (t,x,y)
def add (a b : Point) : Point := ((a.1+b.1)%3,(a.2.1+b.2.1)%3,(a.2.2+b.2.2)%3)
def smul (s : Nat) (a : Point) : Point := ((s*a.1)%3,(s*a.2.1)%3,(s*a.2.2)%3)
def zero : Point := (0,0,0)
def line (a v : Point) : List Point := (List.range 3).map fun t => add a (smul t v)
def dot (a b : Point) : Nat := (a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2)%3
def plane (v : Point) (c : Nat) : List Point := pts.filter fun p => dot v p == c

def pairs : List (Nat × Nat) := (List.range 3).flatMap fun a => (List.range 3).map fun b => (a,b)
-- M(a,b)=(-b,a) is multiplication by a root of X^2+1.
def shift (t : Nat) (a : Nat × Nat) : Point := (t,(a.1+3-(t*a.2)%3)%3,(a.2+t*a.1)%3)
def retained : List (List Point) := (pairs.filter fun a => !(a.2 == 0 || a.1 == a.2)).map fun a => (List.range 3).map fun t => shift t a
def replacements : List (List Point) := (List.range 3).map fun t => (List.range 3).map fun s => shift t (if t==0 then (s,0) else (s,s))
def holes : List Point := pts.filter fun p => !((retained ++ replacements).any fun b => b.contains p)
def blocks : List (List Point) := retained ++ replacements ++ holes.map fun p => [p]
def subset (a b : List Point) : Bool := a.all fun p => b.contains p
def eqSet (a b : List Point) : Bool := subset a b && subset b a
def closed (a : List Point) : Bool := blocks.all fun b => !(b.any fun p => a.contains p) || subset b a
def block (a : List Point) : Bool := blocks.any fun b => eqSet a b

def validPartition : Bool := pts.all fun p => (blocks.filter fun b => b.contains p).length == 1
def validLines : Bool := blocks.all fun b => b.length == 1 || pts.any fun a => pts.any fun v => v != zero && eqSet b (line a v)
def irreducibleLines : Bool := pts.all fun a => pts.all fun v => v == zero || !closed (line a v) || block (line a v)
def irreduciblePlanes : Bool := pts.all fun v => v == zero || (List.range 3).all fun c => !closed (plane v c) || block (plane v c)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem concrete_partition : validPartition = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem concrete_blocks_affine : validLines = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem concrete_irreducible_lines : irreducibleLines = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem concrete_irreducible_planes : irreduciblePlanes = true := by decide
theorem concrete_counts : retained.length = 4 ∧ replacements.length = 3 ∧ holes.length = 6 := by decide

#print axioms concrete_partition
#print axioms concrete_blocks_affine
#print axioms concrete_irreducible_lines
#print axioms concrete_irreducible_planes
#print axioms concrete_counts
end SingletonAVSP
