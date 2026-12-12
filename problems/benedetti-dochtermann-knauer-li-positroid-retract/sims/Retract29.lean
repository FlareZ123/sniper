import Std

namespace Retract29
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

def els (m : Nat) : List Nat := (List.range 4).filter fun i => m.testBit i
def card (m : Nat) : Nat := (els m).length
def gale (a b : Nat) : Bool :=
  card a == card b && ((els a).zip (els b)).all (fun (i,j) => i <= j)
def masks : List Nat := List.range 16
def lpm (u l : Nat) : List Nat := masks.filter fun b => gale u b && gale b l
def allLPM : List (List Nat) := masks.flatMap fun u =>
  (masks.filter fun l => gale u l).map fun l => lpm u l

def rk (bs : List Nat) (s : Nat) : Nat :=
  bs.foldl (fun r b => max r (card (b &&& s))) 0

def quot (a b : List Nat) : Bool := masks.all fun s =>
  (List.range 4).all fun i => s.testBit i ||
    (rk a (s+2^i) + rk b s <= rk b (s+2^i) + rk a s)

def P : List Nat := [3,5,6,10,12]
def Q1 : List Nat := [2,4]
def Q2 : List Nat := [1,2,4,8]
def M1 : List Nat := [7,11,13]
def M2 : List Nat := [11,13,14]

theorem lpm_count : allLPM.length = 42 := by decide
theorem four_bounds_are_lpm :
    allLPM.contains Q1 = true ∧ allLPM.contains Q2 = true ∧
    allLPM.contains M1 = true ∧ allLPM.contains M2 = true := by decide
theorem four_quotients :
    quot Q1 P = true ∧ quot Q2 P = true ∧ quot P M1 = true ∧ quot P M2 = true := by decide
theorem no_intermediate :
    allLPM.any (fun R => quot Q1 R && quot Q2 R && quot R M1 && quot R M2) = false := by decide

theorem hull_not_monotone : quot Q1 (lpm 3 12) = false := by decide

#print axioms lpm_count
#print axioms four_bounds_are_lpm
#print axioms four_quotients
#print axioms no_intermediate
#print axioms hull_not_monotone
end Retract29
