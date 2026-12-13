import Std
namespace DPVClassical120

/-- Product-of-differences sign decomposition; avoids any analytic assumptions. -/
theorem diff_prod (a b : Int) (n : Nat) :
    (List.replicate n (a-b)).prod = (a-b)^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp [List.replicate_succ, ih, Int.pow_succ, Int.mul_comm]

/-- Divided difference of z^ell, with no division and valid at coincident nodes. -/
def dd (a b : Int) : Nat → Int
  | 0 => 0
  | n+1 => a * dd a b n + b^n

theorem dd_telescope (a b : Int) (n : Nat) :
    (a-b)*dd a b n = a^n-b^n := by
  induction n with
  | zero => simp [dd]
  | succ n ih =>
    simp only [dd, Int.pow_succ]
    grind

theorem dd_diagonal (a : Int) (n : Nat) :
    dd a a (n+1) = ((n+1 : Nat) : Int)*a^n := by
  induction n with
  | zero => simp [dd]
  | succ n ih =>
    simp only [dd] at *
    rw [Int.pow_succ a n] at *
    grind

/-- The eigenvalue difference after j differentiations of a quadratic
diffusion and affine drift, in the Jacobi family. -/
def jacobiEigenvalue (n alpha beta : Int) : Int :=
  n*(n+alpha+beta+1)

theorem jacobi_shift (n j a b : Int) :
    jacobiEigenvalue n a b - jacobiEigenvalue j a b =
      (n-j)*(n-j+(a+j)+(b+j)+1) := by
  simp [jacobiEigenvalue]
  grind

/-- The monotonicity on the entire admissible integral subfamily,
using the exact adjacent difference. (Real parameters are prose.) -/
theorem jacobi_adjacent (n a b : Int) :
    jacobiEigenvalue (n+1) a b - jacobiEigenvalue n a b =
      2*n+a+b+2 := by
  simp [jacobiEigenvalue]
  grind

/-- Characteristic gap groups, read from right to left; each group is
followed by exactly one additional odd block. -/
def suffixCount : List Nat → Bool → Nat
  | [], _ => 0
  | x::xs, odd => (if odd then x else 0) + suffixCount xs (!odd)

def alternate : List Nat → Nat
  | [] => 0
  | [x] => x
  | x::_::xs => x + alternate xs

theorem suffixCount_pair (x y : Nat) (xs : List Nat) :
    suffixCount (x::y::xs) true = x + suffixCount xs true := by
  simp [suffixCount]

theorem suffixCount_formula (xs : List Nat) :
    suffixCount xs true = alternate xs := by
  match xs with
  | [] => rfl
  | [x] => simp [suffixCount, alternate]
  | x::y::xs =>
      rw [suffixCount_pair, suffixCount_formula xs]
      rfl

#print axioms dd_telescope
#print axioms dd_diagonal
#print axioms jacobi_shift
#print axioms jacobi_adjacent
#print axioms suffixCount_formula
end DPVClassical120
