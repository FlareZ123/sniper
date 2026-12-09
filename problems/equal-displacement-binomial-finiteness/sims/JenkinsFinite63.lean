import Std

namespace JenkinsFinite63
abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def scale (a : Int) (p : Poly) : Poly := p.map (a*·)
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)

def Z (t : Nat) : Poly := [2*(t : Int)^2,1]
def V (t : Nat) (shift : Int) : Poly :=
  add (add (scale 8 (mul (Z t) (Z t))) (scale 24 (Z t)))
      [-15*((t : Int)^2-1)+shift]

def pair (t : Nat) (shift j : Int) : Poly :=
  let a := add (V t shift) [-18*j^2]
  sub (mul a a) (scale (144*j^2) (mul (Z t) (Z t)))

-- t is fixed, p runs through t,t-2,... to add its positive centered radii.
def left (t : Nat) (shift : Int) : Nat → Poly
  | 0 => [1]
  | 1 => V t shift
  | p+2 => mul (left t shift p) (pair t shift ((p : Int)+1))

def right (t : Nat) : Poly :=
  scale (8^(t : Nat)) ((List.range (2*t)).foldl
    (fun p (i : Nat) => mul p (add (Z t) [3*((i : Int)+1-(t : Int))])) [1])

def diff (t : Nat) (shift : Int) : Poly := sub (left t shift t) (right t)

-- The expected degree is d. Leading positions above d must be exactly zero.
def strictSigns (d : Nat) (positive : Bool) (p : Poly) : Bool :=
  (p.length > d) &&
  ((p.take (d+1)).all fun x => if positive then x > 0 else x < 0) &&
  ((p.drop (d+1)).all fun x => x == 0)

def good (t : Nat) : Bool :=
  strictSigns (2*t-3) true (diff t 0) &&
  strictSigns (2*t-2) false (diff t (-9))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem all_small_cutoff_coefficients : (List.range 20).all (fun i => good (i+2)) = true := by
  decide

-- The integer scaling used by the coefficient check: y=3z-2t^2,
-- V=72*(z^2+z+beta+delta), and shift=72*delta.
theorem scaled_vertex (z t delta : Rat) :
  72*(z^2+z-5*(t^2-1)/24+delta) =
    8*(3*z)^2+24*(3*z)-15*(t^2-1)+72*delta := by grind

theorem scaled_pair (u z j : Rat) :
  72^2*((u-(j/2)^2)^2-(j/2)^2*z^2) =
   (72*u-18*j^2)^2-144*j^2*(3*z)^2 := by grind

-- Finite literal root brackets for reflected index gap one.
def rise (x : Int) : Nat → Int
  | 0 => 1
  | n+1 => rise x n * (x+(n : Int))
def F (k : Nat) (N : Int) : Int :=
  ((k : Int)+1)*rise (2*N-3*(k : Int)) k - rise (N-(k : Int)) (k+1)
def bracket : List (Nat × Int) := [(2,7),(3,24),(4,67),(5,173),
 (6,421),(7,988),(8,2257),(9,5061),(10,11191),(11,24487),
 (12,53142),(13,114564),(14,245616)]
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem reflected_small_brackets : bracket.all (fun (k,N) =>
    2*(k : Int)+2 ≤ N && F k N > 0 && F k (N+1) < 0) = true := by decide

#print axioms all_small_cutoff_coefficients
#print axioms scaled_vertex
#print axioms scaled_pair
#print axioms reflected_small_brackets
end JenkinsFinite63
