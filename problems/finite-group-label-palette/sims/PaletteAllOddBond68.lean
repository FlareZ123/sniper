import Std

def opp (t : Fin 2) : Fin 2 := ⟨1-t.val, by omega⟩
def ref (B t : Fin 2) : Nat := 2*B.val+t.val
def outer (B t a b : Fin 2) : Nat := (2*B.val+3+t.val+a.val+b.val)%4
def safe (kind bit : Fin 2) (R : Nat) : Bool :=
  if kind.val = 1 then bit.val != R%2 else bit.val == R%2

theorem opposite_sign_two_through : ∀ B t p q r s : Fin 2,
  ∃ a b : Fin 2,
    (outer B t a b)%2 = (outer B (opp t) a (opp b))%2 ∧
    (safe p a (outer B t a b) || safe q a (outer B (opp t) a (opp b))) = true ∧
    (safe r b (outer B t a b) || safe s (opp b) (outer B (opp t) a (opp b))) = true := by decide

theorem opposite_sign_direct_genuine : ∀ B t r s : Fin 2,
  ∃ a b : Fin 2,
    outer B t a b ≠ outer B (opp t) a (opp b) ∧
    (safe r b (outer B t a b) || safe s (opp b) (outer B (opp t) a (opp b))) = true := by decide

def O (B t : Fin 2) : Nat := 2*(1-B.val)+1-t.val

theorem two_centers_ref : ∀ B t p q : Fin 2,
  (if p = 0 then ref B t else O B t) ≠ (if q = 0 then ref B t else O B t) →
  p = 0 ∨ q = 0 := by decide

#print axioms opposite_sign_two_through
#print axioms opposite_sign_direct_genuine
#print axioms two_centers_ref
