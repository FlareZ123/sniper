import Std

def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def term (a b c d : Nat) : Int :=
  ((-1 : Int)^(a+b+c))*Int.ofNat (fact (a+b+c+d)/(fact a * fact b * fact c * fact d))

structure Monomial where
  a : Nat
  b : Nat
  c : Nat
  coefficient : Int
  deriving DecidableEq, Repr

def terms (j : Nat) : List Monomial :=
  (List.range (j+1)).flatMap fun a =>
    (List.range (j/7+1)).flatMap fun b =>
      (List.range (j/15+1)).filterMap fun c =>
        if a+7*b+15*c <= j && (j-a-7*b-15*c)%8 == 0 then
          some ⟨a,b,c,term a b c ((j-a-7*b-15*c)/8)⟩
        else none

def charge (m : Monomial) : Int := (m.a : Int)-m.b-m.c
def posPart (j : Nat) : Nat := j%8

theorem chargeWindow :
  ((List.range 14).all fun n =>
    let j := n+25
    (terms j).all fun m =>
      charge m % 8 == Int.ofNat (j%8) &&
      charge m >= Int.ofNat (j%8)-8) = true := by decide

theorem nonnegativeCharge :
  ([25,26,27,32,33,34].all fun j =>
    (terms j).all fun m => charge m >= 0) = true := by decide

def purePositive (j : Nat) : List Int :=
  (terms j).filterMap fun m =>
    if m.a == j%8 && m.b == 0 && m.c == 0 then some m.coefficient else none

theorem positiveConstants :
  ((List.range 14).map fun n => purePositive (n+25)) =
   [[-4],[10],[-20],[35],[-56],[84],[-120],[1],[-5],[15],[-35],[70],[-126],[210]] := by decide

def pureNegative (j : Nat) : List (Nat × Nat × Int) :=
  (terms j).filterMap fun m =>
    if m.a == 0 && m.b+m.c == 8-j%8 && j%8 != 0 then
      some (m.b,m.c,m.coefficient) else none

theorem negativeConstants :
  ([28,29,30,31,35,36,37,38].map pureNegative) =
  [[(4,0,1)],[(2,1,-3),(3,0,-4)],[(0,2,1),(1,1,6),(2,0,6)],[(0,1,-3),(1,0,-4)],
   [(5,0,-1)],[(3,1,4),(4,0,5)],[(1,2,-3),(2,1,-12),(3,0,-10)],[(0,2,3),(1,1,12),(2,0,10)]] := by decide

theorem c33Linear :
  ((terms 33).filterMap fun m =>
    if (m.a == 9 && m.b == 0 && m.c == 0) ||
       (m.a == 2 && m.b == 1 && m.c == 0) ||
       (m.a == 2 && m.b == 0 && m.c == 1) then some m.coefficient else none) =
    [-30,-60,-220] := by decide

theorem quadraticAtLinearZero (v w : Int) :
  9*(6*v^2+6*v*w+w^2) + 2*v^2 = (4*v+3*w)*(14*v+3*w) := by grind

#print axioms chargeWindow
#print axioms nonnegativeCharge
#print axioms positiveConstants
#print axioms negativeConstants
#print axioms c33Linear
#print axioms quadraticAtLinearZero
