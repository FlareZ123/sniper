import Std

namespace WeightedContinuant108

-- A weighted recurrence has known integer off-diagonal products h.
-- Large diagonal symbols guarantee ceiling recovery at each step.
theorem ratioStep (a h p q : Int) (ha : 10 ≤ a) (hh : 1 ≤ h ∧ h ≤ 4)
    (hp : 0 < p) (hq : 0 ≤ q) (hgap : 4*q < p) :
    0 < a*p-h*q ∧ 4*p < a*p-h*q ∧
      (a*p-h*q-1)/p = a-1 := by
  have hnon := Int.mul_nonneg (by omega : 0 ≤ h) hq
  have hprod := Int.mul_le_mul_of_nonneg_right hh.2 hq
  have ha' := Int.mul_le_mul_of_nonneg_right ha (by omega : 0 ≤ p)
  constructor
  · omega
  constructor
  · omega
  have he : p-h*q-1+p*(a-1)=a*p-h*q-1 ∧
      0 ≤ p-h*q-1 ∧ p-h*q-1 < p := by
    constructor
    · grind
    · omega
  exact ((Int.ediv_emod_unique hp).2 he).1

-- The three-copy last connection matrix sends (A+B-2C) to zero,
-- while B-A receives the two-unit final difference.
theorem lastModes (a b c u v : Rat) :
    2*b-2*a=2*(b-a) ∧
    2*u+2*v-2*(u+v)=0 ∧
    (2*b+c)-(2*a+c)=2*(b-a) := by grind

-- Algebraic elimination for nonuniform group sizes.  This is the
-- continuant endpoint identity for every length and every rational solution.
theorem eliminate (m : Nat) (w p s : Nat → Int) (x R : Nat → Rat) (c : Rat)
    (hp0 : p 0=1) (hp1 : p 1=w 1)
    (hp : ∀ i, p (i+2)=w (i+2)*p (i+1)-s (i+1)*s (i+2)*p i)
    (hx1 : (w 1 : Rat)*x 1+(s 2 : Rat)*x 2=c)
    (hx : ∀ i, i+2 ≤ m → (s (i+1):Rat)*x (i+1)+(w (i+2):Rat)*x (i+2)+(s (i+3):Rat)*x (i+3)=0)
    (hr0 : R 0=c) (hr : ∀ i, R (i+1)=-(s (i+1):Rat)*R i)
    (n : Nat) (hn : n+1 ≤ m) :
    (p (n+1):Rat)*x (n+1)+(s (n+2):Rat)*(p n:Rat)*x (n+2)=R n := by
  induction n with
  | zero => simpa [hp0,hp1,hr0] using hx1
  | succ n ih =>
    have hprev := ih (by omega)
    have hrow := hx n (by omega)
    have hrec : (p (n+2):Rat)=(w (n+2):Rat)*(p (n+1):Rat)-(s (n+1):Rat)*(s (n+2):Rat)*(p n:Rat) := by
      rw [hp, Rat.intCast_sub,Rat.intCast_mul,Rat.intCast_mul,Rat.intCast_mul]
    rw [hr]
    simp only [Nat.add_assoc] at *
    grind

-- Positive gauge: the side-minimum sum is bounded below using normalized
-- degree and overlap bounds, independent of all graph dimensions.
theorem positiveGauge (a b d lo hi : Rat)
    (h1 : a ≤ 4/9+b/5) (h2 : b ≤ 4/9+a/5)
    (hm : lo + hi ≥ 2/3) (hd : hi-d ≤ b) : lo+d ≥ 1/9 := by grind

#print axioms ratioStep
#print axioms lastModes
#print axioms eliminate
#print axioms positiveGauge
end WeightedContinuant108
