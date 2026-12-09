import Lean

namespace SandwichFull42

def Active (f r g : Nat) : Prop := f ≤ g ∧ g < r

-- A non-swallowed old interval meeting an interior gap meets an endpoint gap.
theorem outside_meets_end (i j g f r : Nat)
    (ig : i ≤ g) (gj : g ≤ j) (ag : Active f r g)
    (outside : ¬ (i < f ∧ r ≤ j)) : Active f r i ∨ Active f r j := by
  unfold Active at *
  omega

-- Every non-swallowed interval avoids all center gaps bounded by extremal ends.
theorem center_clear (i j g f r L R : Nat)
    (ig : i ≤ g) (gj : g ≤ j) (Lg : L ≤ g) (gR : g < R)
    (left : Active f r i → r ≤ L)
    (right : Active f r j → R ≤ f)
    (outside : ¬ (i < f ∧ r ≤ j)) : ¬ Active f r g := by
  intro ag
  rcases outside_meets_end i j g f r ig gj ag outside with a | a
  · unfold Active at ag
    have x := left a
    omega
  · unfold Active at ag
    have x := right a
    omega

-- Old unswallowed endpoints cannot lie strictly between center gaps.
theorem center_no_old_endpoint (i j f r L R : Nat)
    (iL : i ≤ L) (Rj : R ≤ j+1) (fr : f < r)
    (left : Active f r i → r ≤ L)
    (right : Active f r j → R ≤ f)
    (outside : ¬ (i < f ∧ r ≤ j)) :
    ¬ (L < f ∧ f < R) ∧ ¬ (L < r ∧ r < R) := by
  unfold Active at *
  omega

-- For a sorted sequence the first and last of any consecutive window suffice.
theorem window_between (g : Nat → Nat) (mono : ∀ a b, a ≤ b → g a ≤ g b)
    (p q f r : Nat) (ap : Active f r (g p)) (aq : Active f r (g q)) :
    ∀ x, p ≤ x → x ≤ q → Active f r (g x) := by
  intro x px xq
  unfold Active at *
  have a := mono p x px
  have b := mono x q xq
  omega

-- Any set of h or more consecutive occurrences in an interval exposes a window.
theorem capacity_window (g : Nat → Nat) (mono : ∀ a b, a ≤ b → g a ≤ g b)
    (p q f r h : Nat) (hpos : 0 < h) (enough : p + h - 1 ≤ q)
    (ap : Active f r (g p)) (aq : Active f r (g q)) :
    Active f r (g (p+h-1)) := by
  apply window_between g mono p q f r ap aq
  · omega
  · exact enough

-- If the left/right boundary regions meet, together they cover all gaps.
theorem boundary_cover (i j g L R : Nat)
    (ig : i ≤ g) (gj : g ≤ j) (meet : R ≤ L) :
    (i ≤ g ∧ g < L) ∨ (R ≤ g ∧ g ≤ j) := by omega

#print axioms outside_meets_end
#print axioms center_clear
#print axioms center_no_old_endpoint
#print axioms window_between
#print axioms capacity_window
#print axioms boundary_cover
end SandwichFull42
