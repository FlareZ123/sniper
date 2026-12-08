import Std

namespace ExceptionalDegree96

-- Exact canonical coefficient lists over F_3. Empty list is zero.
def trim : List Nat → List Nat
  | [] => []
  | a::as => let bs := trim as; if a == 0 && bs.isEmpty then [] else a::bs

def addL : List Nat → List Nat → List Nat
  | [], b => b
  | a, [] => a
  | a::as, b::bs => ((a+b)%3)::addL as bs

def mulL : List Nat → List Nat → List Nat
  | [], _ => []
  | a::as, b => addL (b.map (fun x => a*x%3)) (0::mulL as b)

structure P where
  cs : List Nat
  deriving DecidableEq

def ofL (a : List Nat) : P := ⟨trim (a.map (·%3))⟩
instance : Add P := ⟨fun a b => ⟨trim (addL a.cs b.cs)⟩⟩
instance : Mul P := ⟨fun a b => ⟨trim (mulL a.cs b.cs)⟩⟩
instance : Neg P := ⟨fun a => ofL (a.cs.map (2*·))⟩
instance : Sub P := ⟨fun a b => a+(-b)⟩
instance (n : Nat) : OfNat P n := ⟨ofL [n]⟩
def powP (a : P) : Nat → P | 0 => 1 | n+1 => a * powP a n
instance : Pow P Nat := ⟨powP⟩

def t : P := ofL [0,1]
def co (p : P) (i : Nat) : Nat := p.cs[i]?.getD 0

def M (x y z : P) := x^2+y^2+z^2-x*y*z
def Q (profile : Nat) (x y z : P) : P :=
  if profile == 0 then (y-z)*(x-1)
  else if profile == 1 then x+y+z+x*y+x*z+y*z
  else x+y*z

def tuples : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (tuples n).flatMap (fun a => [0::a,1::a,2::a])

def decode6 (v : List Nat) : P × P × P :=
  (ofL [0,v[0]?.getD 0,v[1]?.getD 0],
   ofL [0,v[2]?.getD 0,v[3]?.getD 0],
   ofL [0,v[4]?.getD 0,v[5]?.getD 0])

def mono (m : P) (k : Nat) : Bool :=
  (co m k != 0) && decide (m = ofL (List.replicate k 0 ++ [co m k]))

def shape4 (p : Nat) (x y z : P) : Bool :=
  let firstZero := co x 1 == 0 && co y 1 == 0 && co z 1 == 0
  let special := p == 0 && co x 1 != 0 && co y 1 != 0 && decide (y=z) &&
    co x 2 == 2 && co y 2 == 0 && co z 2 == 0
  firstZero || special

def shape5 (p : Nat) (x y z : P) : Bool :=
  p == 0 && co x 1 != 0 && co y 1 != 0 && decide (y=z) &&
  co x 2 == 0 && co y 2 == (co x 1 * co y 1)%3

def checkShapes (v : List Nat) : Bool :=
  let (x,y,z) := decode6 v
  let m := M x y z
  ([0,1,2] : List Nat).all fun p =>
    if Q p x y z == 0 then
      (!mono m 4 || shape4 p x y z) && (!mono m 5 || shape5 p x y z)
    else true

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem residue_shapes : (tuples 6).all checkShapes = true := by decide

def countCases (p k : Nat) : Nat :=
  ((tuples 6).filter fun v =>
    let (x,y,z) := decode6 v
    Q p x y z == 0 && mono (M x y z) k).length

theorem residue_counts : [countCases 0 4,countCases 1 4,countCases 2 4,
    countCases 0 5,countCases 1 5,countCases 2 5] = [8,0,4,4,0,0] := by decide

-- Canonical case M = -t^5: k=2, all correction polynomials degree <= 1.
def bA := 1-t
def cA := (1+t)^2
def dA := 1-t^2

def affineCheck (v : List Nat) : Bool :=
  let p := ofL (v.take 2)
  let q := ofL ((v.drop 2).take 2)
  ([1,2] : List Nat).all fun h =>
    let r := ofL [h] * t+p-q
    decide (-bA^2*p+cA^2*q+dA^2*r ≠ 0)

theorem no_degree_one_correction : (tuples 4).all affineCheck = true := by decide

-- Canonical case M = -t^4: k=1, corrections degree <=2.
-- Any solution to first tangent identities has nonzero degree-6 quadratic
-- forcing in the second tangent equation, whose linear part has degree <=5.
def bB := (1+t)^2
def cB := 1-t-t^2
def dB := 1-t^2

def quadraticCheck (v : List Nat) : Bool :=
  let p := ofL (v.take 3)
  let q := ofL ((v.drop 3).take 3)
  ([1,2] : List Nat).all fun h =>
    let r := ofL [h]*t+p-q
    if -bB^2*p+cB^2*q+dB^2*r == 0 then
      co (-bB*p^2+cB*q^2+dB*r^2) 6 != 0
    else true

theorem degree_seven_top_coefficient : (tuples 6).all quadraticCheck = true := by decide

-- Explicit first-tangent solution and top coefficient independent of s.
def firstFamily (h s : Nat) : Bool :=
  let H := ofL [h]
  let S := ofL [s]
  let p := S*(1+t-t^2)+H*(1-t)^2
  let q := S*(1+t)^2
  let r := H*(1+t)^2+S*(t^2-t)
  decide (-p+q+r=H*t) && decide (-bB^2*p+cB^2*q+dB^2*r=0) &&
  co (-bB*p^2+cB*q^2+dB*r^2) 6 == h*h%3

theorem first_tangent_family : ([1,2] : List Nat).all (fun h =>
    ([0,1,2] : List Nat).all (firstFamily h)) = true := by decide

#print axioms residue_shapes
#print axioms residue_counts
#print axioms no_degree_one_correction
#print axioms degree_seven_top_coefficient
#print axioms first_tangent_family

end ExceptionalDegree96
