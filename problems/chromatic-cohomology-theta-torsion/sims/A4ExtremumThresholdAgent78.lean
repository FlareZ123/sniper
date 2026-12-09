import Std

theorem cutoff_gap (n : Int) (h : 192 ≤ n) :
    135 ≤ 5 * (n - 165) := by omega

theorem floor_delta (n s r : Nat) (hn : 80 ≤ n)
    (hr : r < 3) (he : n = 3*s+r) : 5*n ≤ 16*(s-1) := by omega

theorem bonus_marginal_monotone (m m' k : Nat) (h : m ≤ m') :
    m / k ≤ m' / k := Nat.div_le_div_right h

theorem tripartite_count_identity (a b c : Int) :
    2 * ((a+b+c-3)*a*b*c) - (a*(a-1)*b*c + b*(b-1)*a*c + c*(c-1)*a*b) -
      (a*(a-1)*(b+c-1) + b*(b-1)*(a+c-1) + c*(c-1)*(a+b-1)) =
      (a+b+c)*(a-1)*(b-1)*(c-1) := by
  grind

#print axioms cutoff_gap
#print axioms floor_delta
#print axioms bonus_marginal_monotone
#print axioms tripartite_count_identity
