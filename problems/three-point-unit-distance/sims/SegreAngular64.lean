import Std

/-! Numerical kernels for the degree-independent Segre bound on angular
quartic containment. The projective algebraic geometry and the geometric
fiber analysis are analytic in the paired manuscript. -/
namespace SegreAngular64

/-- Pascal recursion computes the degrees of the relevant Segre varieties. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem segre_degrees : choose 8 4 = 70 ∧ choose 6 3 = 20 := by decide

/-- Remove the unique diagonal (constant) pair; the remaining pairs
occur in two-element swap orbits. -/
theorem nonconstant_pairs_five (q : Nat) (h : 2*q+1 ≤ 70) : q ≤ 34 := by omega
theorem nonconstant_pairs_four (q : Nat) (h : 2*q+1 ≤ 20) : q ≤ 9 := by omega

/-- If each surface has two distinct factor classes, and a class has
at most k surfaces, then k times the number of swap pairs bounds all
surfaces. -/
theorem two_factor_double_count (surfaces q k : Nat)
    (h : 2*surfaces ≤ 2*q*k) : surfaces ≤ q*k := by
  rw [Nat.mul_assoc] at h
  omega

theorem nonspherical_cap (surfaces q : Nat) (h : 2*q+1 ≤ 70)
    (count : 2*surfaces ≤ 2*q) : surfaces ≤ 34 := by omega

theorem planar_cap (surfaces q : Nat) (h : 2*q+1 ≤ 20)
    (count : 2*surfaces ≤ 8*q) : surfaces ≤ 36 := by omega

theorem spherical_cap (surfaces q : Nat) (h : 2*q+1 ≤ 20)
    (count : 2*surfaces ≤ 16*q) : surfaces ≤ 72 := by omega

theorem common_component_excluded (q : Nat) (h : 73 ≤ q) : ¬ q ≤ 72 := by omega

end SegreAngular64

#print axioms SegreAngular64.segre_degrees
#print axioms SegreAngular64.nonconstant_pairs_five
#print axioms SegreAngular64.nonconstant_pairs_four
#print axioms SegreAngular64.two_factor_double_count
#print axioms SegreAngular64.nonspherical_cap
#print axioms SegreAngular64.planar_cap
#print axioms SegreAngular64.spherical_cap
#print axioms SegreAngular64.common_component_excluded
