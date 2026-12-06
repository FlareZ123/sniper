import Std.Tactic

namespace Affine54Agent31

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- F4 encoded by 0,1,a,a+1 with a^2+a+1=0.
def mul (a b : Nat) : Nat :=
  if a==0 || b==0 then 0 else if a==1 then b else if b==1 then a
  else if a==b then if a==2 then 3 else 2 else 1

def digit (p i : Nat) : Nat := p / 4^i % 4

def inBlock (i p : Nat) : Bool :=
  let t := digit p 0; let x := digit p 1; let y := digit p 2
  let u := digit p 3; let v := digit p 4
  if i==0 then x==2 && y==2
  else if i==1 then x==3 && y==2^^^t
  else if i==2 then x==2^^^t && y==3^^^t
  else if i==3 then x==3^^^t && y==3
  else if i<7 then t==2 && y==mul 2 x ^^^ ([0,2,3][i-4]!)
  else if i<10 then t==3 && y==mul 3 x ^^^ (i-7)
  else if i<34 then
    let z := (i-10)/12; let j := (i-10)%12
    let a := if z==0 then v else u
    t==z && (if j<4 then y==j/2 && a==x^^^(j%2)
      else if j<8 then x==(j-4)/2 && a==y^^^2^^^(j%2)
      else x^^^y==2+(j-8)/2 && a==x^^^2^^^(j%2))
  else false

def coverCheck : Bool := (List.range 1024).all fun p => ((List.range 34).filter fun i => inBlock i p).length==1

def sizeCheck : Bool := (List.range 34).all fun i => ((List.range 1024).filter (inBlock i)).length == if i<10 then 64 else 16

theorem cover : coverCheck = true := by decide

theorem sizes : sizeCheck = true := by decide

-- Every proper closed flat containing a block pair can be expanded by
-- affine interpolation and saturation. A separate exact Python witness
-- certifies the pair closures; the general proof in the manuscript is analytic.

-- If the lower bound fails with A<=12, integer volume forces the
-- pure A=11 or A=12 cases, or exactly A=12,B=15,C=4,S=0.
theorem profiles (A B C S : Nat) (hv : 64*A+16*B+4*C+S=1024)
    (hr : A+B+C+S<34) (ha : A≤12) :
    (C=0 ∧ S=0 ∧ 11≤A) ∨ (A=12 ∧ B=15 ∧ C=4 ∧ S=0) := by omega

theorem residueEight (a b c d : Nat) (h : a+b+c+d=8)
    (hab : a%4=b%4) (hac : a%4=c%4) (had : a%4=d%4) : a≠3 := by omega

theorem massBound (c C : Nat) (hc : 1≤c) (hc' : c≤2) (h : c+4*(4-c)≤C) : 10≤C := by omega

theorem componentGap (c d : Nat) (hc : 10≤c) (hd : 7≤d) : 16<c+d := by omega

#print axioms cover
#print axioms sizes
#print axioms profiles
#print axioms residueEight
#print axioms massBound
#print axioms componentGap
end Affine54Agent31
