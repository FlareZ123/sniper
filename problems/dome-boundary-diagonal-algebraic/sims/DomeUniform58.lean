import Std
namespace DomeUniform58
theorem flipProductLower (A D : Int) (hA : 0 ≤ A) (hD : A ≤ D) :
    6*D^2 ≤ (2*D+A)*(3*D-A) := by
  have h : 0 ≤ A*(D-A) := Int.mul_nonneg hA (by omega)
  grind
theorem flipProductUpper (A D : Int) (hA : 0 ≤ A) (hD : A ≤ D) :
    (2*D+A)*(3*D-A) ≤ 7*D^2 := by
  have hd : 0 ≤ D := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hD (show 0 ≤ D-A by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show D-A ≤ D by omega) hd
  grind
theorem nearCollinearRadius : (4 : Nat)^2 * 10000 = 4*4*100^2 := by decide
theorem flipSineMargin : (8 : Nat)*100 > 9*81 := by decide
theorem crossMargin : (9000 : Nat) - 204 - (204+200) > 8000 := by decide
theorem zeroAxisAngle : -(2 : Int) > -3 := by decide
theorem pointwiseBound (r m s kref k : Nat)
    (hRank : 2*r ≤ 2*m+s) (hMerge : s ≤ kref+k) (hRef : kref ≤ m) :
    2*r ≤ 3*m+k := by omega
theorem genericBound (r m s kref k : Nat)
    (hGeneric : r = 2*m) (hRank : 2*r ≤ 2*m+s)
    (hMerge : s ≤ kref+k) (hRef : kref ≤ m) : m ≤ k := by omega
theorem fanCapCount (n : Nat) (h : n ≥ 4) : n+1-4 = n-3 := by omega
#print axioms flipProductLower
#print axioms flipProductUpper
#print axioms nearCollinearRadius
#print axioms flipSineMargin
#print axioms crossMargin
#print axioms zeroAxisAngle
#print axioms pointwiseBound
#print axioms genericBound
#print axioms fanCapCount
end DomeUniform58
