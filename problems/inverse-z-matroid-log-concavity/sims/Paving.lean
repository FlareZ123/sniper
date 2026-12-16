import Std

theorem centralLCScaled (m A B d : Int) (hm : 1 <= m)
    (hB : 0 <= B) (hd : 0 <= d) (h1 : A*m <= B*(m-1))
    (h2 : m*d <= B) : A*(B+d)*(m*m) <= B*B*(m*m-1) := by
  have hm0 : 0 <= m := by omega
  have hm1 : 0 <= m-1 := by omega
  have t1 := Int.mul_le_mul_of_nonneg_right h1 (show 0 <= B+d by omega)
  have t2 := Int.mul_le_mul_of_nonneg_left h2 (Int.mul_nonneg hB hm1)
  have t3 := Int.mul_le_mul_of_nonneg_right t1 hm0
  grind

theorem centralLCStrict (m A B d : Int) (hm : 1 <= m)
    (hB : 0 < B) (hd : 0 <= d) (h1 : A*m <= B*(m-1))
    (h2 : m*d <= B) : A*(B+d) < B*B := by
  have h := centralLCScaled m A B d hm (by omega) hd h1 h2
  have hb2 := Int.mul_pos hB hB
  have hm2 := Int.mul_pos (show 0<m by omega) (show 0<m by omega)
  have ht : A*(B+d)*(m*m) < B*B*(m*m) := by grind
  exact Int.lt_of_mul_lt_mul_right ht (by omega)

theorem reciprocalBound (a D X Y : Int) (ha : 2 <= a) (hD : 0 <= D)
    (hX : 0 <= X) (h : (a-1)*X <= (a+1)*Y) :
    (D-Y)*(D+X)*(a*a-1) <= D*D*(a*a) := by
  have h1 : 0 <= (a-1)*(D+X) := Int.mul_nonneg (by omega) (by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right h h1
  have h3 : 0 <= (D-(a-1)*X)*(D-(a-1)*X) := by
    by_cases hpos : 0 <= D-(a-1)*X
    · exact Int.mul_nonneg hpos hpos
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind
#print axioms centralLCScaled
#print axioms centralLCStrict
#print axioms reciprocalBound
