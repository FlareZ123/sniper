import Std

namespace MedialCompression16

theorem min_add_lower (a b c d : Nat) :
    min a c + min b d <= min (a+b) (c+d) := by
  omega

theorem six_chunks (a b c d e f g h i j k l L : Nat)
    (ha : L <= a) (hb : L <= b) (hc : L <= c)
    (hd : L <= d) (he : L <= e) (hf : L <= f)
    (hg : L <= g) (hh : L <= h) (hi : L <= i)
    (hj : L <= j) (hk : L <= k) (hl : L <= l) :
    6*L <= min (a+b+c+d+e+f) (g+h+i+j+k+l) := by
  omega

theorem scalar_upper_exact : (125 : Int) + 216 - 288 = 53 := by decide

theorem scalar_upper_below_quarter : 4 * (53 : Nat) < 216 := by decide

theorem scalar_lower_square_exact : (51 : Nat)^2 * 3 = 7803 := by decide

theorem scalar_lower_square_denominator : (125 : Nat)^2 * 2 = 31250 := by decide

theorem scalar_lower_below_quarter : 4 * (7803 : Nat) < 31250 := by decide

theorem scalar_bb_exact : (17 : Nat) * 216 = 51 * 72 := by decide

theorem scalar_limit_exact : (5 : Nat)*25 = 125 /\ (2 : Nat)*36 = 72 := by decide

#print axioms min_add_lower
#print axioms six_chunks
#print axioms scalar_upper_exact
#print axioms scalar_upper_below_quarter
#print axioms scalar_lower_square_exact
#print axioms scalar_lower_square_denominator
#print axioms scalar_lower_below_quarter
#print axioms scalar_bb_exact
#print axioms scalar_limit_exact
end MedialCompression16
