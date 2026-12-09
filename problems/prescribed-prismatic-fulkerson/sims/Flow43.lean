import Std

namespace SniperFlow43

def bit (b : Bool) : Int := if b then 1 else 0

def div4 (a b c d : Bool) : Int := bit b + bit d - bit a - bit c

def pure (a b c d : Bool) : Bool := (a == c) && (b == d) && (a != b)

-- a,b are the incoming and outgoing reversal indicators of the first visit;
-- c,d those of the second visit.
theorem evenDivergence_iff_bothToggle (a b c d : Bool) :
    div4 a b c d % 2 = 0 ↔ ((a != b) ↔ (c != d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem pure_iff_extreme (a b c d : Bool) :
    pure a b c d = true ↔ (div4 a b c d = 2 ∨ div4 a b c d = -2) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem pure_iff_sameToggle (a b c d : Bool) :
    pure a b c d = true ↔ ((a != b) ∧ (c != d) ∧ (a = c)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem complementary_divergence (a b c d : Bool) :
    div4 (!a) (!b) (!c) (!d) = -div4 a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms evenDivergence_iff_bothToggle
#print axioms pure_iff_extreme
#print axioms pure_iff_sameToggle
#print axioms complementary_divergence
end SniperFlow43
