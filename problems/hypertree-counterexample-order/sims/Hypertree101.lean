import Std

theorem pair_intersection_bound (k q a b c : Nat)
    (hk : k + 1 < 2*q) (h1 : a + q + 1 ≤ k)
    (h2 : b + q + 1 ≤ k) (hc : c ≤ 2 + a + b) : c < k - 1 := by
  omega

theorem counterexample_count (k q : Nat) (hk : k ≤ 2*q) :
    q*q + q + 1 + k ≤ q*q + 3*q + 1 := by omega

theorem strict_failure (n m k : Nat) (h : m + k ≤ n) :
    m < n - k + 1 := by omega

theorem three_arc_padding (q a b c : Nat) (hq : 7 ≤ q)
    (ha : a ≤ 3) (hb : b ≤ 3) (hc : c ≤ 2+a+b) :
    c < (q+4)-1 := by omega

theorem three_arc_count (q : Nat) :
    q*q+q+1 + (q+4) = q*q+2*q+5 := by omega

theorem upper_threshold_mul (n d r : Nat) (hn : d*d ≤ n) :
    (r-1)*(d*d) ≤ (r-1)*n := Nat.mul_le_mul_left _ hn

#print axioms pair_intersection_bound
#print axioms counterexample_count
#print axioms strict_failure
#print axioms three_arc_padding
#print axioms three_arc_count
#print axioms upper_threshold_mul
