import Std

namespace FixedNNewtonian93

-- Algebraic and integer obligations in the fixed-n analytic argument.
-- These theorems do not formalize multivalence, harmonic analysis,
-- analytic Laurent expansions, or the real norm inequalities.

def A (u v : Rat) : Rat := u + (v-1)*(v-1)
def C (u v : Rat) : Rat := u + (v+1)*(v+1)

theorem stereographic_discriminant (u v : Rat) :
    A u v * C u v - 4*u = (u+v*v-1)*(u+v*v-1) := by
  unfold A C
  grind

theorem completed_square_numerator (a c x y : Rat)
    :
    a*a*x - 4*a*y + a*c = a*(a*x-4*y+c) := by
  grind

theorem radius_discriminant (u v : Rat) :
    (u-v*v) + v*v = u := by grind

theorem complex_safe_radius (Q : Rat) (hQ : 0 < Q) :
    (2*(1/5 : Rat)+(1/5 : Rat)*(1/5 : Rat))*Q < Q/2 := by grind

-- The Laurent supports are defined by the exponents permitted by
-- the inner/outer binomial expansions; their analytic derivation is separate.
def kernelSupport (b j : Int) : Prop := 0 <= j \/ j <= -b
def gradientSupport (b j : Int) : Prop := 1 <= j \/ j <= -b

theorem gradient_support_from_numerator (b q k : Int)
    (hq0 : 0 <= q) (hq2 : q <= 2) (hk : 0 <= k) :
    -(b+2)+q-k <= -b := by omega

theorem derivative_outside_support (q k : Int) (hq : 1 <= q) (hk : 0 <= k) :
    1 <= q+k := by omega

theorem gradient_zero_excluded (b j : Int) (hb : 1 <= b)
    (hj : gradientSupport b j) : Not (j = 0) := by
  unfold gradientSupport at hj
  rcases hj with h | h <;> omega

theorem unique_hardy_resonance (b j : Int)
    (ha : 0 < -j) (ha' : -j < b+1)
    (hj : kernelSupport b j) : j = -b := by
  unfold kernelSupport at hj
  rcases hj with h | h <;> omega

theorem nonresonant_gap (b j : Int) (hb : 1 <= b)
    (hj : kernelSupport b j) (hne : Not (j = -b)) :
    1 <= j+b \/ j+b <= -1 := by
  unfold kernelSupport at hj
  rcases hj with h | h <;> omega

theorem bad_scale_diameter (k l a : Int)
    (hk1 : a-4 <= k) (hk2 : k <= a+4)
    (hl1 : a-4 <= l) (hl2 : l <= a+4) :
    k-l <= 8 := by omega

theorem shell_overlap_diameter (k l a : Int)
    (hk1 : a-2 <= k) (hk2 : k <= a+2)
    (hl1 : a-2 <= l) (hl2 : l <= a+2) :
    k-l <= 4 := by omega

theorem interior_run_separation (a c k : Int)
    (ha : a+4 <= k) (hc : k <= c-4) :
    k-2 >= a+2 /\ k+2 <= c-2 := by omega

theorem hardy_spectral_scale (m a s : Rat) (ha' : a < m) :
    0 < m-a /\ (a+s)-s = a := by grind

theorem bmo_spectral_scale (m M s : Rat) (hm : 1 < m)
    (hM : s < 2*M) : 0 < m-1 /\ 0 < 1+2*M-s := by grind

theorem sharp_blowup_exponent (ip s m : Rat) :
    ip-(ip+s/m) = -(s/m) := by grind

#print axioms stereographic_discriminant
#print axioms completed_square_numerator
#print axioms radius_discriminant
#print axioms complex_safe_radius
#print axioms gradient_support_from_numerator
#print axioms derivative_outside_support
#print axioms gradient_zero_excluded
#print axioms unique_hardy_resonance
#print axioms nonresonant_gap
#print axioms bad_scale_diameter
#print axioms shell_overlap_diameter
#print axioms interior_run_separation
#print axioms hardy_spectral_scale
#print axioms bmo_spectral_scale
#print axioms sharp_blowup_exponent

end FixedNNewtonian93
