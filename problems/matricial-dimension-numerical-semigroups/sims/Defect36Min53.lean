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

def negLinear (j : Nat) : List (Nat × Nat × Int) :=
  (terms j).filterMap fun m =>
    if m.a == 1 && m.b+m.c == 9-j%8 then
      some (m.b,m.c,m.coefficient) else none

theorem negativeLinearTable :
  ([28,29,30,31,35,36,37,38].map negLinear) =
  [[],[(4,0,-5)],[(2,1,12),(3,0,20)],[(0,2,-3),(1,1,-24),(2,0,-30)],
   [],[(5,0,6)],[(3,1,-20),(4,0,-30)],[(1,2,12),(2,1,60),(3,0,60)]] := by decide

def removeP (p : Nat) (n : Int) : Nat -> Nat × Int
  | 0 => (0,n)
  | fuel+1 =>
      if n % (Int.ofNat p) == 0 && n != 0 then
        let (e,k) := removeP p (n / Int.ofNat p) fuel
        (e+1,k)
      else (0,n)

structure Layer where
  a : Nat
  b : Nat
  c : Nat
  e : Nat
  k : Int
  wt : Nat
  deriving DecidableEq, Repr

def layer (p au av aw cap j : Nat) : List Layer :=
  (terms j).filterMap fun m =>
    let (e,k) := removeP p m.coefficient 64
    let wt := au*m.a+av*m.b+aw*m.c+4*e
    if wt <= cap then some ⟨m.a,m.b,m.c,e,k % Int.ofNat p,wt⟩ else none

def js : List Nat := [26,27,28,29,30,31,33,34,35,36,37,38]

theorem fiveExceptionalLayers :
  (js.map (layer 5 1 3 3 6)) =
  [[⟨2,0,0,1,2,6⟩],[],[],[⟨5,0,0,0,4,5⟩],
   [⟨0,0,2,0,1,6⟩,⟨0,1,1,0,1,6⟩,⟨0,2,0,0,1,6⟩,⟨6,0,0,0,4,6⟩],
   [⟨0,0,1,0,2,3⟩,⟨0,1,0,0,1,3⟩],[⟨1,0,0,1,4,5⟩],[⟨2,0,0,1,3,6⟩],
   [],[],[⟨5,0,0,0,4,5⟩],[⟨0,0,2,0,3,6⟩,⟨0,1,1,0,2,6⟩]] := by decide

theorem twoExceptionalLayers :
  (js.map (layer 2 7 1 5 5)) =
  [[],[],[⟨0,4,0,0,1,4⟩],[],[],[⟨0,0,1,0,1,5⟩],[],[],
   [⟨0,5,0,0,1,5⟩],[⟨0,4,0,0,1,4⟩],[],[]] := by decide

theorem fiveQuadraticSub (W : Int) :
  (-2*W)^2+(-2*W)*W+W^2 = 3*W^2 ∧
  2*(-2*W)*W-2*W^2 = -6*W^2 := by grind

theorem twoHalfSlope (r g : Int) : g*r+r*(g+r^2)=r^3+2*g*r := by grind

#print axioms negativeLinearTable
#print axioms fiveExceptionalLayers
#print axioms twoExceptionalLayers
#print axioms fiveQuadraticSub
#print axioms twoHalfSlope
