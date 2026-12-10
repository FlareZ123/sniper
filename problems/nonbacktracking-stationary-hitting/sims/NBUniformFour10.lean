import Std
namespace NBUniformFour10
set_option maxHeartbeats 1500000

theorem chord (l w h : Rat) (hl : l <= w) (hh : w <= h) :
    w*w <= (l+h)*w-l*h := by
  have p := Rat.mul_nonneg (by grind : 0 <= w-l) (by grind : 0 <= h-w)
  grind

theorem series_gap (l a s : Rat) (ha : 0 <= a) (hs : 0 <= s) (hs1 : s <= 1)
    (hpos : 0 <= (l-1)/3-3/5+a) :
    (l-1)*s/3-s*(3/5-a*s) <= (l-1)/3-(3/5-a) := by
  have p := Rat.mul_nonneg (by grind : 0 <= 1-s)
    (by have z := Rat.mul_nonneg ha hs; grind : 0 <= (l-1)/3-3/5+a*(1+s))
  grind

theorem finite_series_gap (l a s t : Rat) (ha : 0 <= a) (ht : 0 <= t)
    (hs : t <= s) (hs1 : s <= 1)
    (hpos : 0 <= (l-1)/3-3/5+a) :
    (l-1)*s/3-(3/5-a*s)*(s-t) <=
      (l-1)/3-(3/5-a)*(1-t) := by
  have p := Rat.mul_nonneg (by grind : 0 <= 1-s)
    (by have z := Rat.mul_nonneg ha (by grind : 0 <= s-t); grind :
       0 <= (l-1)/3-3/5+a*(1+s-t))
  grind

theorem quotient_lp (q k n1 n2 n3 n4 n5 L N : Rat)
    (h2 : 0 <= n2) (h3 : 0 <= n3) (h4 : 0 <= n4)
    (hq : n1+2*n2+3*n3+4*n4+5*n5 <= q)
    (hN : N = n1+n2+n3+n4+n5)
    (ha : n1-n2-n3-n4-n5-L <= -1+k/2)
    (hb : n2+n3-n5+L <= -2+k/2) :
    (7/30)*(N-1)+L/10 <= (4/35)*q+(71/420)*k-83/105 := by grind

theorem tail (q k : Rat) (hq : 18 <= q) (hk : 2 <= k) :
    (29/63)*q+(31/252)*k-20/21 <
      ((16651 : Rat)/73260+1/4)*q+(19147/73260)*(k-2)-1 := by grind

theorem many_ports (q k : Rat) (hq : 9 <= q) (hk : 4 <= k) :
    (29/63)*q+(31/252)*k-20/21 <
      ((16651 : Rat)/73260+1/4)*q+(19147/73260)*(k-2)-1 := by grind

theorem no_two_cut (q k : Rat) (hq : 9 <= q) (hk : 2 <= k) :
    (19/45)*q+k/15-31/45 <
      ((16651 : Rat)/73260+1/4)*q+(19147/73260)*(k-2)-1 := by grind

theorem no_ports_root (q : Rat) (hq : 9 <= q) :
    (29/63)*q-20/21-(q-1)/4 < (16651/73260)*q-2*(19147/73260) ∧
    (19/45)*q-31/45-(q-1)/4 < (16651/73260)*q-2*(19147/73260) := by grind

theorem dense_chord (s t : Rat) (ht : 0 <= t) (hs : t <= s) (hs1 : s <= 1) :
    (3/5)-(23/30)*s+s*s/2 <= (3/5)-(23/30)*t+t*t/2+
      ((1+t)/2-23/30)*(s-t) := by
  have p := Rat.mul_nonneg (by grind : 0 <= s-t) (by grind : 0 <= 1-s)
  grind

theorem residual10 :
    ((16651 : Rat)/73260+1/4)*10-1-(167/45) = 377/6105 := by grind

theorem residual11 :
    ((16651 : Rat)/73260+1/4)*11-1-(4172/990) = 1319/36630 := by grind

#print axioms chord
#print axioms series_gap
#print axioms finite_series_gap
#print axioms quotient_lp
#print axioms tail
#print axioms many_ports
#print axioms no_two_cut
#print axioms no_ports_root
#print axioms dense_chord
#print axioms residual10
#print axioms residual11
end NBUniformFour10
