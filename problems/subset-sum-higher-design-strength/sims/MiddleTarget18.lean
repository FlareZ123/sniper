import Std
namespace MiddleTarget18
set_option maxHeartbeats 0

theorem cohort_positive (d a B n s e : Int)
    (hd : 0 < d) (ha : 0 < a) (hB : 0 <= B) (hn : 0 < n)
    (hs : -n <= 2*s ∧ 2*s <= n) (he : e=1 ∨ e= -1)
    (hdom : 3*B < d*a) :
    0 < d*a*(n+s)+e*B*(s-n) := by
  have hda : 0 <= d*a := Int.mul_nonneg (by omega) (by omega)
  have h1 := Int.mul_nonneg hda (show 0 <= n+2*s by omega)
  have h2 := Int.mul_nonneg hB (show 0 <= n+2*s by omega)
  have h3 := Int.mul_nonneg hB (show 0 <= n-s by omega)
  have h4 := Int.mul_pos (show 0 < d*a-3*B by omega) hn
  rcases he with h|h <;> subst e <;> grind

theorem primitive_average (n s : Int) (hn : 2 <= n) (hs : -1 <= s ∧ s <= 1) :
    -n <= 2*s ∧ 2*s <= n := by omega

theorem order_five_domination (d a B : Int) (hd : 5 <= d) (hB : 0 < B) (ha : B <= a) : 3*B < d*a := by
  have h1 := Int.mul_nonneg (show 0 <= d-5 by omega) (show 0 <= a by omega)
  grind

theorem order_three_domination (a B : Int) (ha : B < a) : 3*B < 3*a := by omega

#print axioms cohort_positive
#print axioms primitive_average
#print axioms order_five_domination
#print axioms order_three_domination
end MiddleTarget18
