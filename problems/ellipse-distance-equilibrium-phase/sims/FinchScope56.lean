import Std

namespace FinchScope56

-- All denominators are positive. Exact cross-products establish the
-- rational interval conversions; no floating-point arithmetic is used.
theorem aspectBracket :
    5 * 100000000000000 < 2 * 260011967505960 ∧
    (260011967505960 : Nat) < 260011967505963 ∧
    260011967505963 < 3 * 100000000000000 := by decide

theorem reciprocalBracket :
    1000000000000000 < 3 * 384597682019027 ∧
    384597682019027 * 260011967505963 < (1000000000000000 : Nat) * 100000000000000 ∧
    1000000000000000 * 100000000000000 < (384597682019032 : Nat) * 260011967505960 ∧
    5 * 384597682019032 < 2 * 1000000000000000 := by decide

theorem ratioTwoInside : (2 : Nat) * 100000000000000 < 260011967505960 := by decide

#print axioms aspectBracket
#print axioms reciprocalBracket
#print axioms ratioTwoInside
end FinchScope56
