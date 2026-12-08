import Std

namespace NearCyclicTwoNinths35

theorem carry_remainder (Q rlo blo : Nat)
    (hQ : 0 < Q) (hr : rlo < Q) (hb : blo < Q)
    (hc : Q ≤ rlo + blo) :
    rlo + blo - (Q-1) = 1 + (rlo+blo)%Q := by
  have hs : rlo+blo-Q < Q := by omega
  have hm : (rlo+blo)%Q = rlo+blo-Q := by
    rw [Nat.mod_eq_sub_mod hc, Nat.mod_eq_of_lt hs]
  omega

theorem propagated_digit_zero (q h : Nat) (hq : 0 < q)
    (hh : h = q-1) : (h+1)%q = 0 := by
  have he : h+1=q := by omega
  rw [he, Nat.mod_self]

theorem reduced_remainder (m q v k : Nat) (hv : v ≤ k+1)
    (hr : m % q^(k+1) < q^v) :
    m % q^v = m % q^(k+1) := by
  have hd : q^v ∣ q^(k+1) := Nat.pow_dvd_pow q hv
  have h := Nat.mod_mod_of_dvd m hd
  rw [Nat.mod_eq_of_lt hr] at h
  exact h.symm

theorem merge_primary (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    (a-1)+(b-1) ≤ a*b-1 := by
  have ha' : a = (a-1)+1 := by omega
  have hb' : b = (b-1)+1 := by omega
  have hm : a*b = (a-1)*(b-1)+(a-1)+(b-1)+1 := by
    conv => lhs; rw [ha',hb']
    simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  omega

theorem shift_primary (a b q : Nat) (h : b ≤ a) (hq : 1 ≤ q) :
    q^a + q^(b+1) ≤ q^(a+1) + q^b := by
  have hpow : q^b ≤ q^a := Nat.pow_le_pow_right hq h
  rw [Nat.pow_succ, Nat.pow_succ]
  have hdiff : q^a = q^b+(q^a-q^b) := by omega
  have hm : q^a*q = q^b*q+(q^a-q^b)*q := by
    conv => lhs; rw [hdiff]
    rw [Nat.add_mul]
  have hmul : q^a-q^b ≤ (q^a-q^b)*q := by
    simpa using Nat.mul_le_mul_left (q^a-q^b) hq
  omega

theorem square_interval (k x : Nat) (hk : 1 ≤ k) :
    k*x^2 + 2*x < k*(x+1)^2 := by
  have he : (x+1)^2 = x^2 + (2*x+1) := by
    simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add, Nat.add_assoc,
      Nat.add_comm, Nat.add_left_comm, Nat.two_mul]
  rw [he, Nat.mul_add]
  have hm : 2*x+1 ≤ k*(2*x+1) := by
    simpa using Nat.mul_le_mul_right (2*x+1) hk
  omega

theorem cube_interval (k x : Nat) (hk : 1 ≤ k) :
    k*x^3 + 2*x^2 < k*(x+1)^3 := by
  have he : (x+1)^3 = x^3 + (3*x^2+3*x+1) := by
    simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add, Nat.add_assoc,
      Nat.add_comm, Nat.add_left_comm, Nat.mul_comm, Nat.succ_mul, Nat.mul_succ]
  rw [he, Nat.mul_add]
  have hm : 3*x^2+3*x+1 ≤ k*(3*x^2+3*x+1) := by
    simpa using Nat.mul_le_mul_right (3*x^2+3*x+1) hk
  omega

#print axioms carry_remainder
#print axioms propagated_digit_zero
#print axioms reduced_remainder
#print axioms merge_primary
#print axioms shift_primary
#print axioms square_interval
#print axioms cube_interval

end NearCyclicTwoNinths35
