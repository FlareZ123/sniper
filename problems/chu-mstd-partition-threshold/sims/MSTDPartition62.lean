import Std
namespace MSTDPartition62

def sumset (a b : List Nat) : List Nat := (a.flatMap fun i => b.map (i+·)).eraseDups
def differences (a : List Nat) : List Int := (a.flatMap fun i => a.map fun (j : Nat) => Int.ofNat i - Int.ofNat j).eraseDups
def isMSTD (a : List Nat) : Bool := (sumset a a).length > (differences a).length
def complement (n : Nat) (a b : List Nat) : List Nat := (List.range n).filter fun i => !(a.contains i || b.contains i)
def valid (n : Nat) (a b : List Nat) : Bool :=
  a.Nodup && b.Nodup && a.all (fun i => i<n && !b.contains i) && b.all (· < n) &&
  isMSTD a && isMSTD b && isMSTD (complement n a b)
def A : List Nat := [0,2,3,4,7,11,12,14]
def B : List Nat := [13,15,16,17,20,24,25,27]
def B2 : List Nat := B ++ [28,29]
def B3 : List Nat := [15,16,18,19,20,23,27,28,30,31]
def B4 : List Nat := B3 ++ [32]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnesses : valid 28 A B = true ∧ valid 30 A B2 = true ∧ valid 31 A B2 = true ∧
  valid 32 A B3 = true ∧ valid 33 A B4 = true ∧ valid 34 A B4 = true := by decide

def leftHoles : List Nat := [2,4,5,6,9,13,14,16]
def rightHoles : List Nat := [3,5,6,10,13,14,15,17]
def L : List Nat := complement 32 leftHoles []
def R : List Nat := complement 32 rightHoles []
def missing (k : Nat) (a b : List Nat) : List Nat := (List.range (k+1)).filter fun i => !(sumset a b).contains i
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fringe : missing 31 L L = [5] ∧ missing 31 R R = [] ∧ missing 15 L R = [6] := by decide

theorem twoHolesMSTD : isMSTD leftHoles = true ∧ isMSTD rightHoles = true := by decide
theorem sizes29 (a b c : Nat) (ha : 8 <= a) (hab : a <= b) (hbc : b <= c) (hs : a+b+c <= 29) :
  a <= 9 ∧ b <= 10 := by omega
theorem gapTail (n : Nat) (hn : 64 <= n) : n > 3*16 ∧ 4*16 <= n := by omega
theorem countExcess : 2*(1:Int)-1=1 := by decide
theorem thresholdBound (k q r : Nat) (hk : k=3*q+r) (_hr : r<3) (hq : 1<=q) :
  28*(q-1)+10*(3+r) <= 10*k := by omega

#print axioms witnesses
#print axioms fringe
#print axioms twoHolesMSTD
#print axioms sizes29
#print axioms gapTail
#print axioms countExcess
#print axioms thresholdBound
end MSTDPartition62
