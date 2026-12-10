import Std
namespace DeficitNineSlackTwo112
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def C2 (n : Nat) := n*(n-1)/2
def loss (c : Nat) := 45*c-C2 (9+c)
theorem pairRange : ∀ p : Fin 72, C2 (p.val+20) ≤ 45*p.val →
  10≤p.val ∧ p.val≤41 ∧ 45*p.val≤C2 (p.val+20)+135 := by decide
theorem largeCost : ∀ c : Fin 42, 6≤c.val → C2 (9+c.val)+135<45*c.val := by decide
theorem smallCosts : loss 2=35 ∧ loss 3=69 ∧ loss 4=102 ∧ loss 5=134 ∧
  135<4*35 ∧ 135<2*69 ∧ 135<35+102 ∧ 135<2*35+69 ∧ 135<35+134 := by decide

def crossmax (n a : Nat) : Nat :=
  if n=0 ∨ 10*n<a then 0 else
  let b:=a/n
  let c:=a%n
  (n-c)*b*(10-b)+c*(b+1)*(9-b)
def possibleUnion (p s u exc unused : Nat) : Bool :=
  let q:=p+20
  let ordinary:=p-2*exc-unused
  let n:=ordinary-s
  let h0:=(q+7)/9
  let h1:=(q-1-10+8)/9
  let E:=10*ordinary-((q-11*exc)*h0+11*exc*h1)
  decide (s+10≤u ∧ u≤q ∧ u*(q-u)≤25*n+30*exc ∧ C2 q≤C2 u+45*n+55*exc) &&
    (List.range (11*exc+1)).any fun i =>
      decide (i≤u ∧ u+11*exc≤q+i) &&
      let base:=(u-i)*h0+i*h1
      (List.range (10*n+1)).any fun a =>
        decide (base≤a+10*s ∧ a+10*s≤base+E ∧ u*(q-u)≤crossmax n a+i*(11-i))

def checkLayer (p exc unused r h : Nat) : Bool :=
  if 1≤r ∧ 1≤h ∧ h≤r ∧ 2*r+h≤p ∧ 11+2*h<2*(r-h+1) then
    let bad:=2*exc+unused
    (List.range (min bad h+1)).all fun x =>
      let b:=min (r-(bad-x)) ((11+2*h)/2)
      let s:=h-x+b
      decide (1≤b ∧ b≤r ∧ 2*b≤11+2*h ∧ 2≤s ∧ s≤p-bad) &&
        (List.range (p-r+9-h+1)).all fun u => !(possibleUnion p s u exc unused)
  else true

def layers (p exc unused : Nat) : Bool :=
  (List.range (p+1)).all fun r => (List.range (p+1)).all fun h => checkLayer p exc unused r h

theorem layer14 : layers 14 0 0=true := by decide
theorem layer17 : layers 17 0 0=true := by decide
theorem layer20 : layers 20 0 0=true := by decide
theorem layer21 : layers 21 0 0=true := by decide
theorem layer22 : layers 22 0 0=true := by decide
theorem layer22u : layers 22 0 1=true := by decide
theorem layer22e : layers 22 1 0=true := by decide
theorem layer24 : layers 24 0 0=true := by decide
theorem layer25 : layers 25 0 0=true := by decide
theorem layer26 : layers 26 0 0=true := by decide
theorem layer26u : layers 26 0 1=true := by decide
theorem layer26e : layers 26 1 0=true := by decide
theorem layer30 : layers 30 0 0=true := by decide
theorem rank35 : 9*6=54 ∧ 350-55*6=20 ∧ 55-20=35 ∧ 9<19 := by decide
#print axioms pairRange
#print axioms largeCost
#print axioms smallCosts
#print axioms layer14
#print axioms layer17
#print axioms layer20
#print axioms layer21
#print axioms layer22
#print axioms layer22u
#print axioms layer22e
#print axioms layer24
#print axioms layer25
#print axioms layer26
#print axioms layer26u
#print axioms layer26e
#print axioms layer30
#print axioms rank35
end DeficitNineSlackTwo112
