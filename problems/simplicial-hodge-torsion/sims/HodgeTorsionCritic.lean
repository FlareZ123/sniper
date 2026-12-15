import Std

namespace HodgeTorsionCritic

def units (u : Fin 4) : Nat := 2*u.val+1
def shift (u : Fin 4) : Nat := if units u = 3 || units u = 5 then 4 else 0
def act (side : Bool) (u : Fin 4) (i : Fin 8) : Fin 8 :=
  ⟨(units u*i.val + if side then shift u else 0) % 8, Nat.mod_lt _ (by decide)⟩
def hClass (i : Fin 8) : Nat :=
  if i.val = 0 then 0 else if i.val = 4 then 1 else if i.val % 2 = 0 then 2 else 3
def kClass (i : Fin 8) : Nat :=
  if i.val % 4 = 0 then 0 else if i.val = 1 || i.val = 7 then 1 else
  if i.val = 2 || i.val = 6 then 2 else 3

theorem hOrbit : ∀ i j : Fin 8, (∃ u : Fin 4, act false u i = j) ↔ hClass i = hClass j := by decide
theorem kOrbit : ∀ i j : Fin 8, (∃ u : Fin 4, act true u i = j) ↔ kClass i = kClass j := by decide

def evens : List (Fin 8) := [0,2,4,6]
def odds : List (Fin 8) := [1,3,5,7]
def image (cls : Fin 8 → Nat) (is : List (Fin 8)) : Nat :=
  is.foldl (fun a i => Nat.xor a (2^(cls i))) 0

theorem relationImages : image hClass evens = 3 ∧ image hClass odds = 0 ∧
  image kClass evens = 0 ∧ image kClass odds = 0 := by decide

def affine (u : Fin 4) (b : Fin 8) (i : Fin 8) : Fin 8 :=
  ⟨(units u*i.val+b.val)%8, Nat.mod_lt _ (by decide)⟩

theorem parityBlocksInvariant : ∀ (u : Fin 4) (b i : Fin 8),
  (affine u b i).val % 2 = (i.val+b.val)%2 := by decide

def relLengths : List Nat := [8,2,2,2,4,4,4,6,6,8,12,12]
theorem faceCounts : relLengths.length = 12 ∧ relLengths.sum = 70 ∧
  8*(9+3*relLengths.sum+relLengths.length) = 1848 ∧
  8*(12+12*relLengths.sum) = 6816 ∧ 8*(9*relLengths.sum) = 5040 := by decide

#print axioms hOrbit
#print axioms kOrbit
#print axioms relationImages
#print axioms parityBlocksInvariant
#print axioms faceCounts
end HodgeTorsionCritic
