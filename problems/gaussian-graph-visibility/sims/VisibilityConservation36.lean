import Std

namespace VisibilityConservation36

-- The actual ray condition uses equality, not a local-facing restriction.
def ShadowWithin {T V : Type} [LT T] (f : T -> V) (x endpoint : T) : Prop :=
  Exists fun y => x < y /\ y < endpoint /\ f y = f x

-- At most one visible preimage of a projected level; the order hypothesis
-- is explicit and applies to any linearly ordered domain.
theorem visible_preimage_unique {T V : Type} [LT T] (f : T -> V)
    (x y endpoint : T)
    (hx : x < endpoint) (hy : y < endpoint)
    (hTotal : x = y \/ x < y \/ y < x)
    (hEq : f x = f y)
    (hVisX : Not (ShadowWithin f x endpoint))
    (hVisY : Not (ShadowWithin f y endpoint)) : x = y := by
  rcases hTotal with h | h | h
  · exact h
  · exact False.elim (hVisX ⟨y, h, hy, hEq.symm⟩)
  · exact False.elim (hVisY ⟨x, h, hx, hEq⟩)

-- A rightmost preimage is visible, including the strict-open-endpoint rule.
theorem rightmost_preimage_visible {T V : Type} [LT T] (f : T -> V)
    (x endpoint : T)
    (hMax : forall y, x < y -> y < endpoint -> Not (f y = f x)) :
    Not (ShadowWithin f x endpoint) := by
  intro h
  rcases h with ⟨y, hxy, hye, he⟩
  exact hMax y hxy hye he

-- The crossing assumption is the real intermediate-value theorem on the
-- chosen future segment. This is a logical certificate, not an IVT proof.
theorem strict_crossing_shadow {T V : Type} [LT T] [LT V] (f : T -> V)
    (x u v endpoint : T)
    (hu : x < u) (hv : v < endpoint)
    (hCross : x < u -> v < endpoint -> f x < f u -> f v < f x ->
       Exists fun y => x < y /\ y < endpoint /\ f y = f x)
    (hUp : f x < f u) (hDown : f v < f x) : ShadowWithin f x endpoint := by
  exact hCross hu hv hUp hDown

-- p = E[(a-S)_+ | I], n = E[(S-a)_+ | I], v = visible projected
-- mass. Stationary zero mean and projection conservation give p-n=a=v.
theorem shadow_projection_balance (p n v a : Rat)
    (hMean : p - n = a) (hVisible : v = a) : p - v = n := by
  have h : p = a + n := by
    rw [← hMean, Rat.sub_add_cancel]
  rw [hVisible, h, Rat.add_comm a n, Rat.add_sub_cancel]

-- Exact Cauchy identity behind |a-s| <= sqrt(1+a^2)*sqrt(1+s^2).
-- Integer polynomial normalization suffices to check this ring identity.
theorem projection_cauchy_identity (a s : Int) :
    (1 + a*a)*(1 + s*s) - (a-s)*(a-s) = (1+a*s)*(1+a*s) := by
  grind

-- After Cauchy-Schwarz, mu^2 <= loss*cross and cross <= denSq, with
-- loss >= 0. Division by the positive denSq gives the universal loss bound.
theorem unconditional_loss_bound (mu loss cross denSq : Rat)
    (hd : 0 < denSq) (hl : 0 <= loss) (hc : cross <= denSq)
    (hCS : mu*mu <= loss*cross) : mu*mu / denSq <= loss := by
  have h : mu*mu <= loss*denSq :=
    Rat.le_trans hCS (Rat.mul_le_mul_of_nonneg_left hc hl)
  apply Rat.le_of_mul_le_mul_right _ hd
  rwa [Rat.div_mul_cancel (Rat.ne_of_lt hd).symm]

-- Threshold optimizer for the projected-mass linear program. If r <= c,
-- choosing p*=1 gives (r-c)*(p-p*)=(c-r)*(1-p)>=0. If r >= c, choosing
-- p*=0 gives (r-c)*p>=0. Integrating cancels the c term at equal mass.
theorem threshold_min_low (r c p : Rat) (hr : r <= c) (hp : p <= 1) :
    0 <= (c-r)*(1-p) := by
  exact Rat.mul_nonneg (by exact (Rat.le_iff_sub_nonneg _ _).mp hr) (by exact (Rat.le_iff_sub_nonneg _ _).mp hp)

theorem threshold_min_high (r c p : Rat) (hr : c <= r) (hp : 0 <= p) :
    0 <= (r-c)*p := by
  exact Rat.mul_nonneg (by exact (Rat.le_iff_sub_nonneg _ _).mp hr) hp

-- For the maximum, choose the complementary threshold. These are the
-- corresponding nonnegative pointwise optimality differences.
theorem threshold_max_low (r c p : Rat) (hr : r <= c) (hp : 0 <= p) :
    0 <= (c-r)*p := by
  exact Rat.mul_nonneg (by exact (Rat.le_iff_sub_nonneg _ _).mp hr) hp

theorem threshold_max_high (r c p : Rat) (hr : c <= r) (hp : p <= 1) :
    0 <= (r-c)*(1-p) := by
  exact Rat.mul_nonneg (by exact (Rat.le_iff_sub_nonneg _ _).mp hr) (by exact (Rat.le_iff_sub_nonneg _ _).mp hp)

#print axioms visible_preimage_unique
#print axioms rightmost_preimage_visible
#print axioms strict_crossing_shadow
#print axioms shadow_projection_balance
#print axioms projection_cauchy_identity
#print axioms unconditional_loss_bound
#print axioms threshold_min_low
#print axioms threshold_min_high
#print axioms threshold_max_low
#print axioms threshold_max_high

end VisibilityConservation36
