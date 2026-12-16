import Lean
import Std

namespace AffineProductFrustum105

-- Algebra behind the second derivative of the positive harmonic mean
-- W=(sum c_i/r_i)^(-1).  Use weights c_i/r_i and ratios r_i'/r_i.
def S0 : List (Rat × Rat) → Rat
  | [] => 0
  | (w,_)::xs => w + S0 xs
def S1 : List (Rat × Rat) → Rat
  | [] => 0
  | (w,a)::xs => w*a + S1 xs
def S2 : List (Rat × Rat) → Rat
  | [] => 0
  | (w,a)::xs => w*a*a + S2 xs
def spread (a : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | (w,b)::xs => w*(a-b)*(a-b) + spread a xs

theorem spread_identity (a : Rat) (xs : List (Rat × Rat)) :
    spread a xs = S2 xs - 2*a*S1 xs + a*a*S0 xs := by
  induction xs with
  | nil => simp [spread,S0,S1,S2] <;> grind
  | cons p xs ih =>
    rcases p with ⟨w,b⟩
    simp only [spread,S0,S1,S2]
    grind

theorem spread_nonnegative (a : Rat) (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 0 ≤ p.1) : 0 ≤ spread a xs := by
  induction xs with
  | nil => simp [spread]
  | cons p xs ih =>
    rcases p with ⟨w,b⟩
    have hw : 0 ≤ w := h _ (List.mem_cons_self)
    have ht : ∀ p ∈ xs, 0 ≤ p.1 := by
      intro p hp
      exact h p (List.mem_cons_of_mem _ hp)
    have hs := ih ht
    have hb : 0 ≤ (a-b)*(a-b) := by
      by_cases hh : 0 ≤ a-b
      · exact Rat.mul_nonneg hh hh
      · have hh' : 0 ≤ -(a-b) := by grind
        have hp := Rat.mul_nonneg hh' hh'
        grind
    have hp := Rat.mul_nonneg hw hb
    simp only [spread]
    grind

theorem harmonic_mean_variance (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 0 ≤ p.1) : 0 ≤ S0 xs*S2 xs-S1 xs*S1 xs := by
  induction xs with
  | nil => simp [S0,S1,S2] <;> grind
  | cons p xs ih =>
    rcases p with ⟨w,a⟩
    have hw : 0 ≤ w := h _ (List.mem_cons_self)
    have ht : ∀ p ∈ xs, 0 ≤ p.1 := by
      intro p hp
      exact h p (List.mem_cons_of_mem _ hp)
    have hgap := ih ht
    have hs := Rat.mul_nonneg hw (spread_nonnegative a xs ht)
    have hi := spread_identity a xs
    rw [hi] at hs
    simp only [S0,S1,S2]
    have heq : (w + S0 xs) * (w * a * a + S2 xs) - (w * a + S1 xs) * (w * a + S1 xs) = (S0 xs*S2 xs-S1 xs*S1 xs) + w*(S2 xs - 2*a*S1 xs + a*a*S0 xs) := by grind
    rw [heq]
    grind

-- At an interior root both tail masses and first moments match, after
-- translating the first moment from (x-t) to x.
theorem tail_moment_match (a0 a1 b0 b1 lam t : Rat)
    (h0 : a0=lam*b0) (h1 : a1=lam*b1) :
    a1+t*a0=lam*(b1+t*b0) := by grind

theorem affine_cap_remainder (m p q lam : Rat)
    (h : lam*q ≤ m) (hm : m ≤ lam*(p+q)) :
    0 ≤ m-lam*q ∧ m-lam*q ≤ lam*p := by grind

theorem affine_moment_match (m q1 b0 b1 lam a : Rat)
    (h : q1=lam*b1) :
    q1+a*m = lam*(b1+a*b0)+a*(m-lam*b0) := by grind

-- Comparison of the affine endpoint ratio against the constant ratio,
-- after clearing all positive denominators.
theorem centroid_ratio_cross (m p u v a : Rat) :
    (u-a*m)*p-m*(v-a*p)=u*p-m*v := by grind

-- A nonhomothetic 3D example: radii 5x/12 and 1+3x/4, 0<=x<=1.
-- All scalar measures use the common normalization by 4.
def A0 (t : Rat) := -5*(t-1)*(t*t+3*t+3)/48
def B0 (t : Rat) := -(32*t*t+52*t-119)/48
def A1 (t : Rat) := 5*(t-1)*(t-1)*(3*t*t+14*t+25)/576
def B1 (t : Rat) := (t-1)*(32*t*t+110*t-247)/144
def quartic (t : Rat) := 32*t*t*t*t+220*t*t*t-455*t*t-1278*t+11

theorem example_determinant (t : Rat) :
    27648*(A1 t*B0 t-A0 t*B1 t) = 5*(t-1)*(t-1)*quartic t := by
  unfold A0 B0 A1 B1 quartic
  grind

theorem example_centroid_strict : 0 < A1 0*B0 0-A0 0*B1 0 := by simp only [A0,A1,B0,B1]; grind

theorem example_bracket : 0 < quartic (8/1000) ∧ quartic (9/1000) < 0 := by unfold quartic; grind

theorem example_affine_gap : 15/119 < (125/988 : Rat) := by grind

#print axioms spread_identity
#print axioms spread_nonnegative
#print axioms harmonic_mean_variance
#print axioms tail_moment_match
#print axioms affine_cap_remainder
#print axioms affine_moment_match
#print axioms centroid_ratio_cross
#print axioms example_determinant
#print axioms example_centroid_strict
#print axioms example_bracket
#print axioms example_affine_gap

end AffineProductFrustum105
