import Std

namespace Agent107Cubic
open Lean.Grind
open Std

section RingIdentities
variable {F : Type} [CommRing F]

/-- The reversed third Jensen polynomial becomes a depressed cubic. -/
theorem centered_cubic (B C D y : F) :
    (y-B)^3 + 3*B*(y-B)^2 + 3*C*(y-B)+D =
      y^3 - 3*(B^2-C)*y + (2*B^3-3*B*C+D) := by
  grind

/-- The cubic discriminant is a product of squared differences. The moments
    are encoded by 3B = -sum roots, 3C = sum pair products, D = -product. -/
theorem discriminant_roots (B C D x y z : F)
    (h1 : x+y+z = -3*B) (h2 : x*y+x*z+y*z = 3*C)
    (h3 : x*y*z = -D) :
    (x-y)^2*(x-z)^2*(y-z)^2 =
      27*(4*(B^2-C)^3 - (2*B^3-3*B*C+D)^2) := by
  have h : (x-y)^2*(x-z)^2*(y-z)^2 =
      (x+y+z)^2*(x*y+x*z+y*z)^2 - 4*(x*y+x*z+y*z)^3 -
      4*(x+y+z)^3*(x*y*z) - 27*(x*y*z)^2 +
      18*(x+y+z)*(x*y+x*z+y*z)*(x*y*z) := by grind
  rw [h, h1, h2, h3]
  grind

/-- First three exponential coefficients of exp(sigma*t-s*t^2/2)*(1+u*t). -/
theorem gaussian_jet (sigma s u : F) :
    (sigma+u)^2 - (sigma^2-s+2*u*sigma) = s+u^2 ∧
    2*(sigma+u)^3 - 3*(sigma+u)*(sigma^2-s+2*u*sigma) +
      (sigma^3-3*s*sigma+3*u*(sigma^2-s)) = 2*u^3 := by
  constructor <;> grind

/-- Exact, division-free identities controlling the second infinitesimal scale
    when the residue of the first-kind EGF has only one positive node. -/
theorem rank_one_scale (u delta C : F)
    (h : 2*u^3 = 2-3*delta+C*delta^2) :
    2*(1-u)*(1+u+u^2) = delta*(3-C*delta) ∧
      3*(1-delta-u^2) = 3*(1-u)^2-2*(1-u)^3-C*delta^2 := by
  constructor <;> grind

/-- No limit or Taylor approximation is needed for the rank-one identities. -/
theorem rank_one_scale_ratios (u delta C q v : F)
    (h : 2*u^3 = 2-3*delta+C*delta^2)
    (hq : delta = q*(1-u)) (hv : 1-delta-u^2 = v*(1-u)^2) :
    (1-u)*(2*(1+u+u^2)-q*(3-C*delta)) = 0 ∧
    (1-u)^2*(3*v-3+2*(1-u)+C*q^2) = 0 := by
  have hsc := rank_one_scale u delta C h
  constructor <;> grind

/-- Two-group power-sum identity used in the real cubic minimizer formula. -/
theorem two_group_ratio (m t x P Q : F)
    (hP : P = (m+t^2)*x^2) (hQ : Q = (m+t^3)*x^3) :
    P^3*(m+t^3)^2 = Q^2*(m+t^2)^3 := by
  rw [hP,hQ]
  grind

end RingIdentities

section OrderedField
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

/-- The cubic discriminant condition makes the Gaussian variance nonnegative. -/
theorem variance_slack (P u : F) (hP : 0 ≤ P) (h : u^6 ≤ P^3) :
    0 ≤ P-u^2 := by
  have hsq : 0 ≤ u^2 := OrderedRing.sq_nonneg
  apply Classical.byContradiction
  intro hn
  have hlt : P < u^2 := by grind
  have hp : 0 < u^2 := Std.lt_of_le_of_lt hP hlt
  have h1 : P*P ≤ u^2*P := OrderedRing.mul_le_mul_of_nonneg_right (Std.le_of_lt hlt) hP
  have h2 : u^2*P < u^2*u^2 := OrderedRing.mul_lt_mul_of_pos_left hlt hp
  have h3 : P*P < u^2*u^2 := Std.lt_of_le_of_lt h1 h2
  have h4 : P*P*P ≤ P*P*u^2 :=
    OrderedRing.mul_le_mul_of_nonneg_left (Std.le_of_lt hlt) (OrderedRing.mul_nonneg hP hP)
  have h5 : P*P*u^2 < u^2*u^2*u^2 := OrderedRing.mul_lt_mul_of_pos_right h3 hp
  have : P*P*P < u^2*u^2*u^2 := Std.lt_of_le_of_lt h4 h5
  grind

/-- Squared differences certify the necessary real-rooted cubic inequality. -/
theorem cubic_discriminant_nonnegative (B C D x y z : F)
    (h1 : x+y+z = -3*B) (h2 : x*y+x*z+y*z = 3*C)
    (h3 : x*y*z = -D) :
    (2*B^3-3*B*C+D)^2 ≤ 4*(B^2-C)^3 := by
  have he := discriminant_roots B C D x y z h1 h2 h3
  have hx : 0 ≤ (x-y)^2 := OrderedRing.sq_nonneg
  have hy : 0 ≤ (x-z)^2 := OrderedRing.sq_nonneg
  have hz : 0 ≤ (y-z)^2 := OrderedRing.sq_nonneg
  have hprod := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hx hy) hz
  grind

/-- The variance sum bounds the square of every centered root, for any degree. -/
theorem sum_squares_nonnegative (xs : List F) : 0 ≤ (xs.map (fun x : F => (x^2 : F))).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : 0 ≤ a^2 := OrderedRing.sq_nonneg
    simp only [List.map_cons,List.sum_cons]
    grind

theorem square_le_sum (xs : List F) (x : F) (hx : x ∈ xs) :
    x^2 ≤ (xs.map (fun y : F => (y^2 : F))).sum := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    simp only [List.mem_cons] at hx
    simp only [List.map_cons,List.sum_cons]
    have ha : 0 ≤ a^2 := OrderedRing.sq_nonneg
    have hs := sum_squares_nonnegative xs
    rcases hx with he | hm
    · subst a; grind
    · have h := ih hm; grind

/-- If the variance is below B^2, shifting every centered root by -B gives
    strictly negative roots. This is the exact finite-degree inequality behind
    the near-geometric Gaussian construction. -/
theorem shift_negative (xs : List F) (B : F) (hB : 0 < B)
    (hvar : (xs.map (fun x : F => (x^2 : F))).sum < B^2) (x : F) (hx : x ∈ xs) : x-B < 0 := by
  have hs := square_le_sum xs x hx
  apply Classical.byContradiction
  intro hn
  have hbx : B ≤ x := by grind
  have hxp := Std.le_trans (Std.le_of_lt hB) hbx
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hbx (Std.le_of_lt hB)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hbx hxp
  have h3 := Std.le_trans h1 h2
  grind

end OrderedField

#print axioms centered_cubic
#print axioms discriminant_roots
#print axioms gaussian_jet
#print axioms rank_one_scale
#print axioms rank_one_scale_ratios
#print axioms two_group_ratio
#print axioms variance_slack
#print axioms cubic_discriminant_nonnegative
#print axioms sum_squares_nonnegative
#print axioms square_le_sum
#print axioms shift_negative

end Agent107Cubic
