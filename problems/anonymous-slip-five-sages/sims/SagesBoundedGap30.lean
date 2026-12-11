import Std

namespace SagesBoundedGap30

-- The kernel parameters for the first five labels are A and L; T
-- is the sum of all label parameters outside {0,1,2,3,4}.
theorem lower_identity
    (l04 l01 l12 l43 l20 l30 a0 a1 a2 a4 T : Int) :
    l04 - (l12-l01+a0) + (l43-l04+a0) - (l20-l12+a1)
      - (l01-l20+a2) - (-l30-a1-a2-a4-T) - (l30-l43+a4)
      = 2*l43+T := by omega

theorem upper_identity
    (l32 l40 l41 l24 l43 l30 l02 a1 a2 a3 a4 a0 T : Int) :
    -l32-l40-l41 + (-l24-a0-a1-a3-T)
    - 2*(l43-l24+a2) - (-l30-a1-a2-a4-T)
    + (l02-l30+a3) - (l24-l32+a3) - (l02-l40+a4)
    - (-l41-a0-a2-a3-T) = -2*l43+T := by omega

theorem extra_bound (It04 Lt0 L04 At : Int)
    (identity : At = It04+Lt0-L04)
    (hI : It04 <= 0) (hL : Lt0 <= 0) (h0 : 0 <= L04) : At <= 0 := by omega

theorem half_forced (z T : Int)
    (low : 0 <= 2*z+T) (high : 0 <= -2*z+T) (extra : T <= 0) : z = 0 := by omega

theorem no_binary (x z : Int) (h : z = 2*x-1) (hz : z = 0) : False := by omega

-- Arbitrary label count: if each extra parameter is nonpositive then
-- their sum is nonpositive. This is the only use of the number of extras.
theorem extra_sum (xs : List Int) (h : ∀ a ∈ xs, a <= 0) : xs.sum <= 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, b <= 0 := by
      intro b hb
      exact h b (by simp [hb])
    simp only [List.sum_cons]
    have hs := ih hx
    omega

#print axioms lower_identity
#print axioms upper_identity
#print axioms extra_bound
#print axioms half_forced
#print axioms no_binary
#print axioms extra_sum
end SagesBoundedGap30
