import Std
namespace JenkinsNegative15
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
-- Negative separation z=-w. Z=3*w=y+2*t^2.
def Z (t : Nat) : Poly := [2*(t : Int)^2,1]
def V (t : Nat) (shift : Int) : Poly :=
  add (sub (scale 8 (mul (Z t) (Z t))) (scale 24 (Z t)))
      [-15*((t : Int)^2-1)+shift]
def pair (t : Nat) (shift j : Int) : Poly :=
  let a := add (V t shift) [-18*j^2]
  sub (mul a a) (scale (144*j^2) (mul (Z t) (Z t)))
def left (t : Nat) (shift : Int) : Nat → Poly
  | 0 => [1]
  | 1 => V t shift
  | p+2 => mul (left t shift p) (pair t shift ((p : Int)+1))
def right (t : Nat) : Poly :=
  scale (8^(t : Nat)) ((List.range (2*t)).foldl
    (fun p (i : Nat) => mul p (add (Z t) [-3*((i : Int)+1-(t : Int))])) [1])
def diff (t : Nat) (shift : Int) : Poly := sub (left t shift t) (right t)
def strictSigns (d : Nat) (positive : Bool) (p : Poly) : Bool :=
  (p.length > d) &&
  ((p.take (d+1)).all fun x => if positive then x > 0 else x < 0) &&
  ((p.drop (d+1)).all fun x => x == 0)
def good (t : Nat) : Bool :=
  strictSigns (2*t-3) false (diff t 0) &&
  strictSigns (2*t-2) true (diff t 3)
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem negative_small_cutoff_coefficients : (List.range 29).all (fun i => good (i+3)) = true := by
  native_decide
theorem t2_polynomials : diff 2 0 = [513,-432,0,0,0] ∧
  diff 2 3 = [2064,192,48,0,0] := by decide
theorem scaled_negative_vertex (w t delta : Rat) :
  72*(w^2-w-5*(t^2-1)/24+delta) =
    8*(3*w)^2-24*(3*w)-15*(t^2-1)+72*delta := by grind
theorem scaled_pair (u w j : Rat) :
  72^2*((u-(j/2)^2)^2-(j/2)^2*w^2) =
   (72*u-18*j^2)^2-144*j^2*(3*w)^2 := by grind
def rise (x : Int) : Nat → Int
  | 0 => 1
  | n+1 => rise x n * (x+(n : Int))
def F (a : Nat) (N : Int) : Int :=
  (a : Int)*rise (2*N-(a : Int)+1) a - rise N (a+1)
def bracket : List (Nat × Int) := [(3,14),(4,49),(5,138),(6,354),
 (7,856),(8,1997),(9,4544),(10,10162),(11,22434),(12,49040),(13,106365)]
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem negative_gap_one_brackets : bracket.all (fun (a,N) =>
    (a : Int)+2 ≤ N && F a N > 0 && F a (N+1) < 0) = true := by decide
#print axioms negative_small_cutoff_coefficients
#print axioms t2_polynomials
#print axioms scaled_negative_vertex
#print axioms scaled_pair
#print axioms negative_gap_one_brackets
end JenkinsNegative15
