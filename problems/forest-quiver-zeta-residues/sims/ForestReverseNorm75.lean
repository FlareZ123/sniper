import Std

namespace ForestReverseNorm75

-- The fine-face bounds given the exact five/six-block saturation data.
-- z is suffix mass in zero blocks, e is the number of positive endpoint
-- blocks, i is the number of positive interior blocks. The latter is
-- necessarily zero when all stripped masses are 121.
theorem all121_six (A z e : Int)
    (hz : 0 ≤ z) (hzmax : z ≤ 121) (he : e ≤ 2)
    (hzero : 0 < z → e ≤ 1) (hm : A ≤ z+121*e) : A ≤ 242 := by
  by_cases h : z = 0
  · omega
  · have := hzero (by omega)
    omega

theorem all121_five (A z e : Int)
    (hz : 0 ≤ z) (hzmax : z ≤ 242) (he : e ≤ 2)
    (hzero : 0 < z → e ≤ 1) (hm : A ≤ z+121*e) : A ≤ 363 := by
  by_cases h : z = 0
  · omega
  · have := hzero (by omega)
    omega

-- A unique 242-mass block may be at an endpoint or in the interior.
-- Write e for the endpoint count, i for the interior count, b for the
-- extra 121 charge on the unique doubled block. Each interior block
-- must be that doubled block, so i ≤ b ≤ 1.
theorem one242_five (A z e i b : Int)
    (hz : 0 ≤ z) (hzmax : z ≤ 121) (he : e ≤ 2)
    (hi : i ≤ b) (hb : b ≤ 1)
    (hzero : 0 < z → e ≤ 1)
    (hm : A ≤ z+121*(e+i+b)) : A ≤ 484 := by
  by_cases h : z = 0
  · omega
  · have := hzero (by omega)
    omega

theorem max_leaf_five (A blockMass : Int)
    (hcontains : A ≤ blockMass) (hm : blockMass ≤ 242) : A ≤ 242 := by omega

theorem two_tied_suffix_bound (A : Int)
    (h : 2*A ≤ 726) : A ≤ 363 := by omega

-- A unique or orbit residue sees only units at all other orders.
-- These are the bounds for every factor exponent in the fork formula.
theorem exponent_window (A w s : Int)
    (hA : 2 ≤ A) (hA' : A ≤ 484) (hw : 1 ≤ w) (hw' : w ≤ 121)
    (hs : 1 ≤ s) (hs' : s < A) :
    0 < s+w ∧ s+w < 3630+A ∧
    0 < 1089-s ∧ 1089-s < 3630+A ∧
    0 < A ∧ A < 3630+A ∧
    0 < A+1089+w ∧ A+1089+w < 3630+A ∧
    0 < 1089+w ∧ 1089+w < 3630+A := by omega

-- Algebraic factorization in a generic commutative ring is the six-term
-- two-reverse-edge congruence, after X^1089=2. Here C=X^A,
-- U=X^(s1+w), V=X^(s2+w), y=X^w.
theorem three_fork_cross {R : Type} [Lean.Grind.CommRing R] (C U V y : R) :
    (2*C*y-1)*(U-1)*(V-1) - (C-1)*(U-2*y)*(V-2*y)
      = (2*y-1)*(C*U*V-U-V-2*C*y+2*y+1) := by grind

-- Rearrangement used by the scalar lookup (when h=1).
theorem three_fork_linear {R : Type} [Lean.Grind.CommRing R] (C U V y : R) :
    C*U*V-U-V-2*C*y+2*y+1 =
      (C*U-1)*V-(U+2*(C-1)*y-1) := by grind

end ForestReverseNorm75

#print axioms ForestReverseNorm75.all121_six
#print axioms ForestReverseNorm75.all121_five
#print axioms ForestReverseNorm75.one242_five
#print axioms ForestReverseNorm75.max_leaf_five
#print axioms ForestReverseNorm75.two_tied_suffix_bound
#print axioms ForestReverseNorm75.exponent_window
#print axioms ForestReverseNorm75.three_fork_cross
#print axioms ForestReverseNorm75.three_fork_linear
