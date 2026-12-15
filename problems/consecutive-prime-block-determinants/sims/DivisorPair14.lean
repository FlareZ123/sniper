import Std

namespace PrimeBlockDivisorPair14

theorem diff_sq (a b : Int) : (a-b)*(a+b)=a^2-b^2 := by
  calc
    (a-b)*(a+b) = a*(a+b)-b*(a+b) := Int.sub_mul a b (a+b)
    _ = (a*a+a*b)-(b*a+b*b) := by rw [Int.mul_add, Int.mul_add]
    _ = a*a + (a*b + (-(a*b) + -(b*b))) := by
      simp [Int.sub_eq_add_neg, Int.neg_add, Int.mul_comm b a, Int.add_assoc]
    _ = a*a + ((a*b + -(a*b)) + -(b*b)) := by rw [Int.add_assoc]
    _ = a*a + (0 + -(b*b)) := by rw [Int.add_right_neg]
    _ = a*a-b*b := by simp [Int.sub_eq_add_neg]
    _ = a^2-b^2 := by rw [Int.pow_succ, Int.pow_one, Int.pow_succ, Int.pow_one]

theorem sq_add (a b : Int) : (a+b)^2 = a^2 + (a*b+a*b) + b^2 := by
  calc
    (a+b)^2 = (a+b)*(a+b) := by rw [Int.pow_succ, Int.pow_one]
    _ = a*(a+b)+b*(a+b) := Int.add_mul a b (a+b)
    _ = a*a + a*b + (b*a + b*b) := by rw [Int.mul_add, Int.mul_add]
    _ = a*a + (a*b + a*b) + b*b := by
      simp [Int.mul_comm b a, Int.add_assoc, Int.add_left_comm]
    _ = a^2 + (a*b+a*b) + b^2 := by rw [Int.pow_succ, Int.pow_one, Int.pow_succ, Int.pow_one]

theorem add_pair_cancel (a b : Int) : (a-b)+(a+b)=a+a := by
  calc
    (a-b)+(a+b) = a + (-b + (a+b)) := by rw [Int.sub_eq_add_neg, Int.add_assoc]
    _ = a+a := by
      congr 1
      calc
        -b+(a+b) = a+(-b+b) := by rw [Int.add_left_comm]
        _ = a := by rw [Int.add_comm (-b) b, Int.add_right_neg, Int.add_zero]

theorem sub_pair_cancel (a b : Int) : (a+b)-(a-b)=b+b := by
  calc
    (a+b)-(a-b) = a+b+(-a+b) := by
      rw [Int.sub_eq_add_neg, Int.neg_sub, Int.sub_eq_add_neg]
      rw [Int.add_comm b (-a)]
    _ = a+(-a+(b+b)) := by rw [Int.add_assoc, Int.add_left_comm b (-a) b]
    _ = b+b := by rw [← Int.add_assoc, Int.add_right_neg, Int.zero_add]

theorem cancelSq (A B Z : Int) : (A+B+Z) - (Z+1+B) = A-1 := by
  calc
    (A+B+Z) - (Z+1+B) = (A+B+Z) - (Z+(1+B)) := by rw [Int.add_assoc Z 1 B]
    _ = ((A+B+Z)-Z) - (1+B) := by rw [← Int.sub_sub]
    _ = (A+B) - (1+B) := by rw [Int.add_sub_cancel]
    _ = (A+B) - (B+1) := by rw [Int.add_comm 1 B]
    _ = ((A+B)-B)-1 := by rw [← Int.sub_sub]
    _ = A-1 := by rw [Int.add_sub_cancel]

theorem factor_pair
    (e : Nat) (z v : Int)
    (he : 0 < e) (hz : 0 < z) (hvpos : 0 < v)
    (hv : v^2 = z^2 + 1 + z * (2:Int)^(e+1)) :
    let x := (2:Int)^e + z - v
    let y := (2:Int)^e + z + v
    0 < x ∧ 0 < y ∧ x*y = (2:Int)^(2*e)-1 ∧
      x+y = 2*((2:Int)^e+z) ∧ y-x=2*v := by
  let a : Int := (2:Int)^e
  let x : Int := a+z-v
  let y : Int := a+z+v
  have ha : 0 < a := Int.pow_pos (by decide)
  have hy : 0 < y := Int.add_pos (Int.add_pos ha hz) hvpos
  have hpow : (2:Int)^(e+1) = 2*a := by
    rw [Int.pow_succ]
    simp [a, Int.mul_comm]
  have hv' : v^2 = z^2 + 1 + (a*z+a*z) := by
    rw [hpow] at hv
    calc
      v^2 = z^2 + 1 + z*(2*a) := hv
      _ = z^2 + 1 + (a*z+a*z) := by
        simp [Int.two_mul, Int.mul_add, Int.mul_comm]
  have hsq : (a+z)^2 = a^2 + (a*z+a*z) + z^2 := sq_add a z
  have hprod : x*y = a^2-1 := by
    calc
      x*y = (a+z-v)*(a+z+v) := by rfl
      _ = (a+z)^2-v^2 := diff_sq (a+z) v
      _ = a^2-1 := by
        rw [hv', hsq]
        exact cancelSq (a^2) (a*z+a*z) (z^2)
  have hpow2 : (2:Int)^(2*e) = a^2 := by
    calc
      (2:Int)^(2*e) = (2:Int)^(e*2) := by rw [Nat.mul_comm]
      _ = ((2:Int)^e)^2 := Int.pow_mul
      _ = a^2 := by rfl
  have hprod' : x*y = (2:Int)^(2*e)-1 := by rw [← hpow2] at hprod; exact hprod
  have hexp : 0 < 2*e := Nat.mul_pos (by decide) he
  have hpowNat : 1 < 2^(2*e) := Nat.one_lt_pow (Nat.ne_of_gt hexp) (by decide)
  have hpowInt : (1:Int) < (2:Int)^(2*e) := by
    have hcast : (1:Int) < (2^(2*e):Nat) := Int.ofNat_lt.mpr hpowNat
    simpa [Int.natCast_pow] using hcast
  have hprodpos : 0 < x*y := by
    rw [hprod']
    exact Int.sub_pos_of_lt hpowInt
  have hxnot : ¬ x ≤ 0 := by
    intro hx0
    have hnonpos : x*y ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg hx0 (Int.le_of_lt hy)
    exact (Int.not_le.mpr hprodpos) hnonpos
  have hx : 0 < x := Int.not_le.mp hxnot
  refine ⟨?_, hy, hprod', ?_, ?_⟩
  · simpa [x] using hx
  · calc
      x+y = (a+z-v)+(a+z+v) := by rfl
      _ = (a+z)+(a+z) := add_pair_cancel (a+z) v
      _ = 2*(a+z) := by rw [Int.two_mul]
      _ = 2*((2:Int)^e+z) := by rfl
  · calc
      y-x = (a+z+v)-(a+z-v) := by rfl
      _ = v+v := sub_pair_cancel (a+z) v
      _ = 2*v := by rw [Int.two_mul]

theorem sum_congruence (e s : Nat) (z : Int)
    (hz : z = 4*(e:Int)*(s:Int)) :
    2*((2:Int)^e+z) = (2:Int)^(e+1)+8*(e:Int)*(s:Int) := by
  rw [hz, Int.pow_succ]
  simp [Int.mul_add, Int.mul_comm, Int.mul_left_comm, Int.two_mul]

end PrimeBlockDivisorPair14
