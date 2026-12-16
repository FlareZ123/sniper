import Std
namespace PerfectDeficitEight112
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def C2 (n : Nat) := n*(n-1)/2
def loss (c : Nat) := 36*c-C2 (8+c)

theorem pairRange : ∀ p : Fin 56, C2 (p.val+16) ≤ 36*p.val →
  8≤p.val ∧ p.val≤33 ∧ 36*p.val≤C2 (p.val+16)+90 := by decide
theorem largeCost : ∀ c : Fin 34, 5≤c.val → C2 (8+c.val)+90<36*c.val := by decide
theorem smallCosts : loss 2=27 ∧ loss 3=53 ∧ loss 4=78 ∧
  90<4*27 ∧ 90<2*53 ∧ 90<27+78 ∧ 90<2*27+53 := by decide

def zeroRowRankCheck (p H : Nat) : Prop :=
  let q:=p+16
  let h0:=(q+6)/8
  let delta:=h0-1
  let E:=9*p-q*h0
  let L:=q-H
  let X2:=(E-H+1)*(E-H+1)+H-1
  let A:=H*delta+E
  let B:=H*delta*delta+10*delta*E+9*X2
  1≤H → H≤E → L≤p+1 → B*(p+1-L)<A*A
instance (p H : Nat) : Decidable (zeroRowRankCheck p H) := by unfold zeroRowRankCheck; infer_instance

theorem zeroRank17 : ∀ H : Fin 42, zeroRowRankCheck 17 H.val := by decide
theorem zeroRank25 : ∀ H : Fin 42, zeroRowRankCheck 25 H.val := by decide

def schurCheck (p H : Nat) : Prop :=
  let q:=p+16
  let h0:=(q+6)/8
  let delta:=h0-1
  let E:=9*p-q*h0
  let L:=q-H
  1≤H → H≤E → L≤p+1 →
  E=16 ∧ 8*h0=q ∧ 9<delta*(delta+1) ∧
  ((H=15 ∧ p+1-L=0 ∧ E-H=1) ∨ (H=16 ∧ p+1-L=1 ∧ 9<H-1 ∧ E=H))
instance (p H : Nat) : Decidable (schurCheck p H) := by unfold schurCheck; infer_instance
theorem schur16 : ∀ H : Fin 42, schurCheck 16 H.val := by decide
theorem schur24 : ∀ H : Fin 42, schurCheck 24 H.val := by decide

def crossmax (n a : Nat) : Nat :=
  if n=0 ∨ 9*n<a then 0 else
  let b:=a/n
  let c:=a%n
  (n-c)*b*(9-b)+c*(b+1)*(8-b)

def possibleUnion (p s u : Nat) : Bool :=
  let q:=p+16
  let n:=p-s
  let h0:=(q+6)/8
  let E:=9*p-q*h0
  decide (s+9≤u ∧ u≤q ∧ u*(q-u)≤20*n ∧ C2 q≤C2 u+36*n) &&
    (List.range (9*n+1)).any fun a =>
      decide (h0*u≤a+9*s ∧ a+9*s≤h0*u+E ∧ u*(q-u)≤crossmax n a)

def disjointPossible (p i : Nat) : Bool :=
  let q:=p+16
  let h0:=(q+6)/8
  let E:=9*p-q*h0
  let n:=p-1-i
  (List.range (9*n+1)).any fun a =>
    decide (9*h0≤a+9 ∧ a+9≤9*h0+E ∧ 9*(q-9)≤crossmax n a)

def disjointCheck (p md : Nat) : Bool :=
  (List.range p).all fun i => !(decide (md<i) && disjointPossible p i)
theorem disjoint13 : disjointCheck 13 0=true := by decide
theorem disjoint14 : disjointCheck 14 2=true := by decide
theorem disjoint20 : disjointCheck 20 2=true := by decide
theorem disjoint21 : disjointCheck 21 4=true := by decide

def layerCheck (p md r h : Nat) : Bool :=
  if 1≤r ∧ 1≤h ∧ h≤r ∧ 2*r+h≤p ∧
    ¬ ((h=1 ∧ 3*(r-h)+2≤r+8) ∨ (2≤h ∧ 2*(r-h+1)≤8+2*h)) then
    let b:=if p=21 ∧ r=5 ∧ h=1 then 4 else
      if h=1 then min (r-md/2) 5 else min r (4+h)
    decide (1≤b ∧ b≤r ∧ 2*b≤8+2*h) &&
      (List.range (p-r+8-h+1)).all fun u => !(possibleUnion p (h+b) u)
  else true

def layers (p md : Nat) : Bool :=
  (List.range (p+1)).all fun r => (List.range (p+1)).all fun h => layerCheck p md r h
theorem layer13 : layers 13 0=true := by decide
theorem layer14 : layers 14 2=true := by decide
theorem layer20 : layers 20 2=true := by decide
theorem layer21 : layers 21 4=true := by decide

#print axioms pairRange
#print axioms largeCost
#print axioms smallCosts
#print axioms zeroRank17
#print axioms zeroRank25
#print axioms schur16
#print axioms schur24
#print axioms disjoint13
#print axioms disjoint14
#print axioms disjoint20
#print axioms disjoint21
#print axioms layer13
#print axioms layer14
#print axioms layer20
#print axioms layer21
end PerfectDeficitEight112
