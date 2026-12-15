import Std

namespace OverlapPattern116

/-- The mixed-category overlap example cannot satisfy all three blocks.
A and B each have two representatives. The three rewards require, in order,
B at positions {0,2} >= 1, A+B at {1,2} >= 4, and B at {0,1} >= 2. -/
theorem mixed_overlap_no_all (a0 a1 a2 b0 b1 b2 : Nat)
    (ha : a0 + a1 + a2 = 2)
    (hb : b0 + b1 + b2 = 2)
    (h1 : b0 + b2 >= 1)
    (h2 : a1 + a2 + b1 + b2 >= 4)
    (h3 : b0 + b1 >= 2) : False := by
  omega

/-- Two of the three rewards are simultaneously attainable. -/
theorem mixed_overlap_two_attainable :
    ∃ a0 a1 a2 b0 b1 b2 : Nat,
      a0 + a1 + a2 = 2 ∧ b0 + b1 + b2 = 2 ∧
      b0 + b2 >= 1 ∧ b0 + b1 >= 2 := by
  exact ⟨2, 0, 0, 1, 1, 0, by decide, by decide, by decide, by decide⟩

end OverlapPattern116
