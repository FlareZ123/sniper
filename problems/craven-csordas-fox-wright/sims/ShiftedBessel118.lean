import Std

namespace ShiftedBessel118

def count (x : Rat) : Int := max 0 x.floor

def delta (a d t : Rat) (shift : Rat) : Int :=
  count ((a+1)*t-d) - count (a*t) - count (t-shift)

-- Floor-carry, over all rational arguments including negative ones.
theorem floor_carry (x y : Rat) :
    x.floor+y.floor <= (x+y).floor ∧ (x+y).floor <= x.floor+y.floor+1 := by
  have hx := Rat.floor_le x
  have hy := Rat.floor_le y
  have hx' := Rat.lt_floor_add_one x
  have hy' := Rat.lt_floor_add_one y
  have h : ((x.floor+y.floor : Int) : Rat) <= x+y := by grind
  have h' : x+y < ((x.floor+y.floor+2 : Int) : Rat) := by grind
  have h1 := Rat.le_floor_iff.mpr h
  have h2 := Rat.floor_lt_iff.mpr h'
  omega

theorem count_of_nonneg (x : Rat) (h : 0 <= x) : count x = x.floor := by
  have h0 : 0 <= x.floor := Rat.le_floor_iff.mpr (by simpa using h)
  unfold count
  omega

theorem count_of_lt_one (x : Rat) (h : x < 1) : count x = 0 := by
  have h1 : x.floor < 1 := Rat.floor_lt_iff.mpr (by simpa using h)
  have h0 : x.floor <= 0 := by omega
  unfold count
  omega

-- Positive height-one divisor balance when the Bessel shift is d.
theorem positive_balance (a d t : Rat) (ha : 0 <= a) (_hd : 0 <= d)
    (ht : 0 <= t) (hsmall : a*(d+1) <= 1) :
    0 <= delta a d t d ∧ delta a d t d <= 1 := by
  have hat := Rat.mul_nonneg ha ht
  by_cases htd : d <= t
  · have htd0 : 0 <= t-d := by grind
    have hsum : (a+1)*t-d = a*t+(t-d) := by grind
    have hsum0 : 0 <= a*t+(t-d) := by grind
    simp only [delta, count_of_nonneg _ hat, count_of_nonneg _ htd0,
      count_of_nonneg _ hsum0, hsum]
    have h := floor_carry (a*t) (t-d)
    omega
  · have htd' : t < d := by grind
    have hm : a*t <= a*(d+1) := Rat.mul_le_mul_of_nonneg_left (by grind) ha
    have hm' : a*t < 1 := by
      by_cases ha0 : a = 0
      · rw [ha0, Rat.zero_mul]
        decide
      · have hp : 0 < a := by grind
        have hlt : a*t < a*(d+1) := Rat.mul_lt_mul_of_pos_left (by grind) hp
        grind
    have hct : (a+1)*t-d < 1 := by grind
    have htd1 : t-d < 1 := by grind
    simp [delta, count_of_lt_one _ hm', count_of_lt_one _ hct, count_of_lt_one _ htd1]

-- Negative height-one divisor balance when the Bessel shift is d-1.
theorem negative_balance (a d t : Rat) (ha : 0 <= a) (_hd : 0 < d)
    (ht : 0 <= t) (hsmall : a*d <= 1) :
    -1 <= delta a d t (d-1) ∧ delta a d t (d-1) <= 0 := by
  have hat := Rat.mul_nonneg ha ht
  by_cases htd : d-1 <= t
  · have hy : 0 <= t-(d-1) := by grind
    have hsum : (a+1)*t-d = (a*t+(t-(d-1)))-1 := by grind
    by_cases hct : 0 <= (a+1)*t-d
    · have hcarry := floor_carry (a*t) (t-(d-1))
      have hf : ((a+1)*t-d).floor = (a*t+(t-(d-1))).floor-1 := by
        rw [hsum, Rat.floor_sub_one]
      simp only [delta, count_of_nonneg _ hat, count_of_nonneg _ hy, count_of_nonneg _ hct, hf]
      omega
    · have hx : a*t < 1 := by grind
      have hy1 : t-(d-1) < 1 := by grind
      have hct1 : (a+1)*t-d < 1 := by grind
      simp [delta, count_of_lt_one _ hx, count_of_lt_one _ hy1, count_of_lt_one _ hct1]
  · have htd' : t < d-1 := by grind
    have hm' : a*t < 1 := by
      by_cases ha0 : a = 0
      · rw [ha0, Rat.zero_mul]
        decide
      · have hp : 0 < a := by grind
        have hlt : a*t < a*d := Rat.mul_lt_mul_of_pos_left (by grind) hp
        grind
    have hy1 : t-(d-1) < 1 := by grind
    have hct1 : (a+1)*t-d < 1 := by grind
    simp [delta, count_of_lt_one _ hm', count_of_lt_one _ hy1, count_of_lt_one _ hct1]

-- Exponents of the transformed Bessel weight are nonnegative if beta>=1-alpha.
theorem negative_order_weight (alpha beta : Rat) (h : beta >= 1-alpha) :
    0 <= beta-(1-alpha) := by grind

-- Nonnegative damping derivative in the positive-order Bessel energy.
theorem bessel_energy (alpha v : Rat) (h : 1/2 <= alpha) :
    0 <= 2*(2*alpha-1)*v*v := by
  have h0 : 0 <= 2*(2*alpha-1) := by grind
  have h1 : 0 <= v*v := by
    by_cases hv : 0 <= v
    · exact Rat.mul_nonneg hv hv
    · have hneg : 0 <= -v := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind
  have h2 := Rat.mul_nonneg h0 h1
  grind

#print axioms floor_carry
#print axioms positive_balance
#print axioms negative_balance
#print axioms negative_order_weight
#print axioms bessel_energy

end ShiftedBessel118
