import Std

namespace SubdividedStar20

/-- Arithmetic contradiction for an exact mixed-path cover with k two-edge
    branches: k(k-1) cross incidences equal 2k required incidences.
    The graph-to-incidence argument appears in the companion manuscript. -/
theorem arms_eq_three (k : Nat) (hk : 0 < k)
    (h : k * (k - 1) = 2 * k) : k = 3 := by
  have h' : k * (k - 1) = k * 2 := by simpa [Nat.mul_comm] using h
  have h'' : k - 1 = 2 := Nat.mul_left_cancel hk h'
  omega

end SubdividedStar20
