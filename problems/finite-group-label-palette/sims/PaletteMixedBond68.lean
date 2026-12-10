import Std

def I (B t : Fin 2) : Nat := 2*B.val+t.val
def O (B t : Fin 2) : Nat := 2*(1-B.val)+1-t.val
def opp (b : Fin 2) : Fin 2 := ⟨1-b.val, by omega⟩
def R (B t : Fin 2) (k : Fin 3) : Nat := (2*B.val+3+t.val+k.val)%4

theorem impossible_opposite_reference : ∀ (B t : Fin 2) (k : Fin 3),
  R B t k ≠ I (opp B) t := by decide

theorem mixed_leaf_color : ∀ (C B D : Fin 2), B ≠ D →
  (C.val+(1-C.val)+B.val+D.val)%2=0 := by decide

theorem same_leaf_color : ∀ D : Fin 2, (1+1+2*D.val)%2=0 := by decide

theorem cap_references_distinct : ∀ D t : Fin 2, I D t ≠ O D t := by decide

theorem negative_mixed_ref_distinct : ∀ D t : Fin 2, I D t ≠ O D (opp t) := by decide

#print axioms impossible_opposite_reference
#print axioms mixed_leaf_color
#print axioms same_leaf_color
#print axioms cap_references_distinct
#print axioms negative_mixed_ref_distinct
