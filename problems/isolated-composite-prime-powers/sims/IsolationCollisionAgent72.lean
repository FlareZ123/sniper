import Std

namespace IsolationCollision

-- Two exponent positions a < b < 2a cannot have the same prime-power
-- base q at a fixed positive offset c coprime to q.
theorem collision_plus (p q a b c u v : Nat)
    (hp : 1 < p) (hq : 1 < q) (hab : a < b) (hshort : b < 2*a)
    (hc : Nat.Coprime c q)
    (ha : p^a+c=q^u) (hb : p^b+c=q^v) : False := by
  let k := p^(b-a)
  have hkpos : 1 < k := by
    have H := Nat.pow_lt_pow_right hp (by omega : 0 < b-a)
    simpa [k] using H
  have hpab : p^a < p^b := Nat.pow_lt_pow_right hp hab
  have huv : u ≤ v := by
    by_cases h : u ≤ v
    · exact h
    · have hvu : v < u := by omega
      have H := Nat.pow_lt_pow_right hq hvu
      omega
  have hdivv : q^u ∣ q^v := Nat.pow_dvd_pow q huv
  have hpow : p^b = p^a*k := by
    dsimp [k]
    rw [← Nat.pow_add]
    congr 1
    omega
  have hqmul : q^u*k = q^v+c*(k-1) := by
    rw [← ha, ← hb, Nat.add_mul, Nat.mul_sub, Nat.mul_one, hpow]
    have H := Nat.le_mul_of_pos_right c (by omega : 0 < k)
    omega
  have hdiv := Nat.dvd_sub (Nat.dvd_mul_right (q^u) k) hdivv
  rw [hqmul, Nat.add_sub_cancel_left] at hdiv
  have hd := ((hc.pow_right u).symm).dvd_of_dvd_mul_left hdiv
  have hle := Nat.le_of_dvd (by omega : 0 < k-1) hd
  have hsmall : k < p^a := by
    dsimp [k]
    exact Nat.pow_lt_pow_right hp (by omega)
  omega

-- At a negative offset, the small-radius hypothesis prevents
-- q^u = p^a-c from falling below p^(a-1).
theorem collision_minus (p q a b c u v : Nat)
    (hp : 1 < p) (hq : 1 < q) (hab : a < b) (hshort : b < 2*a)
    (hc : Nat.Coprime c q) (hsmallc : c < p^(a-1))
    (ha : p^a=q^u+c) (hb : p^b=q^v+c) : False := by
  let k := p^(b-a)
  have hkpos : 1 < k := by
    have H := Nat.pow_lt_pow_right hp (by omega : 0 < b-a)
    simpa [k] using H
  have hpab : p^a < p^b := Nat.pow_lt_pow_right hp hab
  have huv : u ≤ v := by
    by_cases h : u ≤ v
    · exact h
    · have hvu : v < u := by omega
      have H := Nat.pow_lt_pow_right hq hvu
      omega
  have hdivv : q^u ∣ q^v := Nat.pow_dvd_pow q huv
  have hpow : p^b = p^a*k := by
    dsimp [k]
    rw [← Nat.pow_add]
    congr 1
    omega
  have hqmul : q^v = q^u*k+c*(k-1) := by
    have H := congrArg (fun z : Nat => z*k) ha
    rw [Nat.add_mul, ← hpow] at H
    rw [Nat.mul_sub, Nat.mul_one]
    have hh := Nat.le_mul_of_pos_right c (by omega : 0 < k)
    omega
  have hdiv := Nat.dvd_sub hdivv (Nat.dvd_mul_right (q^u) k)
  rw [hqmul, Nat.add_sub_cancel_left] at hdiv
  have hd := ((hc.pow_right u).symm).dvd_of_dvd_mul_left hdiv
  have hle := Nat.le_of_dvd (by omega : 0 < k-1) hd
  have hkbound : k ≤ p^(a-1) := by
    dsimp [k]
    exact Nat.pow_le_pow_right (by omega) (by omega)
  have hpbound : 2*p^(a-1) ≤ p^a := by
    have hap : a-1+1=a := by omega
    rw [← hap, Nat.pow_succ]
    have H := Nat.mul_le_mul_left (p^(a-1)) (by omega : 2 ≤ p)
    simpa [Nat.mul_comm] using H
  omega

#print axioms collision_plus
#print axioms collision_minus
end IsolationCollision
