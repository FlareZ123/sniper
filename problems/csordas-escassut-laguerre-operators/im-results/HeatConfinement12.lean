import Std
namespace HeatConfinement12

-- Rational algebra underlying the finite-polynomial root flow. The
-- manuscript proves the analytic and limiting steps over real/complex numbers.

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem denom_pos (x y : Rat) (h : y ≠ 0) : 0 < x*x+y*y := by
  have hx := sq_nonneg x
  have hy : 0 < y*y := by
    by_cases hy : 0 < y
    · exact Rat.mul_pos hy hy
    · have h' : 0 < -y := by grind
      have hh := Rat.mul_pos h' h'
      grind
  grind

-- Two distinct upper roots contribute opposite imaginary velocities.
theorem upper_imag_cancel (u v a b : Rat) :
    -(v-b)/((u-a)^2+(v-b)^2) +
    -(b-v)/((a-u)^2+(b-v)^2) = 0 := by
  have hd : (a-u)^2+(b-v)^2=(u-a)^2+(v-b)^2 := by grind
  rw [hd]
  have hn : -(b-v)= - (-(v-b)) := by grind
  rw [hn]
  grind

-- Interaction with another root's conjugate always lowers total height.
theorem lower_imag_nonpos (u v a b : Rat) (hv : 0 < v) (hb : 0 < b) :
    -(v+b)/((u-a)^2+(v+b)^2) < 0 := by
  have hd : 0 < (u-a)^2+(v+b)^2 := by
    have hh := denom_pos (u-a) (v+b) (by grind)
    grind
  apply (Rat.div_lt_iff hd).2
  grind

-- The horizontal squared-moment pair term is bounded even when roots collide.
theorem pair_moment_identity (u a h : Rat) :
    2*u*(2*(u-a)/((u-a)^2+h^2)) +
    2*a*(2*(a-u)/((u-a)^2+h^2)) =
    4*((u-a)^2)/((u-a)^2+h^2) := by
  have hd := sq_nonneg h
  grind

theorem pair_moment_le_four (u a h : Rat) (hd : 0 < (u-a)^2+h^2) :
    4*((u-a)^2)/((u-a)^2+h^2) ≤ 4 := by
  have hsq := sq_nonneg h
  have hh : 4*((u-a)^2) ≤ 4*((u-a)^2+h^2) := by grind
  by_cases hn : 4*((u-a)^2)/((u-a)^2+h^2) ≤ 4
  · exact hn
  · have hh2 : 4 < 4*((u-a)^2)/((u-a)^2+h^2) := by grind
    have hbad := (Rat.lt_div_iff hd).1 hh2
    grind

-- AM-GM: if the total height loss dominates 1/v+2vS, it
-- dominates 2 sqrt(2S); the squared, denominator-free form.
theorem height_loss_square (v S : Rat) :
    (1+2*v*v*S)^2 - 8*v*v*S = (1-2*v*v*S)^2 := by grind

theorem height_loss_bound (v S L : Rat) (hv : 0<v) (hS : 0≤S)
    (hL : 0≤L) (h : 1+2*v*v*S ≤ L*v) :
    8*S*v*v ≤ (L*v)^2 := by
  have h0 := sq_nonneg (1-2*v*v*S)
  have hi := height_loss_square v S
  have hp := Rat.mul_nonneg (show 0≤v*v by exact sq_nonneg v) hS
  have hx : 0≤1+2*v*v*S := by grind
  have hy : 0≤L*v := Rat.mul_nonneg hL (by grind)
  have hh := Rat.mul_nonneg (show 0≤L*v-(1+2*v*v*S) by grind)
      (show 0≤L*v+(1+2*v*v*S) by grind)
  grind

-- Uniform inverse-square mass at the point iY bounds the near real-root count.
theorem near_mass (r Y R : Rat) (_hR : 0≤R) (hr : -2*R≤r ∧ r≤2*R) :
    r*r+Y*Y ≤ 4*R*R+Y*Y := by
  have h := Rat.mul_nonneg (show 0≤2*R-r by grind) (show 0≤2*R+r by grind)
  grind

theorem far_mass (r Y : Rat) (hr : Y*Y ≤ r*r) :
    r*r+Y*Y ≤ 2*r*r := by grind

-- Finite Cauchy-Schwarz, with the full list and all entries quantified.
def lsum : List Rat → Rat
  | [] => 0
  | a::as => a+lsum as

def lsq : List Rat → Rat
  | [] => 0
  | a::as => a*a+lsq as

def shiftSq (b : Rat) : List Rat → Rat
  | [] => 0
  | a::as => (a-b)*(a-b)+shiftSq b as

theorem shiftSq_nonneg (b : Rat) (xs : List Rat) : 0 ≤ shiftSq b xs := by
  induction xs with
  | nil => simp [shiftSq]
  | cons a as ih =>
    simp [shiftSq]
    have h := sq_nonneg (a-b)
    grind

theorem shiftSq_identity (b : Rat) (xs : List Rat) :
    shiftSq b xs = lsq xs - 2*b*lsum xs + (xs.length : Rat)*b*b := by
  induction xs with
  | nil => simp [shiftSq,lsq,lsum] <;> grind
  | cons a as ih =>
    simp only [shiftSq,lsq,lsum,List.length_cons]
    rw [ih]
    push_cast
    grind

theorem finite_cauchy_schwarz (xs : List Rat) :
    lsum xs * lsum xs ≤ (xs.length : Rat)*lsq xs := by
  induction xs with
  | nil => simp [lsq,lsum]
  | cons a as ih =>
    have hp := shiftSq_nonneg a as
    rw [shiftSq_identity] at hp
    simp only [lsq,lsum,List.length_cons]
    push_cast
    grind

#print axioms sq_nonneg
#print axioms denom_pos
#print axioms upper_imag_cancel
#print axioms lower_imag_nonpos
#print axioms pair_moment_identity
#print axioms pair_moment_le_four
#print axioms height_loss_square
#print axioms height_loss_bound
#print axioms near_mass
#print axioms far_mass
#print axioms shiftSq_nonneg
#print axioms shiftSq_identity
#print axioms finite_cauchy_schwarz
end HeatConfinement12
