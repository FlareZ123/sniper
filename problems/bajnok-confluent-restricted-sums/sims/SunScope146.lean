import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SunScope146

def decAll (n : Nat) (P : Fin n → Prop) (h : ∀ i, Decidable (P i)) : Decidable (∀ i, P i) :=
  match n with
  | 0 => isTrue (fun i => Fin.elim0 i)
  | n+1 => @decidable_of_iff _ _ Fin.forall_fin_succ.symm (@instDecidableAnd _ _ (h 0) (decAll n (fun i => P i.succ) (fun i => h i.succ)))

def decEx (n : Nat) (P : Fin n → Prop) (h : ∀ i, Decidable (P i)) : Decidable (∃ i, P i) :=
  match n with
  | 0 => isFalse (fun ⟨i, _⟩ => Fin.elim0 i)
  | n+1 => @decidable_of_iff _ _ Fin.exists_fin_succ.symm (@instDecidableOr _ _ (h 0) (decEx n (fun i => P i.succ) (fun i => h i.succ)))

local instance (n : Nat) (P : Fin n → Prop) [h : ∀ i, Decidable (P i)] : Decidable (∀ i, P i) := decAll n P h
local instance (n : Nat) (P : Fin n → Prop) [h : ∀ i, Decidable (P i)] : Decidable (∃ i, P i) := decEx n P h

abbrev G := Fin 6

-- Lexicographically indexed permutations of 0,1,2, multiplication by composition.
def table : Fin 6 → Fin 6 → Fin 6 := fun i j =>
  (#v[(#v[0,1,2,3,4,5] : Vector G 6), #v[1,0,4,5,2,3], #v[2,3,0,1,5,4],
      #v[3,2,5,4,0,1], #v[4,5,1,0,3,2], #v[5,4,3,2,1,0]] : Vector (Vector G 6) 6).get i |>.get j

def mul (x y : G) : G := table x y

def inv (x : G) : G := (#v[0,1,2,4,3,5] : Vector G 6).get x

theorem group_axioms :
  (∀ a b c : G, mul (mul a b) c = mul a (mul b c)) ∧
  (∀ a : G, mul 0 a = a ∧ mul a 0 = a) ∧
  (∀ a : G, mul a (inv a) = 0 ∧ mul (inv a) a = 0) := by decide

def pow (g : G) : Nat → G
  | 0 => 0
  | n+1 => mul (pow g n) g

theorem smallest_order_two :
  (∃ a : G, a ≠ 0 ∧ pow a 2 = 0) ∧
  (∀ a : G, a ≠ 0 → pow a 1 ≠ 0) := by decide

def A : List G := [1,2]

def path3 (g : G) : Prop := ∃ x y z : G,
  x ∈ A ∧ y ∈ A ∧ z ∈ A ∧ x ≠ y ∧ y ≠ z ∧ mul (mul x y) z = g

local instance (g : G) : Decidable (path3 g) := by unfold path3; infer_instance

theorem path_exact : ∀ g : G, path3 g ↔ g = 5 := by decide

theorem violation : (A.eraseDups).length = 2 ∧
  ((List.finRange 6).filter (fun g => decide (path3 g))).length = 1 ∧
  min 2 (3*2-2*3+1+3%2) = 2 := by decide

end SunScope146

#print axioms SunScope146.group_axioms
#print axioms SunScope146.smallest_order_two
#print axioms SunScope146.path_exact
#print axioms SunScope146.violation
