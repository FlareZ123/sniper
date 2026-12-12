import Std
namespace NonrecordSaddle64

-- A finite weighted Cauchy-Schwarz proof with rational weights and values.
def mass : List (Rat × Rat) → Rat
  | [] => 0
  | x :: xs => x.1 + mass xs

def first : List (Rat × Rat) → Rat
  | [] => 0
  | x :: xs => x.1*x.2 + first xs

def second : List (Rat × Rat) → Rat
  | [] => 0
  | x :: xs => x.1*x.2*x.2 + second xs

def NonnegWeights (xs : List (Rat × Rat)) : Prop := ∀ p ∈ xs, 0 <= p.1

theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 <= -x := by grind
    have h := Rat.mul_nonneg hn hn
    grind

theorem shifted_moment_nonneg (xs : List (Rat × Rat)) (b : Rat)
    (h : NonnegWeights xs) :
    0 <= second xs - 2*b*first xs + b*b*mass xs := by
  induction xs with
  | nil => simp only [mass, first, second]; grind
  | cons x xs ih =>
    have hx : 0 <= x.1 := h x (by simp)
    have ht : NonnegWeights xs := fun p hp => h p (List.mem_cons_of_mem _ hp)
    have h0 := ih ht
    have h1 := Rat.mul_nonneg hx (sq_nonneg (x.2-b))
    simp only [mass, first, second]
    grind

theorem weighted_cauchy (xs : List (Rat × Rat)) (h : NonnegWeights xs) :
    first xs * first xs <= mass xs * second xs := by
  induction xs with
  | nil => simp only [mass, first, second]; grind
  | cons x xs ih =>
    have hx : 0 <= x.1 := h x (by simp)
    have ht : NonnegWeights xs := fun p hp => h p (List.mem_cons_of_mem _ hp)
    have hi := ih ht
    have hs := shifted_moment_nonneg xs x.2 ht
    have hp := Rat.mul_nonneg hx hs
    simp only [mass, first, second]
    grind

-- Numerator bounds for the H and I logarithmic derivatives.
theorem head_weight_bound (a : Rat) : 2*a <= 1+a*a := by
  have h := sq_nonneg (a-1)
  grind

theorem H_derivative_bound (a : Rat) :
    -(1+a*a) <= a*a-1 ∧ a*a-1 <= 1+a*a := by
  have h := sq_nonneg a
  grind

theorem I_derivative_numerator (a : Rat) :
    2*a*(3*a*a-1) + 2*a*(1+a*a) = 8*a*a*a := by grind

theorem I_derivative_bound (a : Rat) :
    8*a*a*a <= 4*a*a*(1+a*a) := by
  have h := head_weight_bound a
  have h0 := sq_nonneg a
  have h1 := Rat.mul_nonneg (show 0 <= 4*a*a by
    have hx := Rat.mul_nonneg (show (0:Rat) <= 4 by decide) h0
    grind) (show 0 <= 1+a*a-2*a by grind)
  grind

-- The real part of (H+iI)(1-i*sigma*eps)^2 is positive on the contour.
theorem contour_curvature (H I eps sig : Rat) (hH : 0 <= H)
    (he : 0 < eps) (he1 : eps < 1) (hs : 0 < sig*I) :
    0 < H*(1-eps*eps) + 2*eps*(sig*I) := by
  have h1 := Rat.mul_pos (show 0 < 1-eps by grind) (show 0 < 1+eps by grind)
  have h2 := Rat.mul_nonneg hH (show 0 <= 1-eps*eps by grind)
  have h3 := Rat.mul_pos (show 0 < 2*eps by grind) hs
  grind

-- Pair transfer: the l-dependent correction does not change the slope.
theorem bracket_difference (m l : Rat) :
    (m+l+1)*(m+l+2)-(m+1)*(m+2) = l*(2*m+3+l) := by grind

theorem dominant_offset (d eta : Rat) (he : eta = d+1/2) :
    1-eta+d=1/2 := by grind

theorem dominant_turn (b d eta : Rat) (hb : b ≠ 0)
    (hlo : d < eta) (hhi : eta < d+1) :
    0 < (-(b*(1-eta+d)))*(-b) ∧
    0 < (b-b*(1-eta+d))*b := by
  have hb2 : 0 < b*b := by
    by_cases hp : 0 < b
    · exact Rat.mul_pos hp hp
    · have hn : 0 < -b := by grind
      have hx := Rat.mul_pos hn hn
      grind
  have h1 := Rat.mul_pos hb2 (show 0 < 1-eta+d by grind)
  have h2 := Rat.mul_pos hb2 (show 0 < eta-d by grind)
  grind

#print axioms sq_nonneg
#print axioms shifted_moment_nonneg
#print axioms weighted_cauchy
#print axioms head_weight_bound
#print axioms H_derivative_bound
#print axioms I_derivative_numerator
#print axioms I_derivative_bound
#print axioms contour_curvature
#print axioms bracket_difference
#print axioms dominant_offset
#print axioms dominant_turn
end NonrecordSaddle64
