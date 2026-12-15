import Std

namespace DistancePell62

/-- The usual scalar Laplace expansion of a 3 by 3 determinant. -/
def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

/-- The usual scalar Laplace expansion of a 4 by 4 determinant. -/
def det4 (a b c d e f g h i j k l m n o p : Int) : Int :=
  a*det3 f g h j k l n o p-b*det3 e g h i k l m o p+
  c*det3 e f h i j l m n p-d*det3 e f g i j k m n o

/-- det(x I - M), where M is the equitable quotient of D+I for 0^a 1^b 0^c 1^d. -/
def char (a b c d x : Int) : Int :=
  det4 (x-(2*a-1)) (-b) (-2*c) (-d)
       (-a) (x-b) (-2*c) (-d)
       (-2*a) (-2*b) (x-(2*c-1)) (-d)
       (-a) (-b) (-c) (x-d)

def poly (a b c d x : Int) : Int :=
  x^4+(-2*a-b-2*c-d+2)*x^3+
  (a*b+a*d-2*a-2*b*c-2*b+c*d-2*c-2*d+1)*x^2+
  (2*a*b*c+a*b+a*d+b*c*d-2*b*c-b+c*d-d)*x-
  a*b*c*d+b*c*d

theorem general_char (a b c d x : Int) : char a b c d x = poly a b c d x := by
  unfold char det4 det3 poly
  grind

theorem eval_zero (a b c d : Int) : char a b c d 0 = -(a-1)*b*c*d := by
  rw [general_char]
  unfold poly
  grind

theorem eval_minus_one (a b c d : Int) : char a b c d (-1) = -a*b*c*(d+2) := by
  rw [general_char]
  unfold poly
  grind

/-- The full symbolic four-block factorization. -/
theorem family_char (n x : Int) :
    char (2*n) (9*n-3) (2*n) (6*n-3) x =
      (x-(2*n-1))*(x+3*n)*(x^2-(24*n-7)*x+(36*n^2-30*n+6)) := by
  rw [general_char]
  unfold poly
  grind

theorem quadratic_discriminant (n : Int) :
    (24*n-7)^2-4*(36*n^2-30*n+6) = 27*(4*n-1)^2-2 := by grind

/-- Norm-preserving fourth power of multiplication by 26+5 sqrt(27).
    It preserves all residue classes modulo 4. -/
def step (s : Int × Int) : Int × Int :=
  (3650401*s.1+18968040*s.2, 702520*s.1+3650401*s.2)

-- Coefficients computed from (26+5 sqrt(27))^4; verified below.
theorem step_norm (y u : Int) :
    (step (y,u)).1^2-27*(step (y,u)).2^2 = y^2-27*u^2 := by
  unfold step
  grind


theorem step_residue (y u : Int) : (step (y,u)).2 % 4 = u % 4 := by
  unfold step
  omega

theorem step_positive (y u : Int) (hy : 0 < y) (hu : 0 < u) :
    0 < (step (y,u)).1 ∧ u < (step (y,u)).2 := by
  unfold step
  omega

def pair : Nat → Int × Int
  | 0 => (265,51)
  | n+1 => step (pair n)

theorem pair_properties (j : Nat) :
    0 < (pair j).1 ∧ 0 < (pair j).2 ∧
    (pair j).1^2-27*(pair j).2^2 = -2 ∧ (pair j).2 % 4 = 3 := by
  induction j with
  | zero => decide
  | succ j ih =>
    have hp := step_positive (pair j).1 (pair j).2 ih.1 ih.2.1
    have hn := step_norm (pair j).1 (pair j).2
    have hr := step_residue (pair j).1 (pair j).2
    have eta : ((pair j).1,(pair j).2) = pair j := by cases pair j; rfl
    rw [eta] at hp hn hr
    change 0 < (step (pair j)).1 ∧ 0 < (step (pair j)).2 ∧
      (step (pair j)).1^2-27*(step (pair j)).2^2 = -2 ∧ (step (pair j)).2 % 4 = 3
    exact ⟨hp.1, by omega, hn.trans ih.2.2.1, hr.trans ih.2.2.2⟩

def parameter (j : Nat) : Int := ((pair j).2+1)/4

theorem parameter_equation (j : Nat) :
    0 < parameter j ∧ 4*parameter j-1 = (pair j).2 := by
  have h := pair_properties j
  unfold parameter
  omega

theorem parameter_strict (j : Nat) : parameter j < parameter (j+1) := by
  have h := pair_properties j
  have hp := step_positive (pair j).1 (pair j).2 h.1 h.2.1
  have e1 := (parameter_equation j).2
  have e2 := (parameter_equation (j+1)).2
  have hstep : pair (j+1) = step (pair j) := rfl
  have hs : (pair j).2 < (pair (j+1)).2 := by
    rw [hstep]
    have eta : ((pair j).1,(pair j).2) = pair j := by cases pair j; rfl
    rw [eta] at hp
    exact hp.2
  omega

theorem pair_y_odd (j : Nat) : (pair j).1 % 2 = 1 := by
  induction j with
  | zero => decide
  | succ j ih =>
    change ((step (pair j)).1)%2=1
    unfold step
    omega

def upperRoot (j : Nat) : Int := (24*parameter j-7+(pair j).1)/2
def lowerRoot (j : Nat) : Int := (24*parameter j-7-(pair j).1)/2

theorem roots_sum (j : Nat) : upperRoot j+lowerRoot j=24*parameter j-7 := by
  have h := pair_y_odd j
  unfold upperRoot lowerRoot
  omega

theorem roots_difference (j : Nat) : upperRoot j-lowerRoot j=(pair j).1 := by
  have h := pair_y_odd j
  unfold upperRoot lowerRoot
  omega

theorem roots_product (j : Nat) :
    upperRoot j*lowerRoot j=36*(parameter j)^2-30*parameter j+6 := by
  have h1 := (pair_properties j).2.2.1
  have h2 := (parameter_equation j).2
  have h3 := roots_sum j
  have h4 := roots_difference j
  have h5 := quadratic_discriminant (parameter j)
  grind

theorem all_integer_factors (j : Nat) (x : Int) :
    char (2*parameter j) (9*parameter j-3) (2*parameter j) (6*parameter j-3) x =
      (x-(2*parameter j-1))*(x+3*parameter j)*(x-upperRoot j)*(x-lowerRoot j) := by
  rw [family_char]
  have hs := roots_sum j
  have hp := roots_product j
  grind

#print axioms general_char
#print axioms eval_zero
#print axioms eval_minus_one
#print axioms family_char
#print axioms quadratic_discriminant
#print axioms step_norm
#print axioms pair_properties
#print axioms parameter_strict
#print axioms roots_product
#print axioms all_integer_factors
end DistancePell62
