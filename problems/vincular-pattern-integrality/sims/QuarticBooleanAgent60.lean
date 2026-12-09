import Std

namespace QuarticBooleanAgent60

def indicator (b : Bool) : Nat := if b then 1 else 0

def violations (x₁ x₂ y₁ y₂ : Bool) : Nat :=
  indicator (x₁ != y₁) + indicator (x₁ != y₂) +
  indicator (x₂ != y₁) + indicator (x₂ == y₂)

theorem squareOdd (x₁ x₂ y₁ y₂ : Bool) :
    violations x₁ x₂ y₁ y₂ % 2 = 1 := by
  cases x₁ <;> cases x₂ <;> cases y₁ <;> cases y₂ <;> decide

theorem squareRange (x₁ x₂ y₁ y₂ : Bool) :
    1 ≤ violations x₁ x₂ y₁ y₂ ∧ violations x₁ x₂ y₁ y₂ ≤ 3 := by
  cases x₁ <;> cases x₂ <;> cases y₁ <;> cases y₂ <;> decide

theorem twoSquareEven (a b c d e f g h : Bool) :
    (violations a b c d + violations e f g h) % 2 = 0 := by
  have h₁ := squareOdd a b c d
  have h₂ := squareOdd e f g h
  omega

-- A unit violating entry on each of the four edges is determined by its
-- left-endpoint bit. The other bit is its complement on three edges and
-- unchanged on the bottom-right edge. Four vertex-balance tests cannot hold.
theorem noBalancedOrientation (a b c d : Bool) :
    ((a != b) && (c != d) && ((!a) != (!c)) && ((!b) != d)) = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms squareOdd
#print axioms squareRange
#print axioms twoSquareEven
#print axioms noBalancedOrientation

end QuarticBooleanAgent60
