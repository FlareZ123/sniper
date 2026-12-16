import Lean
namespace HighDelayAgent46

theorem hall_left (m b t j : Int) (hm : m ≤ b) (hj : 1 ≤ j) (hjt : j ≤ t) :
    (m-t+1)*b ≤ (m-t+j)*(b-j+1) := by
  have h : 0 ≤ (j-1)*(b-m+t-j) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem hall_right (m b t j : Int) (hm : b ≤ m) (hj : 1 ≤ j) (hjt : j ≤ t) :
    m*(b-t+1) ≤ (m-t+j)*(b-j+1) := by
  have h : 0 ≤ (t-j)*(m-b+j-1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- The low-end Hall obstruction in each residue, after summing.
theorem high_left_even (L b t : Int) (hL : b ≤ L) (hb : 0 ≤ b) (ht : 1 ≤ t) :
    (L+b)*(L+b+1) ≤ L*(L+b+2*t)+b*(L+b-t+1) := by
  have h : 0 ≤ (t-1)*(2*L-b) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem high_left_odd (L b t : Int) (hL : b ≤ L) (hb : 0 ≤ b) (ht : 2 ≤ t) :
    (L+b)*(L+b+1) ≤ L*(L+b+2*t-1)+b*(L+b-t+1) := by
  have h : 0 ≤ (t-2)*(2*L-b) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem high_right_even (L b t : Int) (hL : b ≤ L) (ht : 1 ≤ t) (htb : t ≤ b) :
    (L+b)*(L+b+1) ≤ L*(L+b+2*t)+(b-t+1)*(L+b+2*t-2) := by
  have h1 : 0 ≤ (L-b)*t := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (b-t+1)*(2*t-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem high_right_odd (L b t : Int) (hL : b ≤ L) (ht : 2 ≤ t) (htb : t ≤ b) :
    (L+b)*(L+b+1) ≤ L*(L+b+2*t-1)+(b-t+1)*(L+b+2*t-2) := by
  have h1 : 0 ≤ (L-b)*(t-2) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (t-2)*(b-t) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Minimum mass outside the triple capacity in the one-edge regime.
theorem uniform_threshold (L b : Int) (hb : 0 ≤ b) (hL : b ≤ L) :
    (L+b)*(L+b) ≤ L*(L+3*b) := by
  have h : 0 ≤ b*(L-b) := Int.mul_nonneg hb (by omega)
  grind

theorem uniform_threshold_strict (L b : Int) (hb : 0 ≤ b) (hL : b+1 ≤ L) :
    (L+b)*(L+b+1) ≤ L*(L+3*b+1) := by
  have h : 0 ≤ b*(L-b-1) := Int.mul_nonneg hb (by omega)
  grind

theorem medium_left_even (L b t : Int) (hL : L ≤ b) (hb : b ≤ 2*L) (ht : 1 ≤ t) :
    (L+b)*(L+b)+L ≤ L*(L+b+2*t)+b*(L+b-t+1) := by
  have h : 0 ≤ (2*L-b)*t := Int.mul_nonneg (by omega) (by omega)
  grind

theorem medium_left_odd (L b t : Int) (hL : L ≤ b) (hb : b ≤ 2*L) (ht : 2 ≤ t) :
    (L+b)*(L+b)+L ≤ L*(L+b+2*t-1)+b*(L+b-t+1) := by
  have h : 0 ≤ (2*L-b)*(t-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem medium_right_even (L b t : Int) (hL : 0 ≤ L) (ht : 1 ≤ t) (hsize : 2*t ≤ L+b+2) :
    (L+b)*(L+b)+L ≤ L*(L+b+2*t)+(b-t+1)*(L+b+2*t-2) := by
  have h : 0 ≤ (L+b-2*t+2)*(t-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem medium_right_odd (L b t : Int) (ht : 1 ≤ t) (hsize : 2*t ≤ L+b+2) :
    (L+b)*(L+b)+L ≤ L*(L+b+2*t-1)+(b-t+1)*(L+b+2*t-2) := by
  have h : 0 ≤ (L+b-2*t+2)*(t-1) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms hall_left
#print axioms hall_right
#print axioms high_left_even
#print axioms high_left_odd
#print axioms high_right_even
#print axioms high_right_odd
#print axioms uniform_threshold
#print axioms uniform_threshold_strict
#print axioms medium_left_even
#print axioms medium_left_odd
#print axioms medium_right_even
#print axioms medium_right_odd
end HighDelayAgent46
