import Std

/- The final r=6 residual has three labels of weight 1 and three of
weight 3. An exceptional type with a high and b low labels has u=(a+3b)/6<1.
After multiplying (3-a)*(1/u-1) <= 6*(u+1/u-2) by u,
the needed integer inequality is (3-a)*(6-a-3*b)<= (6-a-3*b)^2.
The residual sum of the left hand weights would be 18, while the gap 2
makes the sum of right hand weights at most 12. -/
theorem residual_weight_bound48 (a b : Nat) (ha : a <= 3)
    (h : a + 3*b < 6) : (3-a)*(6-a-3*b) <= (6-a-3*b)*(6-a-3*b) := by
  have hb : b <= 1 := by omega
  have hle : 3-a <= 6-a-3*b := by omega
  exact Nat.mul_le_mul_right (6-a-3*b) hle

theorem residual_contradiction48 (s : Nat) (h1 : s = 18) (h2 : s <= 6*2) : False := by omega

#print axioms residual_weight_bound48
#print axioms residual_contradiction48
