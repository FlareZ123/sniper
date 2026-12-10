import Std
namespace Microcanonical31
def blocks5 : List (List Nat) := [[0,1,2,3], [0,4,5,6], [1,4,7,8], [2,5,7,9], [3,6,8,9]]
def blocks6 : List (List Nat) := [[0,1,2,3], [4,5,6,7], [0,4,8,9], [1,5,10,11], [2,6,8,10], [3,7,9,11]]
def mult (B : List (List Nat)) (v : Nat) : Nat := (B.filter (fun b => b.contains v)).length
def pm (B : List (List Nat)) (v w : Nat) : Nat := (B.filter (fun b => b.contains v && b.contains w)).length
def deg (B : List (List Nat)) (n v : Nat) : Nat := ((List.range n).filter (fun w => v != w && pm B v w > 0)).length
theorem sizes5 : blocks5.length = 5 ∧ blocks5.all (fun B => B.length == 4 && B.Nodup) := by decide
theorem sizes6 : blocks6.length = 6 ∧ blocks6.all (fun B => B.length == 4 && B.Nodup) := by decide
theorem pair_disjoint5 : ∀ v w : Fin 10, v ≠ w → pm blocks5 v.val w.val ≤ 1 := by decide
theorem pair_disjoint6 : ∀ v w : Fin 12, v ≠ w → pm blocks6 v.val w.val ≤ 1 := by decide
theorem twice5 : ∀ v : Fin 10, mult blocks5 v.val = 2 := by decide
theorem twice6 : ∀ v : Fin 12, mult blocks6 v.val = 2 := by decide
theorem parity5 : ∀ v : Fin 10, deg blocks5 10 v.val = 6 := by decide
theorem parity6 : ∀ v : Fin 12, deg blocks6 12 v.val = 6 := by decide
theorem coin_base : ∀ r : Fin 5, ∃ a : Fin 5, ∃ b : Fin 5, 20+r.val = 5*a.val+6*b.val := by decide
theorem eleven_residue : 55 % 3 = 1 := by decide
#print axioms sizes5
#print axioms sizes6
#print axioms pair_disjoint5
#print axioms pair_disjoint6
#print axioms twice5
#print axioms twice6
#print axioms parity5
#print axioms parity6
#print axioms coin_base
#print axioms eleven_residue
end Microcanonical31
