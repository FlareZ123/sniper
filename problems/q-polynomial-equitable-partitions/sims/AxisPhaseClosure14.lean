import Std

namespace AxisPhaseClosure14

-- The two forbidden target classes never exhaust the three choices modulo 3.
theorem commonOppositeResidue : ∀ a b : Fin 3,
    ∃ c : Fin 3, (a.val + c.val) % 3 ≠ 0 ∧ (b.val + c.val) % 3 ≠ 0 := by decide

-- Two exact-order units can sum to any residue in an odd primary group.
-- At the residue level this is the only issue; higher digits are unrestricted.
theorem twoUnitsThree : ∀ t : Fin 3,
    ∃ a : Fin 3, a.val ≠ 0 ∧ (t.val + 3 - a.val) % 3 ≠ 0 := by decide

theorem twoUnitsFive : ∀ t : Fin 5,
    ∃ a : Fin 5, a.val ≠ 0 ∧ (t.val + 5 - a.val) % 5 ≠ 0 := by decide

-- For positive coprime a,b, the possible a^2+b^2 divide 105, hence a,b <= 10.
-- A pure 3-power norm must have even 2-valuation, so neither result is allowed.
theorem axisGap105 : ∀ a b : Fin 11,
    a.val > 0 → b.val > 0 → Nat.gcd a.val b.val = 1 →
    105 % (a.val*a.val + b.val*b.val) = 0 →
    (a.val = 1 ∧ b.val = 2) ∨ (a.val = 2 ∧ b.val = 1) := by decide

-- A finite rank-box model of the signed-transversal count difference:
-- if the counts differ by the same amount at every target and total degree
-- is equal, the difference vanishes (here the spatial subgroup has size 3).
theorem signedTransversal (a b c d e f k : Int)
    (h1 : a-d=k) (h2 : b-e=k) (h3 : c-f=k) (ht : a+b+c=d+e+f) : k=0 := by omega

#print axioms commonOppositeResidue
#print axioms twoUnitsThree
#print axioms twoUnitsFive
#print axioms axisGap105
#print axioms signedTransversal
end AxisPhaseClosure14
