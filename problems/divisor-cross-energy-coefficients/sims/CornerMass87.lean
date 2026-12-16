import Std
namespace CornerMass87

-- All masses below are unnormalized by a common positive constant.
-- S is the diagonal sign average of A, D the signed B average.
-- L is the bad-character mass on the entire polarized cube.
theorem mass_budget (S D E L : Rat)
    (hDE : E ≤ D) (hSD : D ≤ S) (hL : S-D/2 ≤ L) :
    E/2 ≤ L := by grind

theorem mass_equality (S D E L : Rat)
    (hDE : E ≤ D) (hSD : D ≤ S) (hL : S-D/2 ≤ L)
    (heq : L=E/2) : S=E ∧ D=E ∧ L=S-D/2 := by grind

theorem two_excess_bound (E L : Rat)
    (hL : E/2 ≤ L) (h : L=4*(1-E/2)) : E ≤ 8/5 := by grind
theorem one_excess_bound (E L : Rat)
    (hL : E/2 ≤ L) (h : L=2*(1-E/2)) : E ≤ 4/3 := by grind
theorem no_excess_bound (E L : Rat)
    (hL : E/2 ≤ L) (h : L=1-E/2) : E ≤ 1 := by grind

theorem central_bound (x s d : Rat) (hxd : x ≤ d) (hds : d ≤ s)
    (h : s-d/2 ≤ 1-x/2) : x ≤ 1 := by grind

theorem central_equality (x s d : Rat) (hxd : x ≤ d) (hds : d ≤ s)
    (h : s-d/2 ≤ 1-x/2) (hx : x=1) : s=1 ∧ d=1 := by grind

theorem flip_zero (v v' : Rat) (h : v=v') (hb : v'=0) : v=0 := by grind

theorem factored_bound (E C B0 : Rat) (hb : 0 ≤ B0)
    (h1 : B0+E ≤ 1+C) (h2 : E-B0 ≤ 2*(1-C)) : E ≤ 4/3 := by grind

#print axioms mass_budget
#print axioms mass_equality
#print axioms two_excess_bound
#print axioms one_excess_bound
#print axioms no_excess_bound
#print axioms central_bound
#print axioms central_equality
#print axioms flip_zero
#print axioms factored_bound
end CornerMass87
