import Std

namespace MedialSixStar35

theorem min_max_sum (a b : Nat) : min a b + max a b = a + b := by omega

theorem nonstar_cap (h s x : Nat) (hh : 4 ≤ h) (hs : 6 ≤ s)
    (hc : min 6 s + min h x ≤ 9) : x ≤ 3 := by omega

-- The actual star row has at least ten stars, so its overlap with an A row
-- with at most nine stars is s + sum of five nonstar minima.
theorem high_star_budget (s a b c d f p q r t u : Nat)
    (ha : a ≤ 3) (hb : b ≤ 3) (hc : c ≤ 3) (hd : d ≤ 3) (hf : f ≤ 3)
    (hp : p ≤ 3) (hq : q ≤ 3) (hr : r ≤ 3) (ht : t ≤ 3) (hu : u ≤ 3)
    (hm : s+a+b+c+d+f = 19)
    (hov : s+min a p+min b q+min c r+min d t+min f u ≤ 9) :
    p+q+r+t+u ≤ 5 := by
  have h1 := min_max_sum a p
  have h2 := min_max_sum b q
  have h3 := min_max_sum c r
  have h4 := min_max_sum d t
  have h5 := min_max_sum f u
  have m1 : max a p ≤ 3 := by omega
  have m2 : max b q ≤ 3 := by omega
  have m3 : max c r ≤ 3 := by omega
  have m4 : max d t ≤ 3 := by omega
  have m5 : max f u ≤ 3 := by omega
  omega

def choose2 (n : Nat) := n * (n - 1) / 2

theorem offheavy_choose_bound (x : Fin 4) : x.val ≤ choose2 x.val + 1 := by decide +kernel +revert

theorem row_offheavy_bound (a b c d f : Fin 4) :
    a.val+b.val+c.val+d.val+f.val ≤ 5+choose2 a.val+choose2 b.val+choose2 c.val+choose2 d.val+choose2 f.val := by
  have ha := offheavy_choose_bound a
  have hb := offheavy_choose_bound b
  have hc := offheavy_choose_bound c
  have hd := offheavy_choose_bound d
  have hf := offheavy_choose_bound f
  omega

theorem tighter_rank_cap (M : Nat) (hM : M ≤ 352) (h : 9 ≤ 2*(352-M)) : M ≤ 347 := by omega

-- One common dominated threshold of mass ten contradicts overlap at most nine.
theorem shadow_exclusion (a b c d f g x y z u v w p q r s t k : Nat)
    (hm : a+b+c+d+f+g = 10)
    (ha : a ≤ x) (hb : b ≤ y) (hc : c ≤ z) (hd : d ≤ u) (hf : f ≤ v) (hg : g ≤ w)
    (hp : a ≤ p) (hq : b ≤ q) (hr : c ≤ r) (hs : d ≤ s) (ht : f ≤ t) (hk : g ≤ k) :
    10 ≤ min x p + min y q + min z r + min u s + min v t + min w k := by omega

#print axioms min_max_sum
#print axioms nonstar_cap
#print axioms high_star_budget
#print axioms offheavy_choose_bound
#print axioms row_offheavy_bound
#print axioms tighter_rank_cap
#print axioms shadow_exclusion
end MedialSixStar35
