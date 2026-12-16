import Std
namespace LaurentFourFrequency46

/-- The quadratic integer ring Z[T]/(T^2+3), with T = i sqrt(3). -/
structure Quad where
  re : Int
  im : Int
  deriving DecidableEq, Repr

instance : OfNat Quad 0 := ⟨⟨0,0⟩⟩
instance (n : Nat) : OfNat Quad n := ⟨⟨(n : Int),0⟩⟩
instance : Neg Quad := ⟨fun x => ⟨-x.re,-x.im⟩⟩
instance : Add Quad := ⟨fun x y => ⟨x.re+y.re,x.im+y.im⟩⟩
instance : Mul Quad := ⟨fun x y =>
  ⟨x.re*y.re-3*x.im*y.im,x.re*y.im+x.im*y.re⟩⟩

/-- Six times the two algebraic potential coefficients A and D. -/
def A6 : Quad := ⟨-3,3⟩
def D6 : Quad := ⟨-3,1⟩

/-- Cleared-denominator form of 3 A D^2 + 3 A D + 3 D + 1 = 0. -/
theorem H7_cancellation :
    3*A6*D6*D6 + 18*A6*D6 + 108*D6 + 216 = 0 := by decide

/-- Cleared-denominator form of 27 A D^2 + 19 A D + 11 D + 1 = 0. -/
theorem H9_cancellation :
    27*A6*D6*D6 + 114*A6*D6 + 396*D6 + 216 = 0 := by decide

/-- The cleared polynomial in the fourth-derivative Riccati coefficient. -/
theorem H11_polynomial_value :
    9273*A6*D6*D6 + 25782*A6*D6 + 53892*D6 + 7560 =
      ⟨179712,78336⟩ := by decide

/-- Restoring the factor 84 and dividing by 216 gives the exact mean. -/
theorem H11_exact_scaled :
    84*(⟨179712,78336⟩ : Quad) =
      216*(⟨69888,30464⟩ : Quad) := by decide

theorem A_nonzero : A6 ≠ 0 := by decide
theorem D_nonzero : D6 ≠ 0 := by decide
theorem H11_nonzero : (⟨69888,30464⟩ : Quad) ≠ 0 := by decide

#print axioms H7_cancellation
#print axioms H9_cancellation
#print axioms H11_polynomial_value
#print axioms H11_exact_scaled
end LaurentFourFrequency46
