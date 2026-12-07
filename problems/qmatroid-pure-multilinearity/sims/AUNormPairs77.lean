import Std
open Lean.Grind

/-! Ring identities for the degree-three norm-pair classification.
The accompanying manuscript supplies the finite-field, factorization and geometry arguments.
No external axioms or native decisions are used. -/
namespace AUNormPairs77
variable {R : Type} [CommRing R]

-- Norm-product / determinant difference for cyclic Dickson rows.
def mixed (a b c d e f g h i : R) : R :=
  a*e*i + b*f*g + c*d*h + a*f*h + b*d*i + c*e*g

def determinant (a b c d e f g h i : R) : R :=
  a*e*i + b*f*g + c*d*h - a*f*h - b*d*i - c*e*g

theorem mixed_sub_det (a b c d e f g h i : R) :
    mixed a b c d e f g h i - determinant a b c d e f g h i =
      2*(a*f*h+b*d*i+c*e*g) := by
  unfold mixed determinant
  grind

-- The three cross terms cancel when the two norm products have equal
-- transposition contributions. No restriction on characteristic is needed.
theorem det_difference (a b c d e f g h i A B C D E F G H I : R)
    (hc : a*f*h+b*d*i+c*e*g = A*F*H+B*D*I+C*E*G) :
    determinant a b c d e f g h i - determinant A B C D E F G H I =
      mixed a b c d e f g h i - mixed A B C D E F G H I := by
  unfold determinant mixed
  grind

-- Factorization of k times the normalized xyz-coefficient difference.
theorem delta_factor (k n : R) :
    k - 1 + k*n - k^3*n + k^4*n^2 - k^3*n^2 =
      (k-1)*(k*n-1)*(k^2*n-1) := by grind

theorem delta_factor_inverse (k ki n : R) (hk : k*ki=1) :
    k*(1+n+k^3*n^2-(k^2*n^2+ki+k^2*n)) =
      (k-1)*(k*n-1)*(k^2*n-1) := by
  calc
    _ = k - k*ki + k*n - k^3*n + k^4*n^2 - k^3*n^2 := by grind
    _ = _ := by rw [hk]; exact delta_factor k n

-- Change of variables a=kn,b=k^2 n in the first Dickson determinant.
theorem det_change (k n : R) :
    (k^2*n)*(1+n+k^3*n^2-3*k*n) =
      (k*n)^2+(k*n)*(k^2*n)^2+k^2*n-3*(k*n)*(k^2*n) := by grind

theorem singular_identity (a b : R) :
    a^2+a*b^2+b-3*a*b =
      (1-a)^2+(1-a)*(b-1)+a*(b-1)^2 := by grind

-- After r=(1-a)/(b-1), the singular equation has this form.
theorem singular_substitution (a b r : R) (hr : 1-a = r*(b-1)) :
    a^2+a*b^2+b-3*a*b = (b-1)^2*(r^2+r+a) := by
  rw [singular_identity, hr]
  grind

theorem singular_param (a b r : R) (hr : 1-a = r*(b-1))
    (ha : r^2+r+a = 0) :
    a = -r*(r+1) ∧ b*r = (r+1)^2 := by
  constructor <;> grind

theorem singular_converse (a b r : R) (ha : a = -r*(r+1))
    (hb : b*r = (r+1)^2) :
    a^2+a*b^2+b-3*a*b = 0 := by
  calc
    _ = (1-a)^2+(1-a)*(b-1)+a*(b-1)^2 := singular_identity a b
    _ = (r*(b-1))^2+r*(b-1)*(b-1)+a*(b-1)^2 := by
      have h : 1-a = r*(b-1) := by grind
      rw [h]
    _ = _ := by grind

-- Conditions a=1, b=1, a=b are governed by a primitive cube root.
theorem param_exclusions (a b r : R) (ha : a = -r*(r+1))
    (hb : b*r = (r+1)^2) :
    a-1 = -(r^2+r+1) ∧
    (b-1)*r = r^2+r+1 ∧
    (a-b)*r = -(r+1)*(r^2+r+1) := by
  constructor
  · grind
  constructor <;> grind

theorem cube_root_identity (r : R) : (r-1)*(r^2+r+1)=r^3-1 := by grind

-- A finite permutation of three cyclic positions is a rotation or reflection.
-- This is the precise combinatorial branch used in the factor matching proof.
theorem permutations3 : ∀ a b c : Fin 3,
    a ≠ b → b ≠ c → a ≠ c →
    (b = a+1 ∧ c = b+1) ∨ (b = a+2 ∧ c = b+2) := by decide

end AUNormPairs77
#print axioms AUNormPairs77.mixed_sub_det
#print axioms AUNormPairs77.det_difference
#print axioms AUNormPairs77.delta_factor_inverse
#print axioms AUNormPairs77.det_change
#print axioms AUNormPairs77.singular_substitution
#print axioms AUNormPairs77.singular_param
#print axioms AUNormPairs77.singular_converse
#print axioms AUNormPairs77.param_exclusions
#print axioms AUNormPairs77.cube_root_identity
#print axioms AUNormPairs77.permutations3
