import Std

/-! Exact denominator-cleared moment certificate for the lattice K=3 construction.
The node coordinates here are twice the physical coordinates; the residual
Gaussian has mean zero and variance (R^2-1)/2 in physical coordinates.
The analytic Hardy/Besov estimates and lower support bound are in the manuscript. -/
namespace LatticeK3Critic
open Lean.Grind

variable {F : Type} [CommRing F]

def a (R : F) : F := -2*R
def b (R : F) : F := R
def d (R : F) : F := -R*(R^2-1)
def wa (R : F) : F := R^2*(R^2-1)*(R^2-2)
def wb (R : F) : F := 2*(R^2-1)*(R^2+1)*(R^2-3)
def wd : F := -6
def den (R : F) : F := 3*R^4*(R^2-3)

theorem moment0 (R : F) : wa R + wb R + wd = den R := by
  unfold wa wb wd den
  grind

theorem moment1 (R : F) : wa R*a R + wb R*b R + wd*d R = 0 := by
  unfold wa wb wd a b d
  grind

theorem moment2 (R : F) : wa R*(a R)^2 + wb R*(b R)^2 + wd*(d R)^2 = den R*(2*(R^2-1)) := by
  unfold wa wb wd a b d den
  grind

theorem moment3 (R : F) : wa R*(a R)^3 + wb R*(b R)^3 + wd*(d R)^3 = 0 := by
  unfold wa wb wd a b d
  grind

/-- Convolving all terms by the same centered kernel with second moment q
changes moment two by q times the mass and moment three by 3q times the first
moment. These identities verify the actual atom moments in doubled units,
where the width-one Gaussian has variance 2. -/
theorem gaussian_moment2 (R q : F) :
    wa R*((a R)^2+q) + wb R*((b R)^2+q) + wd*((d R)^2+q) =
      den R*(2*(R^2-1)+q) := by
  have h0 := moment0 R
  have h2 := moment2 R
  grind

theorem gaussian_moment3 (R q : F) :
    wa R*((a R)^3+3*q*a R) + wb R*((b R)^3+3*q*b R) + wd*((d R)^3+3*q*d R) = 0 := by
  have h1 := moment1 R
  have h3 := moment3 R
  grind

/-- The physical nodes are integral for every even integer R. In particular
R=2^m, m>=1, lies in every fixed-kappa width-one grid. -/
theorem integer_nodes (z : Int) :
    a (2*z) = 2*(-2*z) ∧ b (2*z) = 2*z ∧ d (2*z) = 2*(-z*((2*z)^2-1)) := by
  unfold a b d
  grind

#print axioms moment0
#print axioms moment1
#print axioms moment2
#print axioms moment3
#print axioms gaussian_moment2
#print axioms gaussian_moment3
#print axioms integer_nodes
end LatticeK3Critic
