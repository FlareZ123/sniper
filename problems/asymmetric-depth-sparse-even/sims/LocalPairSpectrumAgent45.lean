import Lean
namespace AsymmetricDepthLocalPair

/-- On ker(H), the block equation is X^2 + X = s(s-1).
    These are the only possible integral eigenvalues. -/
theorem kernel_root_cases (s x : Int)
    (h : x * x + x = s * (s - 1)) :
    x = s - 1 ∨ x = -s := by
  have h1 : x * s - (s - 1) * x = x := by
    rw [Int.mul_comm (s - 1) x, ← Int.mul_sub, Int.sub_sub_self]
    simp
  have hf : (x - (s - 1)) * (x + s) = 0 := by
    calc
      (x - (s - 1)) * (x + s) =
          x * x + x * s - ((s - 1) * x + (s - 1) * s) := by
        rw [Int.sub_mul, Int.mul_add, Int.mul_add]
      _ = x * x + x - s * (s - 1) := by
        rw [Int.mul_comm (s - 1) s]
        omega
      _ = 0 := Int.sub_eq_zero.mpr h
  rcases Int.mul_eq_zero.mp hf with hleft | hright
  · left
    exact Int.sub_eq_zero.mp hleft
  · right
    omega

/-- Trace zero on the kernel block forces this multiplicity ratio. -/
theorem positive_multiplicity_identity
    (s alpha beta : Int)
    (htrace : (s - 1) * alpha = s * beta) :
    s * (alpha + beta) = (2 * s - 1) * alpha := by
  calc
    s * (alpha + beta) = s * alpha + s * beta := Int.mul_add _ _ _
    _ = s * alpha + (s - 1) * alpha := by rw [← htrace]
    _ = (s + (s - 1)) * alpha := by rw [← Int.add_mul]
    _ = (2 * s - 1) * alpha := by congr 1 <;> omega

theorem negative_multiplicity_identity
    (s alpha beta : Int)
    (htrace : (s - 1) * alpha = s * beta) :
    (s - 1) * (alpha + beta) = (2 * s - 1) * beta := by
  calc
    (s - 1) * (alpha + beta) = (s - 1) * alpha + (s - 1) * beta :=
      Int.mul_add _ _ _
    _ = s * beta + (s - 1) * beta := by rw [htrace]
    _ = (s + (s - 1)) * beta := by rw [← Int.add_mul]
    _ = (2 * s - 1) * beta := by congr 1 <;> omega

/-- The special k=14 spectrum has multiplicities summing to |W|=84. -/
theorem k14_multiplicity_census : 40 + 30 + 6 + 7 + 1 = 84 := by decide
/-- The known k=22 spectrum has multiplicities summing to |W|=220. -/
theorem k22_multiplicity_census : 110 + 88 + 10 + 11 + 1 = 220 := by decide
/-- The k=112 candidate spectrum has multiplicities summing to |W|=6160. -/
theorem k112_multiplicity_census : 3168 + 2880 + 55 + 56 + 1 = 6160 := by decide
/-- The k=994 candidate spectrum has multiplicities summing to |W|=493024. -/
theorem k994_multiplicity_census : 249920 + 242110 + 496 + 497 + 1 = 493024 := by decide

/-- s=3 would force the nonintegral positive multiplicity 48/5. -/
theorem s3_multiplicity_impossible : ¬ ∃ alpha : Nat, 10 * alpha = 96 := by
  intro h
  obtain ⟨alpha, h⟩ := h
  omega

#print axioms kernel_root_cases
#print axioms positive_multiplicity_identity
#print axioms negative_multiplicity_identity
end AsymmetricDepthLocalPair
