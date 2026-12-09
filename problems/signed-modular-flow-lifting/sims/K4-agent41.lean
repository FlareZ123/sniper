import Std

/-- The six prescribed residues are nowhere zero and their signed incident
sums are multiples of k=2m. The integer 3-flow (1,1,-2,-2,1,1)
is also checked. -/
theorem k4_residues (m : Int) (hm : 3 ≤ m) :
  (∀ a : Int, a ∈ [1, 1, 2*m-2, m-2, m+1, m+1] → 0 < a ∧ a < 2*m) ∧
  (1 + 1 + (2*m-2) = 2*m) ∧
  (1 + (m-2) + (m+1) = 2*m) ∧
  (1 + (m-2) + (m+1) = 2*m) ∧
  ((2*m-2) + (m+1) + (m+1) = 2*(2*m)) ∧
  ((1 : Int) + 1 - 2 = 0) := by
  constructor
  · intro a ha
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
    rcases ha with h | h | h | h | h | h <;> omega
  · omega

/-- No integer lift, even without the magnitude bound. g12,...,g34 are
integer edge values; t12,...,t34 witness edgewise congruence. -/
theorem k4_no_lift (m g12 g13 g14 g23 g24 g34 t12 t13 t14 t23 t24 t34 : Int)
    (hm : 3 ≤ m)
    (h12 : g12 = 1 + 2*m*t12)
    (h13 : g13 = 1 + 2*m*t13)
    (h14 : g14 = 2*m-2 + 2*m*t14)
    (h23 : g23 = m-2 + 2*m*t23)
    (h24 : g24 = m+1 + 2*m*t24)
    (h34 : g34 = m+1 + 2*m*t34)
    (v1 : g12 + g13 + g14 = 0)
    (v2 : g12 + g23 + g24 = 0)
    (v3 : g13 + g23 + g34 = 0)
    (v4 : g14 + g24 + g34 = 0) : False := by
  have hs : g12 + g13 + g14 + g23 + g24 + g34 = 0 := by omega
  have hp : m * (5 + 2*t12 + 2*t13 + 2*t14 + 2*t23 + 2*t24 + 2*t34) = 0 := by
    rw [h12, h13, h14, h23, h24, h34] at hs
    simp only [Int.mul_add, ← Int.mul_assoc] at ⊢
    rw [Int.mul_comm m 5, Int.mul_comm m 2]
    omega
  rcases Int.mul_eq_zero.mp hp with h | h <;> omega
