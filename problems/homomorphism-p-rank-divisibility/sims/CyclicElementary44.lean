import Std
namespace CyclicElementary44

-- All numbers are logarithmic exponents. k=s+1 is the exponent of the normal cyclic group.
theorem inverse_case (k m h : Nat) (hk : 4 ≤ k)
    (hm : m ≤ 2*h+2) (hi : k+h ≤ m+1) : 4*k-7 ≤ 2*k-1+2*h := by omega

theorem semidihedral_case (k m a r : Nat) (hk : 4 ≤ k)
    (hr : 2*r ≤ m) (ha : a+r=m)
    (hi : 2*k+2*a-3 < 2*(m+1)) : 4*k-7 ≤ 2*k+2*a-3 := by omega

theorem full_image_one_walsh (k d a r : Nat) (hk : 4 ≤ k)
    (hr : 2*r+1 ≤ d) (ha : a+r=d) (hi : k-1+a ≤ d+2) :
    4*k-7 ≤ 2*k+2*a-3 := by omega

theorem full_image_no_tie (k d a : Nat) (hk : 4 ≤ k) (ha : a < d) :
    2*(k-1+a) < 2*k-1+d+a := by omega

theorem full_image_tie (k d a r : Nat) (hk : 4 ≤ k)
    (hr : 2*r ≤ d) (ha : a+r=d) (ht : d+2=k-1+a) :
    4*k-7 ≤ 2*(d+3) ∧ 4*k-7 ≤ 2*k-1+d+a := by omega

theorem full_image_balanced (k d : Nat) (hk : 4 ≤ k) :
    2*(d+2) < 2*k-1+2*d ∧ 2*(d+2) < 2*k+2*d-3 := by omega

theorem semi_balanced (k m : Nat) (hk : 4 ≤ k) :
    2*(m+1) < 2*k+2*m-3 := by omega

theorem translate_source (s : Nat) (hs : 2 ≤ s) : 4*(s+1)-7 = 4*s-3 := by omega

-- Full image bracket in the bad-pair count, cleared of denominators.
theorem bad_bracket (L N M U W : Int) (hn : 2*N=L+U) (hm : 2*M=L+W) :
    4*(N*N+N*L+M*(L-M)) = 4*L*L+4*L*U+U*U-W*W := by
  have h1 : 4*(N*N+N*L+M*(L-M)) = (2*N)*(2*N)+2*(2*N)*L+(2*M)*(2*L-2*M) := by grind
  rw [h1, hn, hm]
  grind

theorem larger_exponent_one_walsh (k d a r : Nat) (hk : 4 ≤ k)
    (hr : 2*r+1 ≤ d) (ha : a+r=d) (hi : k+a-1 ≤ d+1) :
    4*k-7 ≤ 2*k+2*a-3 := by omega

theorem larger_exponent_two_walsh_tie (k d a r : Nat) (hk : 4 ≤ k)
    (hr : 2*r ≤ d) (ha : a+r=d) (hi : k+a-1=d+1) :
    4*k-7 ≤ 2*k+2*a-2 := by omega

theorem larger_exponent_balanced (k d : Nat) (hk : 4 ≤ k) :
    2*(d+1) < 2*k+2*d-2 := by omega

#print axioms inverse_case
#print axioms semidihedral_case
#print axioms full_image_one_walsh
#print axioms full_image_no_tie
#print axioms full_image_tie
#print axioms full_image_balanced
#print axioms semi_balanced
#print axioms translate_source
#print axioms bad_bracket
#print axioms larger_exponent_one_walsh
#print axioms larger_exponent_two_walsh_tie
#print axioms larger_exponent_balanced
end CyclicElementary44
