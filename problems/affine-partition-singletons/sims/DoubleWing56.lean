import Std
open List
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace DoubleWing56

def pow (p x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => x * pow p x n % p

def sub (p a b : Nat) := (a+p-b%p)%p

def inv (p a : Nat) := pow p a (p-2)
def vals (p : Nat) := List.range p
def nonzero (p : Nat) := (vals p).drop 1
def sq (p x : Nat) : Bool := pow p x ((p-1)/2) == 1
def squares (p : Nat) := (nonzero p).filter (sq p)
def eval (p : Nat) (cs : List Nat) (x : Nat) := cs.reverse.foldl (fun r c => (r*x+c)%p) 0

def interp (p : Nat) (xs ys : List Nat) (z : Nat) : Nat :=
  ((xs.zip ys).map (fun (x,y) =>
    let others := xs.filter (· != x)
    y * (others.foldl (fun r t => r * sub p z t % p) 1) *
      inv p (others.foldl (fun r t => r * sub p x t % p) 1) % p)).sum % p

-- A quartic that is a nonzero square at every nonzero field point is
-- a square polynomial for these orders. Normalize its value at 1 to 1;
-- its remaining four values at 2..5 determine it. A square root with
-- value 1 at 1 is determined by the choices of roots at 2,3.
def quarticOK (p a b c d : Nat) : Bool :=
  let xs := [1,2,3,4,5]
  let ys := [1,a,b,c,d]
  if (nonzero p).all (fun x => sq p (interp p xs ys x)) then
    ((nonzero p).filter (fun u => u*u%p == a)).any (fun u =>
      ((nonzero p).filter (fun v => v*v%p == b)).any (fun v =>
        (xs.zip ys).all (fun (x,y) => pow p (interp p [1,2,3] [1,u,v] x) 2 == y)))
  else true

def quarticAll (p a : Nat) : Bool :=
  (squares p).all fun b => (squares p).all fun c => (squares p).all fun d => quarticOK p a b c d

theorem quartic11_1 : quarticAll 11 1 = true := by decide
theorem quartic11_3 : quarticAll 11 3 = true := by decide
theorem quartic11_4 : quarticAll 11 4 = true := by decide
theorem quartic11_5 : quarticAll 11 5 = true := by decide
theorem quartic11_9 : quarticAll 11 9 = true := by decide
theorem quartic13_1 : quarticAll 13 1 = true := by decide
theorem quartic13_3 : quarticAll 13 3 = true := by decide
theorem quartic13_4 : quarticAll 13 4 = true := by decide
theorem quartic13_9 : quarticAll 13 9 = true := by decide
theorem quartic13_10 : quarticAll 13 10 = true := by decide
theorem quartic13_12 : quarticAll 13 12 = true := by decide

def classQuadOK (p : Nat) (sgn : Bool) (a b c : Nat) : Bool :=
  if ((nonzero p).filter (fun x => sq p x == sgn)).all (fun x => sq p (eval p [a,b,c] x)) then
    (a==0 && c==0) ||
    (vals p).any (fun u => (vals p).any (fun v => u*u%p==a && 2*u*v%p==b && v*v%p==c))
  else true

def classQuadAll (p : Nat) (sgn : Bool) (a : Nat) : Bool :=
  (vals p).all fun b => (vals p).all fun c => classQuadOK p sgn a b c

theorem class_quad_11_square : (vals 11).all (classQuadAll 11 true) = true := by decide
theorem class_quad_11_nonsquare : (vals 11).all (classQuadAll 11 false) = true := by decide
theorem class_quad_13_square : (vals 13).all (classQuadAll 13 true) = true := by decide
theorem class_quad_13_nonsquare : (vals 13).all (classQuadAll 13 false) = true := by decide

def allQuadOK (p a b c : Nat) : Bool :=
  if (vals p).all (fun x => sq p (eval p [a,b,c] x)) then b==0 && c==0 else true
theorem all_quad_11 : (vals 11).all (fun a => (vals 11).all (fun b => (vals 11).all (allQuadOK 11 a b))) = true := by decide
theorem all_quad_13 : (vals 13).all (fun a => (vals 13).all (fun b => (vals 13).all (allQuadOK 13 a b))) = true := by decide

-- In the split parallel wings, subtract the symmetric half-mass pair
-- at +/-1 from each triple of distinct heights. Compare the first h
-- moments to the power sums determined by a formal quadratic.
def tripleMom (p a b c j : Nat) : Nat :=
  sub p (pow p a j + pow p b j + pow p c j) (if j%2==0 then 1 else 0)
def pairMom (p s t : Nat) : Nat → Nat
  | 0 => 2
  | 1 => s
  | n+2 => sub p (s*pairMom p s t (n+1)) (t*pairMom p s t n)
def tripleOK (p a b c : Nat) : Bool :=
  if a<b && b<c then
    let s := tripleMom p a b c 1
    let t := inv p 2 * sub p (s*s) (tripleMom p a b c 2) % p
    if (vals ((p+1)/2)).all (fun j => tripleMom p a b c j == pairMom p s t j) then
      p==11 && a==0 && b==3 && c==8 && s==0 && t==8
    else true
  else true

theorem triple_11 : (vals 11).all (fun a => (vals 11).all (fun b => (vals 11).all (tripleOK 11 a b))) = true := by decide
theorem triple_13 : (vals 13).all (fun a => (vals 13).all (fun b => (vals 13).all (tripleOK 13 a b))) = true := by decide

#print axioms quartic11_1
#print axioms quartic11_3
#print axioms quartic11_4
#print axioms quartic11_5
#print axioms quartic11_9
#print axioms quartic13_1
#print axioms quartic13_3
#print axioms quartic13_4
#print axioms quartic13_9
#print axioms quartic13_10
#print axioms quartic13_12
#print axioms class_quad_11_square
#print axioms class_quad_11_nonsquare
#print axioms class_quad_13_square
#print axioms class_quad_13_nonsquare
#print axioms all_quad_11
#print axioms all_quad_13
#print axioms triple_11
#print axioms triple_13
end DoubleWing56
