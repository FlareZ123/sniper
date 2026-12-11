import Std
namespace BridgeCapResponse21

def oddLabel (a : Fin 4) : Nat := 1 + 2 * a.val
def delta (a b : Fin 4) : Nat := (oddLabel b + 8 - oddLabel a) % 8
def weight (d k : Nat) (a b : Fin 4) : Nat :=
  (d * oddLabel a + k * delta a b) % 8

def cap0Proper (a b : Fin 4) (r s x y h u : Fin 2) : Prop :=
  weight 2 (x.val + h.val) a b != weight 2 (y.val + h.val) a b ∧
  weight 5 (r.val + s.val + x.val + y.val + u.val) a b !=
    weight 1 u.val a b

def cap1Proper (a b : Fin 4) (r s x y h u : Fin 2) : Prop :=
  weight 2 (x.val + h.val) a b != weight 2 (y.val + h.val) a b ∧
  weight 3 (r.val + s.val + u.val) a b !=
    weight 3 (u.val + x.val + y.val) a b

def cap0BoundaryOK (a b : Fin 4) (r s : Fin 2) : Prop :=
  if delta a b = 4 then r.val != s.val else r.val = s.val

def cap1BoundaryOK (r s : Fin 2) : Prop := r.val = s.val

/-- The (5,1,2,2) bridge cap has equal boundary bits for pair difference
    2 or 6, and unequal boundary bits for opposite odd labels (difference 4). -/
theorem cap0_response :
    ∀ (a b : Fin 4), a ≠ b → ∀ (r s : Fin 2),
      (∃ x y h u : Fin 2, cap0Proper a b r s x y h u) ↔
        cap0BoundaryOK a b r s := by
  decide

/-- The (3,3,2,2) bridge cap always requires equal boundary bits, for every
    pair of distinct odd labels. -/
theorem cap1_response :
    ∀ (a b : Fin 4), a ≠ b → ∀ (r s : Fin 2),
      (∃ x y h u : Fin 2, cap1Proper a b r s x y h u) ↔
        cap1BoundaryOK r s := by
  decide

#print axioms cap0_response
#print axioms cap1_response
end BridgeCapResponse21
