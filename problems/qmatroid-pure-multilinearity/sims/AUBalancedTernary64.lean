import Std

namespace AUBalancedTernary64

/-- Polynomial coefficients 1 and 2 are represented by disjoint bitmasks. -/
abbrev P := Nat × Nat

def diff (x y : Nat) : Nat := x ^^^ (x &&& y)
def add (a b : P) : P :=
  (diff (a.1 ^^^ b.1) (a.2 ||| b.2) ||| (a.2 &&& b.2),
   diff (a.2 ^^^ b.2) (a.1 ||| b.1) ||| (a.1 &&& b.1))
def neg (a : P) : P := (a.2,a.1)
def sub (a b : P) : P := add a (neg b)
def shift (a : P) (j : Nat) : P := (a.1 <<< j, a.2 <<< j)
def ofTritsAux : Nat → Nat → P
  | 0, _ => (0,0)
  | n+1, a =>
    let r := shift (ofTritsAux n (a/3)) 1
    (r.1 ||| (if a%3 == 1 then 1 else 0), r.2 ||| (if a%3 == 2 then 1 else 0))
def ofTrits (a : Nat) : P := ofTritsAux 15 a

def mulAux : Nat → P → P → P
  | 0, _, _ => (0,0)
  | n+1, a, b =>
    if b.1 == 0 && b.2 == 0 then (0,0) else
    let c := if b.1 % 2 == 1 then a else if b.2 % 2 == 1 then neg a else (0,0)
    add c (mulAux n (shift a 1) (b.1/2,b.2/2))
def mul (a b : P) : P := mulAux 15 a b

def scale (d : Nat) (a : P) : P := if d == 1 then a else if d == 2 then neg a else (0,0)

abbrev V := P × P × P

def vadd (a b : V) : V := (add a.1 b.1, add a.2.1 b.2.1, add a.2.2 b.2.2)
def vscale (d : Nat) (a : V) : V := (scale d a.1, scale d a.2.1, scale d a.2.2)

def G : Array V := #[
  (ofTrits 1, (0,0), (0,0)), ((0,0),ofTrits 1,(0,0)),
  (ofTrits 3,ofTrits 9,(0,0)), ((0,0),(0,0),ofTrits 1),
  (ofTrits 550,ofTrits 1627,ofTrits 3), (ofTrits 1628,ofTrits 1414,ofTrits 9)]

def colAux : Nat → Nat → Nat → V
  | 0, _, _ => ((0,0),(0,0),(0,0))
  | n+1, j, x => vadd (vscale (x%3) G[j]!) (colAux n (j+1) (x/3))
def col (x : Nat) : V := colAux 6 0 x

def det (u v w : V) : P :=
  let (a,b,c) := u
  let (d,e,f) := v
  let (g,h,i) := w
  add (sub (mul a (sub (mul e i) (mul f h)))
           (mul b (sub (mul d i) (mul f g))))
      (mul c (sub (mul d h) (mul e g)))

def trit (x j : Nat) : Nat := x / 3^j % 3

def rows (i j k pivot : Nat) : List Nat :=
  (List.range 729).filter fun x => x % (3^pivot) == 0 && trit x pivot == 1 &&
    (pivot == i || trit x i == 0) && (pivot == j || trit x j == 0) && (pivot == k || trit x k == 0)

def pivots : List (Nat × Nat × Nat) := (List.range 6).flatMap fun i =>
  (List.range 6).flatMap fun j => (List.range 6).filterMap fun k =>
    if i < j && j < k then some (i,j,k) else none

def basesAt (i j k : Nat) : List (Nat × Nat × Nat) :=
  (rows i j k i).flatMap fun x => (rows i j k j).flatMap fun y =>
    (rows i j k k).map fun z => (x,y,z)

def remAux (p : P) (d : Nat) : Nat → P → P
  | 0, a => a
  | k+1, a =>
    let j := d+k
    let b := if a.1.testBit j then shift p k else if a.2.testBit j then shift (neg p) k else (0,0)
    remAux p d k (sub a b)

def rem (a : P) (m p : Nat) : P := remAux (ofTrits p) m (13-m) a

def moduli : List (Nat × Nat) := [(7,2198),(8,6613),(9,19759),(10,59068),(11,177158),(12,531452)]

def check (x y z : Nat) : Bool :=
  let d := det (col x) (col y) (col z)
  let ex := x == 1 && y == 3 && z == 9
  (d == (0,0)) == ex && (d.1 ||| d.2) < 8192 &&
  (moduli.all fun (m,p) => (rem d m p == (0,0)) == ex)

def checkAt (i j k : Nat) : Bool := (basesAt i j k).all fun (x,y,z) => check x y z

def irreducibleCheck (m p : Nat) : Bool :=
  (3^m ≤ p && p < 2*3^m) &&
  (List.range (m/2)).all fun i =>
    let d := i+1
    (List.range (3^d)).all fun a => remAux (ofTrits (3^d+a)) d (m-d+1) (ofTrits p) != (0,0)

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

theorem basis_count : (pivots.map fun (i,j,k) => (basesAt i j k).length).sum = 33880 := by decide

theorem irreducible_moduli : moduli.all (fun (m,p) => irreducibleCheck m p) = true := by decide

theorem small_width_3 : 3^3-1 < 3^9-1 := by decide
theorem small_width_4 : 3^4-1 < 40*(3^6-1) := by decide
theorem small_width_5 : 3^5-1 < 1210*(3^3-1) := by decide

theorem check012 : checkAt 0 1 2 = true := by native_decide
theorem check013 : checkAt 0 1 3 = true := by native_decide
theorem check014 : checkAt 0 1 4 = true := by native_decide
theorem check015 : checkAt 0 1 5 = true := by native_decide
theorem check023 : checkAt 0 2 3 = true := by native_decide
theorem check024 : checkAt 0 2 4 = true := by native_decide
theorem check025 : checkAt 0 2 5 = true := by native_decide
theorem check034 : checkAt 0 3 4 = true := by native_decide
theorem check035 : checkAt 0 3 5 = true := by native_decide
theorem check045 : checkAt 0 4 5 = true := by native_decide
theorem check123 : checkAt 1 2 3 = true := by native_decide
theorem check124 : checkAt 1 2 4 = true := by native_decide
theorem check125 : checkAt 1 2 5 = true := by native_decide
theorem check134 : checkAt 1 3 4 = true := by native_decide
theorem check135 : checkAt 1 3 5 = true := by native_decide
theorem check145 : checkAt 1 4 5 = true := by native_decide
theorem check234 : checkAt 2 3 4 = true := by native_decide
theorem check235 : checkAt 2 3 5 = true := by native_decide
theorem check245 : checkAt 2 4 5 = true := by native_decide
theorem check345 : checkAt 3 4 5 = true := by native_decide
#print axioms basis_count
#print axioms irreducible_moduli
#print axioms small_width_3
#print axioms small_width_4
#print axioms small_width_5
#print axioms check012
#print axioms check013
#print axioms check014
#print axioms check015
#print axioms check023
#print axioms check024
#print axioms check025
#print axioms check034
#print axioms check035
#print axioms check045
#print axioms check123
#print axioms check124
#print axioms check125
#print axioms check134
#print axioms check135
#print axioms check145
#print axioms check234
#print axioms check235
#print axioms check245
#print axioms check345

end AUBalancedTernary64
