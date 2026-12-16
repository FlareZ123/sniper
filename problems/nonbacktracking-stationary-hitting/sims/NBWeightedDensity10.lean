import Std
namespace NBWeightedDensity10
set_option maxHeartbeats 1500000

theorem terminal_ratio (a : Rat) (ha : a <= 1/4) :
    3/4-a >= (2/3)*(1-a) := by grind

theorem leverage_tangent (s : Rat) :
    s*(1+2*s)-3*(3-s)*(2/15-(34/75)*(1/2-s)) = (21/25)*(2*s-1)*(2*s-1) := by grind

theorem excess_charge (delta w t : Rat) (hd : 0 <= delta) (ht : t <= w) (hw : 0 <= w) :
    delta*(w/9+2*t/9+(34/75)*(1-w)) <= (34/75)*delta := by
  have h := Rat.mul_le_mul_of_nonneg_left ht (by grind : (0 : Rat) <= 2/9)
  have h2 := Rat.mul_nonneg hw (by grind : (0 : Rat) <= 34/75-1/3)
  have h3 := Rat.mul_le_mul_of_nonneg_left (by grind : w/9+2*t/9+(34/75)*(1-w) <= 34/75) hd
  grind

theorem excess_charge_layered (delta w t2 t3 : Rat) (hd : 0 <= delta) (h2 : t2 <= w) (h3 : t3 <= w) (hw : 0 <= w) :
    delta*(t3/9+2*t2/9+(34/75)*(1-w)) <= (34/75)*delta := by
  have h := Rat.mul_le_mul_of_nonneg_left h2 (by grind : (0 : Rat) <= 2/9)
  have h' := Rat.mul_le_mul_of_nonneg_left h3 (by grind : (0 : Rat) <= 1/9)
  have h2' := Rat.mul_nonneg hw (by grind : (0 : Rat) <= 34/75-1/3)
  have h3' := Rat.mul_le_mul_of_nonneg_left (by grind : t3/9+2*t2/9+(34/75)*(1-w) <= 34/75) hd
  grind

theorem quotient_bound (q n1 n2 n3 n4 n5 L k : Rat)
    (hA : n1-n2-n3-n4-n5-L <= -1+k/2)
    (hB : n2+n3-n5+L <= -2+k/2)
    (hq : n1+2*n2+3*n3+4*n4+5*n5 <= q)
    (hL : 0 <= L) (h3 : 0 <= n3) (h4 : 0 <= n4) :
    9*(n1+n2+n3+n4+n5-1) <= 4*(q-1)-22+11*k/2 := by grind

theorem degree_gap (Q c t N2 J : Rat)
    (hn : N2 <= (15*Q-11*c+11*t/2)/9)
    (hj : J <= 5*Q/9+N2/9-2*c/15+17*t/150) :
    Q-J-2*(19147/73260)*c+(19147/73260-1/20)*t >=
      (7/27)*Q-(83597/329670)*c+(24826/824175)*t := by grind

theorem sparse_strict (Q c t : Rat) (hc : c <= Q) (hQ : 0 < Q) (ht : 0 <= t) :
    0 < (7/27)*Q-(83597/329670)*c+(24826/824175)*t := by grind

theorem endpoint_convexity (A B C l u theta m : Rat)
    (h0 : 0 <= theta) (h1 : theta <= 1) (hm : 0 <= m)
    (hl : m*(C+l)*(C+l) <= A+B*l)
    (hu : m*(C+u)*(C+u) <= A+B*u) :
    m*(C+((1-theta)*l+theta*u))*(C+((1-theta)*l+theta*u)) <=
      A+B*((1-theta)*l+theta*u) := by
  have h1' := Rat.mul_le_mul_of_nonneg_left hl (by grind : 0 <= 1-theta)
  have h2' := Rat.mul_le_mul_of_nonneg_left hu h0
  have hsq : 0 <= (u-l)*(u-l) := by
    by_cases h : l <= u
    · exact Rat.mul_nonneg (by grind : 0 <= u-l) (by grind : 0 <= u-l)
    · have h' := Rat.mul_nonneg (by grind : 0 <= l-u) (by grind : 0 <= l-u)
      grind
  have hh := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hm h0) (by grind : 0 <= 1-theta)) hsq
  grind

theorem gini_polynomial (t : Rat) (ht : 0 <= t) (h1 : t <= 1) :
    0 <= 21*t*t*t-12*t*t-3*t+2 := by
  by_cases h : 1/3 <= t
  · have hs : 0 <= (t-1/2)*(t-1/2) := by
      by_cases hh : 0 <= t-1/2
      · exact Rat.mul_nonneg hh hh
      · have hh' : 0 <= 1/2-t := by grind
        have pp := Rat.mul_nonneg hh' hh'
        grind
    have hp := Rat.mul_nonneg hs (by grind : 0 <= 21*t+9)
    grind
  · have hq := Rat.mul_le_mul_of_nonneg_left (by grind : t <= 1/3) ht
    have hb : 21*t*t-5*t-14/3 <= 0 := by grind
    have hp := Rat.mul_nonneg (by grind : 0 <= 1/3-t) (by grind : 0 <= -(21*t*t-5*t-14/3))
    grind

theorem gini_remainder (t : Rat) :
    (1+t)*(1+t)/4-(1/6+t/2) = 1/12+t*t/4 := by grind

theorem cactus_gap (Q c t J : Rat) (hc : c <= Q/2) (hj : J <= 5*Q/7) (ht : 0 <= t) :
    Q-J-2*(19147/73260)*c+(19147/73260-1/20)*t >= (12491/512820)*Q := by grind

#print axioms terminal_ratio
#print axioms leverage_tangent
#print axioms excess_charge
#print axioms excess_charge_layered
#print axioms quotient_bound
#print axioms degree_gap
#print axioms sparse_strict
#print axioms endpoint_convexity
#print axioms gini_polynomial
#print axioms gini_remainder
#print axioms cactus_gap
end NBWeightedDensity10
