import Lean

namespace ChebotarevCycleAllKArithmeticAgent108

def geomSumInt (q : Nat) : Nat → Int
  | 0 => 0
  | n + 1 => geomSumInt q n + (q : Int) ^ n

theorem one_mod_eq_one {m : Int} (hm : 2 < m) : (1 : Int) % m = 1 := by
  exact Int.emod_eq_of_lt (by omega) (by omega)

theorem two_mod_eq_two {m : Int} (hm : 2 < m) : (2 : Int) % m = 2 := by
  exact Int.emod_eq_of_lt (by omega) (by omega)

theorem pow_mod_one {m : Int} (hm : 2 < m) (q : Nat) (n : Nat)
    (hq : (q : Int) % m = 1) :
    (q : Int) ^ n % m = 1 := by
  induction n with
  | zero => exact one_mod_eq_one hm
  | succ n ih =>
      calc
        (q : Int) ^ (n + 1) % m = ((q : Int) ^ n * q) % m := by rw [Int.pow_succ]
        _ = (((q : Int) ^ n % m) * ((q : Int) % m)) % m := Int.mul_emod _ _ _
        _ = 1 := by rw [ih, hq]; exact one_mod_eq_one hm

theorem geom_mod_one {m : Int} (hm : 2 < m) (q : Nat) (n : Nat)
    (hq : (q : Int) % m = 1) :
    geomSumInt q n % m = (n : Int) % m := by
  induction n with
  | zero => simp [geomSumInt]
  | succ n ih =>
      calc
        (geomSumInt q n + (q : Int) ^ n) % m
            = (geomSumInt q n % m + (q : Int) ^ n % m) % m := Int.add_emod _ _ _
        _ = ((n : Int) % m + 1) % m := by rw [ih, pow_mod_one hm q n hq]
        _ = ((n : Int) + 1) % m := Int.emod_add_emod _ _ _

/-- The corrected length-three coefficient is 1 modulo every modulus m>2
    when p,q,r are all 1 modulo m and the extension degree is f=p. -/
theorem cycle_coefficient_mod_one {m : Int} (hm : 2 < m)
    (p q r : Nat)
    (hp : (p : Int) % m = 1)
    (hq : (q : Int) % m = 1)
    (hr : (r : Int) % m = 1) :
    ((r : Int) * (q : Int) ^ ((p - 1) * p) *
      (2 * geomSumInt q (p * p) - geomSumInt q p)) % m = 1 := by
  have hpow := pow_mod_one hm q ((p - 1) * p) hq
  have hg1 := geom_mod_one hm q (p * p) hq
  have hg2 := geom_mod_one hm q p hq
  have hpp : ((p * p : Nat) : Int) % m = 1 := by
    calc
      ((p * p : Nat) : Int) % m = ((p : Int) * (p : Int)) % m := by simp only [Int.natCast_mul]
      _ = ((p : Int) % m * (p : Int) % m) % m := Int.mul_emod _ _ _
      _ = (1 * 1) % m := by rw [hp]
      _ = (1 : Int) % m := by simp only [one_mul]
      _ = 1 := one_mod_eq_one hm
  have hbracket : (2 * geomSumInt q (p * p) - geomSumInt q p) % m = 1 := by
    calc
      (2 * geomSumInt q (p * p) - geomSumInt q p) % m
          = ((2 * geomSumInt q (p * p)) % m - geomSumInt q p % m) % m := Int.sub_emod _ _ _
      _ = (((2 : Int) % m * (geomSumInt q (p * p) % m)) % m - geomSumInt q p % m) % m := by
            rw [Int.mul_emod]
      _ = (((2 : Int) % m * 1) % m - 1) % m := by rw [hg1, hpp, hg2, hp]
      _ = (2 * 1 - 1) % m := by rw [two_mod_eq_two hm]
      _ = 1 := by
            have h : (2 : Int) * 1 - 1 = 1 := by omega
            rw [h]
            exact one_mod_eq_one hm
  have hfirst : ((r : Int) * (q : Int) ^ ((p - 1) * p)) % m = 1 := by
    calc
      ((r : Int) * (q : Int) ^ ((p - 1) * p)) % m
          = ((r : Int) % m * ((q : Int) ^ ((p - 1) * p) % m)) % m := Int.mul_emod _ _ _
      _ = (1 * 1) % m := by rw [hr, hpow]
      _ = 1 := by rw [one_mul]; exact one_mod_eq_one hm
  calc
    ((r : Int) * (q : Int) ^ ((p - 1) * p) *
      (2 * geomSumInt q (p * p) - geomSumInt q p)) % m
        = (((r : Int) * (q : Int) ^ ((p - 1) * p)) % m *
            ((2 * geomSumInt q (p * p) - geomSumInt q p) % m)) % m := Int.mul_emod _ _ _
    _ = (1 * 1) % m := by rw [hfirst, hbracket]
    _ = 1 := by rw [one_mul]; exact one_mod_eq_one hm

#print axioms cycle_coefficient_mod_one

end ChebotarevCycleAllKArithmeticAgent108
