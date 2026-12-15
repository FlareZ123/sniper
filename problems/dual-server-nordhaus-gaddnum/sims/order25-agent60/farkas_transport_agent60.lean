import Std

/-- A nonnegative Farkas multiplier remains a certificate when candidate
columns are deleted and right-hand-side capacities are tightened. -/
theorem farkas_certificate_survives
    {m n : Nat}
    (y : Fin m → Nat)
    (A : Fin m → Fin n → Int)
    (b b' : Fin m → Int)
    (hcol : ∀ j, 0 ≤ ∑ i : Fin m, (y i : Int) * A i j)
    (htight : ∀ i, b' i ≤ b i)
    (hneg : ∑ i : Fin m, (y i : Int) * b i < 0)
    (S : Finset (Fin n)) :
    (∀ j ∈ S, 0 ≤ ∑ i : Fin m, (y i : Int) * A i j) ∧
    (∑ i : Fin m, (y i : Int) * b' i < 0) := by
  constructor
  · intro j hj
    exact hcol j
  · have hsum :
        (∑ i : Fin m, (y i : Int) * b' i) ≤
        (∑ i : Fin m, (y i : Int) * b i) := by
      apply Finset.sum_le_sum
      intro i hi
      have hy : 0 ≤ (y i : Int) := by omega
      exact mul_le_mul_of_nonneg_left (htight i) hy
    exact lt_of_le_of_lt hsum hneg
