import Std

namespace TerminalMixed17

-- Two bad singleton factors would make every pair of three remaining
-- columns contain both a strict p>q and a strict q>p comparison.
theorem threeColumns (p q : Fin 3 → Nat)
    (h01 : p 0 > q 0 ∨ p 1 > q 1) (h02 : p 0 > q 0 ∨ p 2 > q 2)
    (h12 : p 1 > q 1 ∨ p 2 > q 2)
    (g01 : q 0 > p 0 ∨ q 1 > p 1) (g02 : q 0 > p 0 ∨ q 2 > p 2)
    (g12 : q 1 > p 1 ∨ q 2 > p 2) : False := by omega

-- At least two among three labels in a two-type list coincide.
theorem twoTypes (a b c : Bool) : a = b ∨ a = c ∨ b = c := by
  cases a <;> cases b <;> cases c <;> decide

-- If the lower rank order is refined, the maximum retains its true order.
theorem maxMap (f : Nat → Nat) (hf : ∀ a b, a ≤ b → f a ≤ f b)
    (x y : Nat) : f (max x y) = max (f x) (f y) := by
  by_cases h : x ≤ y
  · rw [Nat.max_eq_right h, Nat.max_eq_right (hf x y h)]
  · have h' : y ≤ x := by omega
    rw [Nat.max_eq_left h', Nat.max_eq_left (hf y x h')]

#print axioms threeColumns
#print axioms twoTypes
#print axioms maxMap
end TerminalMixed17
