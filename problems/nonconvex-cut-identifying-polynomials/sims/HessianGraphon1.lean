import Std

/-! Rational finite-dimensional certificate of the sharp convexity threshold.
The real-polynomial identity follows by the same expansion; the analytic
spectral/graphon passage is in the manuscript. -/
namespace HessianGraphon1
abbrev Pair := Rat × Rat

def usq : List Pair → Rat
  | [] => 0
  | (u, _) :: xs => u*u + usq xs

def vsq : List Pair → Rat
  | [] => 0
  | (_, v) :: xs => v*v + vsq xs

def uv : List Pair → Rat
  | [] => 0
  | (u,v) :: xs => u*v + uv xs

def diag : List Pair → Rat
  | [] => 0
  | (u,v) :: xs => (u*v)*(u*v) + diag xs

def crossFor (u v : Rat) : List Pair → Rat
  | [] => 0
  | (p,q) :: xs => (q*u+v*p)*(q*u+v*p) + crossFor u v xs

def contrastPairs : List Pair → Rat
  | [] => 0
  | (u,v) :: xs => crossFor u v xs + contrastPairs xs

theorem crossFor_expand (u v : Rat) (xs : List Pair) :
    crossFor u v xs = u*u*vsq xs + v*v*usq xs + 2*u*v*uv xs := by
  induction xs with
  | nil => simp [crossFor,vsq,usq,uv]; grind
  | cons p xs ih =>
    rcases p with ⟨p,q⟩
    simp only [crossFor,usq,vsq,uv,ih]
    grind

theorem contrast_identity (xs : List Pair) :
    vsq xs * usq xs - 2*diag xs + uv xs * uv xs = contrastPairs xs := by
  induction xs with
  | nil => simp [usq,vsq,uv,diag,contrastPairs]; grind
  | cons p xs ih =>
    rcases p with ⟨u,v⟩
    simp only [usq,vsq,uv,diag,contrastPairs]
    rw [crossFor_expand, ← ih]
    grind

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a := 0) (b := x) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    rwa [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at hp

theorem crossFor_nonneg (u v : Rat) (xs : List Pair) : 0 ≤ crossFor u v xs := by
  induction xs with
  | nil => change 0 ≤ (0 : Rat); decide
  | cons p xs ih =>
    rcases p with ⟨p,q⟩
    exact Rat.add_nonneg (square_nonneg _) ih

theorem contrast_nonneg (xs : List Pair) : 0 ≤ contrastPairs xs := by
  induction xs with
  | nil => change 0 ≤ (0 : Rat); decide
  | cons p xs ih =>
    rcases p with ⟨u,v⟩
    exact Rat.add_nonneg (crossFor_nonneg u v xs) ih

theorem diag_nonneg (xs : List Pair) : 0 ≤ diag xs := by
  induction xs with
  | nil => change 0 ≤ (0 : Rat); decide
  | cons p xs ih =>
    rcases p with ⟨u,v⟩
    exact Rat.add_nonneg (square_nonneg _) ih

theorem boundary_identity (xs : List Pair) :
    3*vsq xs*usq xs - 6*diag xs + 4*uv xs*uv xs =
    3*contrastPairs xs + uv xs*uv xs := by
  rw [← contrast_identity]
  grind

theorem hessian_nonneg (a d : Rat) (ha : 0 ≤ a) (hd : 0 ≤ d) (xs : List Pair) :
    0 ≤ a*(3*vsq xs*usq xs - 6*diag xs + 4*uv xs*uv xs) + d*diag xs := by
  rw [boundary_identity]
  exact Rat.add_nonneg
    (Rat.mul_nonneg ha (Rat.add_nonneg (Rat.mul_nonneg (by decide) (contrast_nonneg xs)) (square_nonneg _)))
    (Rat.mul_nonneg hd (diag_nonneg xs))

-- Endpoint eigenvalues (9,7)/64, midpoint (8,8)/64.
def numerator (x y : Int) : Int := 8 * (x^4+y^4)^2 - 7*(x^8+y^8)

theorem sharp_witness : numerator 8 8 > numerator 9 7 := by decide

#print axioms crossFor_expand
#print axioms contrast_identity
#print axioms hessian_nonneg
#print axioms sharp_witness
end HessianGraphon1
