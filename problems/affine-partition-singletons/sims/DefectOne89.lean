import Std

namespace DefectOne89

-- The total quotient-plane excess, from the plane and direction incidence sums.
theorem quotient_budget (m t sumB sumP w : Nat)
    (hb : sumB = 17 + m + t) (hp : sumP = 276 + 17*m)
    (hw : sumP + w = 17*sumB) : w = 13 + 17*t := by omega

theorem defect_arc (m h t : Nat) (heq : 18 + h = 17 + m + t) :
    h + 1 = m + t := by omega

-- In the nondegenerate conic branch, the multiplicity divides its group order.
theorem conic_options : ∀ m : Fin 19, 5 ≤ m.val →
    (m.val ∣ 16 ∨ m.val = 17 ∨ m.val ∣ 18) →
    m.val = 6 ∨ m.val = 8 ∨ m.val = 9 ∨ m.val = 16 ∨ m.val = 17 ∨ m.val = 18 := by decide

-- The three full-conic uncovered-point counts and available cover budgets.
theorem parabola_cover_impossible : 17*17 - (17*17 - 17*16/2) > 9*(30-17) := by decide

theorem hyperbola_cover_impossible : 17*17 - (16*17 - (16*15/2 - 8)) > 9*(30-16) := by decide

theorem ellipse_cover_impossible : 17*17 - (18*17 - (18*17/2 - 9)) > 9*(30-18) := by decide

#print axioms quotient_budget
#print axioms defect_arc
#print axioms conic_options
#print axioms parabola_cover_impossible
#print axioms hyperbola_cover_impossible
#print axioms ellipse_cover_impossible
end DefectOne89
