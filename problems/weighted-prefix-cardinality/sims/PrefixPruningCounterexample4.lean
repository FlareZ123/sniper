import Std
namespace PrefixPruningCounterexample4

/-
Finite reachability is encoded with executable Bool predicates. The former
Prop-valued bounded quantifier over Nat had no computational Decidable
instance, so its decision declarations did not kernel-check as intended.
-/

def expandHist (f : List Nat) : List Nat :=
  (List.range (f.length + 1)).map (fun r =>
    f.getD r 0 + if r = 0 then 0 else f.getD (r-1) 0)

def maxLen (x y : List Nat) : Nat := max x.length y.length

def subHist (e g : List Nat) : Bool :=
  (List.range (maxLen e g)).all (fun r => decide (g.getD r 0 ≤ e.getD r 0))

def removedMass (e g : List Nat) : Nat :=
  ((List.range (maxLen e g)).map (fun r =>
    2^r * (e.getD r 0 - g.getD r 0))).sum

def IsSuccessor (e g : List Nat) (w : Nat) : Bool :=
  subHist e g && decide (removedMass e g = w)

def lowMass (h : List Nat) (s : Nat) : Nat :=
  ((List.range (s+1)).map (fun r => 2^r * h.getD r 0)).sum

def RefinesThrough3 (x y : List Nat) : Bool :=
  decide (lowMass x 0 ≥ lowMass y 0) &&
  decide (lowMass x 1 ≥ lowMass y 1) &&
  decide (lowMass x 2 ≥ lowMass y 2) &&
  decide (lowMass x 3 ≥ lowMass y 3)

def highCount (h : List Nat) (a : Nat) : Nat :=
  ((List.range h.length).map (fun r => if a ≤ r then h.getD r 0 else 0)).sum

def A : List Nat := [1,1,3,1]
def B : List Nat := [1,3,2,1]
def Y : List Nat := [1,2,4,4]
def Z : List Nat := [1,4,1,3,1]

theorem prefix_reaches_A :
    IsSuccessor (expandHist [1]) [1,1] 0 = true ∧
    IsSuccessor (expandHist [1,1]) [1,2,1] 0 = true ∧
    IsSuccessor (expandHist [1,2,1]) A 4 = true := by decide

theorem prefix_reaches_B :
    IsSuccessor (expandHist [1]) [1,1] 0 = true ∧
    IsSuccessor (expandHist [1,1]) [1,2,1] 0 = true ∧
    IsSuccessor (expandHist [1,2,1]) B 4 = true := by decide

theorem B_refines_A : RefinesThrough3 B A = true := by decide

theorem A_reaches_Y : IsSuccessor (expandHist A) Y 16 = true := by decide

theorem B_cannot_reach_Y : IsSuccessor (expandHist B) Y 16 = false := by decide

theorem B_reaches_Z : IsSuccessor (expandHist B) Z 16 = true := by decide

theorem Y_Z_meet_high_quota : highCount Y 3 = 4 ∧ highCount Z 3 = 4 := by decide

theorem A_B_same_current_high_count : highCount A 3 = 1 ∧ highCount B 3 = 1 := by decide

#print axioms prefix_reaches_A
#print axioms B_refines_A
#print axioms A_reaches_Y
#print axioms B_cannot_reach_Y

end PrefixPruningCounterexample4
