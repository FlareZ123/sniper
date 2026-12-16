import Std
import Std.Tactic

namespace WidthTwo121

def bx (a b : Bool) : Bool := Bool.xor a b

theorem carry_identity : ∀ p q : Fin 2, ∀ a b : Fin 4,
    (p.val + 2*a.val + q.val + 2*b.val) % 8 =
      (p.val+q.val)%2 + 2*((a.val+b.val+p.val*q.val)%4) := by decide

theorem closing_identity : ∀ p q : Fin 2, ∀ a b l r : Fin 4,
    ((p.val + 2*a.val + q.val + 2*b.val + 2*l.val)%8 =
        (p.val+q.val)%2 + 2*r.val) ↔
    ((a.val+b.val+p.val*q.val+l.val)%4 = r.val) := by decide

theorem mixed_loop_support : ∀ r : Fin 4,
    (∃ b : Fin 2, (1+2*b.val+2)%4 = r.val) ↔
    (∃ b : Fin 2, (1+2*b.val)%4 = r.val) := by decide

theorem loop_compatibility : ∀ s n e c b f : Bool,
    (bx (bx s n) e = c ∧ bx (bx (bx b n) f) e = true) ↔
    (f = bx (bx (bx true b) c) s ∧ bx n e = bx c s) := by decide

theorem odd_half_count (n : Nat) : (n/2)%2 = (n%4)/2 := by omega

theorem majority_identity : ∀ x y z : Bool,
    (if x then y || z else y && z) =
    bx (bx (x && y) (x && z)) (y && z) := by decide

theorem majority_repeat : ∀ x y : Bool,
    bx (bx (x && x) (x && y)) (x && y) = x := by decide

theorem product_difference : ∀ x y a b : Bool,
    bx (x && y) (bx x a && bx y b) =
    bx (bx (x && b) (a && y)) (a && b) := by decide

theorem monotone_glue {A B C : Type} (P P' : A → Prop) (Q Q' : B → Prop)
    (T : A → B → C → Prop)
    (hP : ∀ x, P x → P' x) (hQ : ∀ y, Q y → Q' y) (z : C)
    (h : ∃ x y, P x ∧ Q y ∧ T x y z) :
    ∃ x y, P' x ∧ Q' y ∧ T x y z := by
  obtain ⟨x,y,hx,hy,hz⟩ := h
  exact ⟨x,y,hP x hx,hQ y hy,hz⟩

theorem transfer_closure {A : Type} (P P' Q : A → Prop)
    (hP : ∀ x, P x → P' x) (h : ∃ x, P x ∧ Q x) :
    ∃ x, P' x ∧ Q x := by
  obtain ⟨x,hx,hq⟩ := h
  exact ⟨x,hP x hx,hq⟩

#print axioms carry_identity
#print axioms closing_identity
#print axioms mixed_loop_support
#print axioms loop_compatibility
#print axioms odd_half_count
#print axioms majority_identity
#print axioms majority_repeat
#print axioms product_difference
#print axioms monotone_glue
#print axioms transfer_closure
end WidthTwo121
