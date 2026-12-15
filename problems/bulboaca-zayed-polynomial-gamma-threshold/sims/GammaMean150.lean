import Lean

/-! Algebraic proof components for sharp fixed-endpoint-mean extremizers.
    Integer powers are represented by their ordered values L <= v <= H;
    the paper supplies the elementary order facts and the analytic threshold step. -/
namespace GammaMean150

theorem secant_identity (lo hi x r L v H : Rat) :
    (hi-x)*(lo-r)*L+(x-lo)*(hi-r)*H-(hi-lo)*(x-r)*v =
      (hi-x)*(r-lo)*(v-L)+(x-lo)*(hi-r)*(H-v) := by
  grind

theorem secant (lo hi x r L v H : Rat)
    (hlx : lo <= x) (hxh : x <= hi) (hlr : lo <= r) (hrh : r <= hi)
    (hlv : L <= v) (hvh : v <= H) :
    (hi-lo)*(x-r)*v <= (hi-x)*(lo-r)*L+(x-lo)*(hi-r)*H := by
  have h1 : 0 <= (hi-x)*(r-lo)*(v-L) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg <;> grind
    · grind
  have h2 : 0 <= (x-lo)*(hi-r)*(H-v) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg <;> grind
    · grind
  have he := secant_identity lo hi x r L v H
  grind

theorem mixture_identity (w z NB MB NC MC d E : Rat) :
    (w*NB+z*d*E)*(w*MC+z*E) - (w*NC+z*d*E)*(w*MB+z*E) =
      w*w*(NB*MC-NC*MB)+w*z*E*(NB-NC-d*(MB-MC)) := by
  grind

theorem mixture_dominance (w z NB MB NC MC d E : Rat)
    (hw : 0 <= w) (hz : 0 <= z) (hE : 0 <= E)
    (h1 : NC*MB <= NB*MC) (h2 : d*(MB-MC) <= NB-NC) :
    (w*NC+z*d*E)*(w*MB+z*E) <= (w*NB+z*d*E)*(w*MC+z*E) := by
  have ha : 0 <= NB*MC-NC*MB := by grind
  have hb : 0 <= NB-NC-d*(MB-MC) := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg hw hw) ha
  have hq := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hw hz) hE) hb
  have hi := mixture_identity w z NB MB NC MC d E
  grind

-- B=(1+s^m)/2; C=(s+s^(m-1))/2; moments doubled throughout.
-- Let X=s^(m-1) >= 1, Y=s^m=s*X, m>=3.
theorem base_inner_cross2 (m s X : Rat) :
    m*(s*X)*(s+X) - (s+(m-1)*X)*(1+s*X) =
      s*(X*X-1)+(m-1)*X*(s*s-1) := by
  grind

theorem base_inner_dominance (m s X : Rat) (hm : 1 <= m)
    (hs : 1 <= s) (hX : 1 <= X) :
    (s+(m-1)*X)*(1+s*X) <= m*(s*X)*(s+X) := by
  have hs0 : 0 <= s := by grind
  have hX0 : 0 <= X := by grind
  have hm0 : 0 <= m-1 := by grind
  have hss : 1 <= s*s := by
    have h := Rat.mul_le_mul_of_nonneg_left hs hs0
    grind
  have hXX : 1 <= X*X := by
    have h := Rat.mul_le_mul_of_nonneg_left hX hX0
    grind
  have h1 : 0 <= s*(X*X-1) := Rat.mul_nonneg hs0 (by grind)
  have h2 : 0 <= (m-1)*X*(s*s-1) := Rat.mul_nonneg (Rat.mul_nonneg hm0 hX0) (by grind)
  have h := base_inner_cross2 m s X
  grind

theorem low_residual_identity (m s X : Rat) :
    m*(s*X)-(s+(m-1)*X)-(1+s*X-s-X) =
      (m-1)*X*(s-1)+(X-1) := by
  grind

theorem high_residual_identity (m s X : Rat) :
    m*(s*X)-(s+(m-1)*X)-(m-1)*(1+s*X-s-X) =
      s*(X-1)+(m-1)*(s-1) := by
  grind

theorem low_residual_nonneg (m s X : Rat) (hm : 1 <= m)
    (hs : 1 <= s) (hX : 1 <= X) :
    1+s*X-s-X <= m*(s*X)-(s+(m-1)*X) := by
  have h : 0 <= (m-1)*X*(s-1) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have hh := low_residual_identity m s X
  grind

theorem high_residual_nonneg (m s X : Rat) (hm : 1 <= m)
    (hs : 1 <= s) (hX : 1 <= X) :
    (m-1)*(1+s*X-s-X) <= m*(s*X)-(s+(m-1)*X) := by
  have h : 0 <= s*(X-1) := Rat.mul_nonneg (by grind) (by grind)
  have h' : 0 <= (m-1)*(s-1) := Rat.mul_nonneg (by grind) (by grind)
  have hh := high_residual_identity m s X
  grind

def mix (xs : List (Rat × Rat × Rat)) : Rat × Rat :=
  xs.foldr (fun p a => (p.1*p.2.1+a.1,p.1*p.2.2+a.2)) (0,0)

theorem mix_le (xs : List (Rat × Rat × Rat)) (r : Rat)
    (h : ∀ p ∈ xs, 0 <= p.1 ∧ p.2.1 <= r*p.2.2) :
    (mix xs).1 <= r*(mix xs).2 := by
  induction xs with
  | nil => simp [mix]
  | cons p xs ih =>
    have hp := h p (by simp)
    have hxs := ih (fun q hq => h q (by simp [hq]))
    have hh := Rat.mul_le_mul_of_nonneg_left hp.2 hp.1
    simp only [mix, List.foldr_cons] at *
    grind

#print axioms secant_identity
#print axioms secant
#print axioms mixture_identity
#print axioms mixture_dominance
#print axioms base_inner_cross2
#print axioms base_inner_dominance
#print axioms low_residual_identity
#print axioms high_residual_identity
#print axioms low_residual_nonneg
#print axioms high_residual_nonneg
#print axioms mix_le
end GammaMean150
