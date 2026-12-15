import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option warningAsError true

namespace BajnokReview52

def member11 (x : Fin 11) : Prop := x.val = 0 ∨ x.val = 1 ∨ x.val = 2 ∨ x.val = 4 ∨ x.val = 5 ∨ x.val = 7
instance (x : Fin 11) : Decidable (member11 x) := inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _ ∨ _ ∨ _))

def triple11 (r : Fin 11) : Prop := ∃ x y z : Fin 11, member11 x ∧ member11 y ∧ member11 z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y + z = r
instance (r : Fin 11) : Decidable (triple11 r) := inferInstanceAs (Decidable (∃ x y z : Fin 11, member11 x ∧ member11 y ∧ member11 z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y + z = r))

theorem exactTripleImage : ∀ r : Fin 11, triple11 r ↔ r ≠ 4 := by decide

-- A genuine six-term modular AP is exactly the image of Fin 6 under a+i*d.
def isAP11 (a d : Fin 11) : Prop := ∀ x : Fin 11, member11 x ↔ ∃ i : Fin 6, x = a + (Fin.ofNat 11 i.val) * d
instance (a d : Fin 11) : Decidable (isAP11 a d) := inferInstanceAs (Decidable (∀ x : Fin 11, member11 x ↔ ∃ i : Fin 6, x = a + (Fin.ofNat 11 i.val) * d))

theorem noAP : ¬ ∃ a d : Fin 11, isAP11 a d := by decide

-- Exact cardinalities use an explicit duplicate-free complete list of residues.
def A : List (Fin 11) := [0,1,2,4,5,7]
def S : List (Fin 11) := [0,1,2,3,5,6,7,8,9,10]

theorem exactSizes : A.Nodup ∧ A.length = 6 ∧ S.Nodup ∧ S.length = 10 ∧ (∀ x : Fin 11, x ∈ A ↔ member11 x) ∧ (∀ x : Fin 11, x ∈ S ↔ triple11 x) := by decide

theorem primeAndRange : (∀ d : Fin 11, 1 < d.val → 11 % d.val ≠ 0) ∧ 2 ≤ 3 ∧ 3 ≤ 6-2 ∧ 3*(6-3)+1 = 10 ∧ 3*(6-3)+1 < 11 := by decide

#print axioms exactTripleImage
#print axioms noAP
#print axioms exactSizes
#print axioms primeAndRange
end BajnokReview52
