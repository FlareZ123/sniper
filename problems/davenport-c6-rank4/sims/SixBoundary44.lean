import Std.Tactic

theorem central_y_interval (p n N k : Int)
    (hp : 29 <= p) (hn : 7 <= n) (hN : p <= N)
    (hs : 2*p-1 <= n+N) (hklo : p-3 <= 2*k)
    (hkhi : 2*k <= 3*p+3) :
    max 0 (k-N+3) + 7 <= min n (k-3) := by
  omega

theorem central_small_five (p k y : Int)
    (hp : 29 <= p) (hklo : p-3 <= 2*k)
    (hkhi : 2*k <= 3*p+3) (hy0 : 0 <= y) (hy5 : y <= 5) :
    3 <= k-y ∧ k-y <= (2*p-5)-3 := by
  omega

theorem split_x_interval (A B t : Int)
    (ha : 3 <= A) (hb : 3 <= B) (ht0 : 3 <= t)
    (ht1 : t <= A+B-3) :
    max 0 (t-B) + 3 <= min A t := by
  omega

theorem low_layer_counts (x x2 y k A B n : Int)
    (hx : 0 <= x) (hx2 : 0 <= x2) (hy : 0 <= y)
    (hs : x+x2+y=k) (hk : k <= 1)
    (ha : 1 <= A) (hb : 1 <= B) (hn : 1 <= n) :
    x <= A ∧ x2 <= B ∧ y <= n := by
  omega

theorem central_parities (p j : Int) (hp : p % 2 = 1) :
    (p+j)%2 = 1-j%2 ∧ (p+j)%2 ≠ j%2 := by
  omega

#print axioms central_y_interval
#print axioms central_small_five
#print axioms split_x_interval
#print axioms low_layer_counts
#print axioms central_parities
