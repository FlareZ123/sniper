import Lean
import Std
namespace UnionAnchors80
open Lean.Grind Std
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000

def out (a b : Fin 7) : Prop := 1≤(b.val+7-a.val)%7 ∧ (b.val+7-a.val)%7≤3
instance (a b : Fin 7) : Decidable (out a b) := inferInstanceAs (Decidable (_ ∧ _))

def safe (a b c : Fin 7) : Prop := c≠a ∧ c≠b ∧ ¬(out c a ∧ out c b)
instance (a b c : Fin 7) : Decidable (safe a b c) := inferInstanceAs (Decidable (_ ∧ _))

theorem no_mutual : ∀ a b : Fin 7, out a b → ¬out b a := by decide

theorem out_three : ∀ a : Fin 7, ∃ b c d : Fin 7, b.val<c.val ∧ c.val<d.val ∧ out a b ∧ out a c ∧ out a d ∧ (∀ x, out a x → x=b ∨ x=c ∨ x=d) := by decide

theorem safe_three : ∀ a b : Fin 7, a≠b → ∃ c d e : Fin 7, c.val<d.val ∧ d.val<e.val ∧ safe a b c ∧ safe a b d ∧ safe a b e := by decide

-- Thus a singleton a which exposes two variables to a doubleton {b,c}
-- is excluded from that doubleton's variable positions. This kills the
-- Q1^2*Q2 cross-exposure term in the upper-bound construction.
theorem exposure_exclusion (a b c : Fin 7) (h1:out a b) (h2:out a c) : ¬safe b c a := by
  intro h; exact h.2.2 ⟨h1,h2⟩

#print axioms no_mutual
#print axioms out_three
#print axioms safe_three
#print axioms exposure_exclusion
end UnionAnchors80
