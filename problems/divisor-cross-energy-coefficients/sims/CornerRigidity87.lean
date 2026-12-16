import Std
namespace CornerRigidity87

-- At full-corner mass saturation all nonempty block-even characters
-- have common mean a. A single mixed block makes deficits additive.
theorem two_even_sets (a x y : Rat)
    (ha : a < 1) (hx : 1-x=a) (hy : 1-y=a)
    (hxy : 1-x-y=a) : False := by grind

-- Four copies in one block give twice the deficit of a pair.
theorem four_copies (a x : Rat)
    (ha : a < 1) (hp : 1-x=a) (h4 : 1-2*x=a) : False := by grind

-- At degree 3 the only permitted sign configurations are all plus
-- or exactly one minus. The pair correlation a=1/5 then forces the
-- nonnegative full-block coefficient to be negative.
theorem cubic (p a c : Rat) (ha : a=1/5)
    (hp : 1-4*p/3=a) (hc : c=1-2*p) (hn : 0<=c) : False := by
  have he : 5*c = -1 := by grind
  have hnon := Rat.mul_nonneg (show (0:Rat)<=5 by decide) hn
  grind

-- Full-corner mass identities after clearing denominators.
theorem full_corner_fourier (T S E a : Rat)
    (hT : 0<T) (hS : S=E) (hE : (T+1)*E=2*T)
    (ha : 2*T*a=S) : (T+1)*a=1 := by
  have h : T * (2 * ((T+1)*a - 1)) = 0 := by grind
  have hT' : T != 0 := by grind
  grind

-- If a partially selected coordinate locks, f is stable and E<=C;
-- equality in the sign-mass bound is impossible for T>C.
theorem partial_lock_strict (T C E : Rat)
    (hC : 0<C) (hTC : C<T) (hE : E<=C)
    (heq : (C+T)*E=2*C*T) : False := by
  have hct : 0 < C+T := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hE (Rat.le_of_lt hct)
  have hgap := Rat.mul_pos hC (show 0<T-C by grind)
  grind

#print axioms two_even_sets
#print axioms four_copies
#print axioms cubic
#print axioms full_corner_fourier
#print axioms partial_lock_strict
end CornerRigidity87
