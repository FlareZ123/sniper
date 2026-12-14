import Std

/-!
Scalar obligations for the strengthened short-zero-free interpolation theorem.
Edmonds' finite matroid base packing theorem and the group-algebra
interpolation argument remain mathematical/prose dependencies.
-/
namespace InterpolationCap137

theorem rank_zero (p : Nat) (hp : 5 <= p) :
    3 * (p - 2) <= 5 * p - 9 := by omega

theorem rank_one (p : Nat) (hp : 5 <= p) :
    2 * (p - 2) <= (5 * p - 9) - (p - 1) := by omega

theorem rank_two (p : Nat) (hp : 5 <= p) :
    p - 2 <= (5 * p - 9) - ((5 * p - 4) / 2) := by omega

theorem rank_three_residual (p : Nat) (hp : 5 <= p) :
    (5 * p - 4) / 2 < 5 * p - 9 := by omega

theorem two_lines_short (p : Nat) (hp : 5 <= p) :
    2 * ((5 * p - 4) / 2) < 5 * p - 3 := by omega

#print axioms rank_zero
#print axioms rank_one
#print axioms rank_two
#print axioms rank_three_residual
#print axioms two_lines_short
end InterpolationCap137
